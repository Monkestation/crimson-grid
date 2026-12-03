import { useState } from 'react';
import {
  Box,
  Button,
  LabeledList,
  NoticeBox,
  ProgressBar,
  Section,
  Stack,
  Tabs,
} from 'tgui-core/components';
import { useBackend } from '../backend';
import { Window } from '../layouts';
import { type DecorData, DecorTab } from './HomePlotDecor';

type Data = DecorData & {
  enabled: boolean;
  bound: boolean;
  busy: boolean;
  /** Whether the viewer's saved residence is currently unfolded into the plot. */
  loaded: boolean;
  /** Whether the viewer has a survey on file to unfold. */
  has_save?: boolean;
  plot_name: string;
  size: string;
  /** free: nobody owns it. mine: the viewer owns it. taken: somebody else does (never who). */
  state: 'free' | 'mine' | 'taken';
  owned: number;
  max_owned: number;
  object_limit: number;
  last_saved?: string | null;
  object_count?: number | null;
  /** Seconds until the next save is allowed. */
  cooldown?: number;
};

const CLOSED_ECONOMY_WARNING = `Your own belongings come and go with you.
Anything that is part of a residence itself stays in it. The front door will
take it back off you on the way out, however you have packed it.`;

export const HomePlot = (props) => {
  const { data } = useBackend<Data>();
  const { enabled, bound, busy } = data;
  const [tab, setTab] = useState<'residence' | 'decor'>('residence');
  const isOwner = data.state === 'mine';
  // Only owners have a Decor tab; anyone else always sees the residence view.
  const activeTab = isOwner ? tab : 'residence';

  return (
    <Window title="Domicile Registry" width={500} height={640}>
      <Window.Content scrollable>
        {!enabled ? (
          <NoticeBox danger>The registry is offline.</NoticeBox>
        ) : !bound ? (
          <NoticeBox danger>
            This console is not bound to a registered plot.
          </NoticeBox>
        ) : (
          <Stack vertical>
            {!!busy && (
              <Stack.Item>
                <NoticeBox info>
                  The registry is working on this residence. This can take a
                  moment.
                </NoticeBox>
              </Stack.Item>
            )}
            {isOwner && (
              <Stack.Item>
                <Tabs>
                  <Tabs.Tab
                    icon="house"
                    selected={activeTab === 'residence'}
                    onClick={() => setTab('residence')}
                  >
                    Residence
                  </Tabs.Tab>
                  <Tabs.Tab
                    icon="couch"
                    selected={activeTab === 'decor'}
                    onClick={() => setTab('decor')}
                  >
                    Decor
                  </Tabs.Tab>
                </Tabs>
              </Stack.Item>
            )}
            {activeTab === 'decor' ? (
              <Stack.Item>
                <DecorTab />
              </Stack.Item>
            ) : (
              <>
                <Stack.Item>
                  <PlotInfo />
                </Stack.Item>
                <Stack.Item>
                  {data.state === 'free' && <Unclaimed />}
                  {data.state === 'taken' && (
                    <NoticeBox>
                      This residence is registered to someone else.
                    </NoticeBox>
                  )}
                  {data.state === 'mine' && <Owned />}
                </Stack.Item>
              </>
            )}
          </Stack>
        )}
      </Window.Content>
    </Window>
  );
};

const PlotInfo = (props) => {
  const { data } = useBackend<Data>();
  const { plot_name, size, state } = data;
  return (
    <Section title={plot_name}>
      <LabeledList>
        <LabeledList.Item label="Footprint">{size} tiles</LabeledList.Item>
        <LabeledList.Item label="Status">
          {state === 'free' && 'Unclaimed'}
          {state === 'mine' && 'Your residence'}
          {state === 'taken' && 'Occupied'}
        </LabeledList.Item>
      </LabeledList>
    </Section>
  );
};

const Unclaimed = (props) => {
  const { act, data } = useBackend<Data>();
  const { busy, owned, max_owned } = data;
  const atLimit = owned >= max_owned;
  return (
    <Section title="Claim this plot">
      <Stack vertical>
        <Stack.Item>
          <NoticeBox>
            Claim it, arrange it however you like, and save it from this
            console. It will be waiting for you next round.
          </NoticeBox>
        </Stack.Item>
        <Stack.Item>
          <NoticeBox color="average">{CLOSED_ECONOMY_WARNING}</NoticeBox>
        </Stack.Item>
        {atLimit && (
          <Stack.Item>
            <NoticeBox danger>
              Your account already holds {owned} of {max_owned} residences.
            </NoticeBox>
          </Stack.Item>
        )}
        <Stack.Item>
          <Button
            fluid
            icon="key"
            color="good"
            textAlign="center"
            lineHeight={2.5}
            disabled={busy || atLimit}
            onClick={() => act('claim')}
          >
            Claim
          </Button>
        </Stack.Item>
      </Stack>
    </Section>
  );
};

const Owned = (props) => {
  const { act, data } = useBackend<Data>();
  const { busy, loaded, last_saved, object_count, object_limit, cooldown } =
    data;
  const count = object_count || 0;
  return (
    <Stack vertical>
      <Stack.Item>
        <Section title="Last survey">
          <LabeledList>
            <LabeledList.Item label="Saved">
              {last_saved || 'Never — nothing you change is kept yet.'}
            </LabeledList.Item>
            <LabeledList.Item label="On record">
              {object_count ? (
                <ProgressBar
                  value={count}
                  minValue={0}
                  maxValue={object_limit}
                  ranges={{
                    good: [0, object_limit * 0.7],
                    average: [object_limit * 0.7, object_limit * 0.9],
                    bad: [object_limit * 0.9, Infinity],
                  }}
                >
                  {count} / {object_limit} objects
                </ProgressBar>
              ) : (
                'Nothing catalogued'
              )}
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Stack.Item>
      {!loaded && (
        <Stack.Item>
          <NoticeBox info>
            Your residence is filed away. Unfold it to see it as you left it.
            You cannot save until you have, so a blank plot never overwrites
            your survey.
          </NoticeBox>
          <Button
            fluid
            icon="box-open"
            color="good"
            textAlign="center"
            lineHeight={2.5}
            disabled={busy}
            onClick={() => act('load')}
          >
            Unfold my residence
          </Button>
        </Stack.Item>
      )}
      <Stack.Item>
        <Button
          fluid
          icon="floppy-disk"
          color="good"
          textAlign="center"
          lineHeight={2.5}
          disabled={busy || !loaded || !!cooldown}
          onClick={() => act('save')}
        >
          {cooldown ? `Save (available in ${cooldown}s)` : 'Save residence'}
        </Button>
      </Stack.Item>
      <Stack.Item>
        <NoticeBox color="average">{CLOSED_ECONOMY_WARNING}</NoticeBox>
      </Stack.Item>
      <Stack.Item>
        <Section title="Danger Zone">
          <Stack vertical>
            <Stack.Item>
              <Button.Confirm
                fluid
                icon="rotate-left"
                color="average"
                textAlign="center"
                confirmContent="Discard changes since the last save?"
                confirmIcon="rotate-left"
                disabled={busy || !loaded || !last_saved}
                onClick={() => act('load')}
              >
                Revert to last save
              </Button.Confirm>
            </Stack.Item>
            <Stack.Item>
              <Button.Confirm
                fluid
                icon="trash"
                color="bad"
                textAlign="center"
                confirmContent="Give the plot back and delete the save?"
                confirmIcon="trash"
                disabled={busy}
                onClick={() => act('abandon')}
              >
                Abandon this plot
              </Button.Confirm>
            </Stack.Item>
          </Stack>
          <Box mt={1} color="label" fontSize="85%">
            Reverting clears any loose items out of the residence. Abandoning
            cannot be undone.
          </Box>
        </Section>
      </Stack.Item>
    </Stack>
  );
};
