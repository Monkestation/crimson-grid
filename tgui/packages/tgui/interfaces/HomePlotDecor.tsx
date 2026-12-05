import { useState } from 'react';
import {
  Box,
  Button,
  DmIcon,
  Input,
  NoticeBox,
  Section,
  Stack,
  Tabs,
} from 'tgui-core/components';
import { useBackend } from '../backend';

export type DecorEntry = {
  unlimited: boolean;
  /** Free unlimited, bought unlimited, or you own at least one. */
  unlocked: boolean;
  icon: string | null;
  icon_state: string | null;
  id: string;
  name: string;
  desc: string;
  category: string;
  cost: number;
  max_owned: number;
  owned: number;
  placed: number;
  available: number;
};

export type DecorData = {
  busy: boolean;
  loaded: boolean;
  vouchers: number;
  catalog: DecorEntry[];
  placer_id?: string | null;
  placer_mode?: 'place' | 'remove' | null;
};

const ALL = 'All';

const DecorIcon = (props: { entry: DecorEntry }) => {
  const { entry } = props;
  return (
    <Box
      width="64px"
      height="64px"
      style={{ flexShrink: 0, background: 'rgba(0, 0, 0, 0.25)' }}
    >
      {!!entry.icon && (
        <DmIcon
          icon={entry.icon}
          icon_state={entry.icon_state || ''}
          width="64px"
          height="64px"
          fallback={<Box width="64px" height="64px" />}
        />
      )}
    </Box>
  );
};

const matchesSearch = (e: DecorEntry, search: string) => {
  const needle = search.trim().toLowerCase();
  if (!needle) {
    return true;
  }
  return (
    e.name.toLowerCase().includes(needle) ||
    e.desc.toLowerCase().includes(needle) ||
    e.category.toLowerCase().includes(needle)
  );
};

export const DecorTab = (props) => {
  const { act, data } = useBackend<DecorData>();
  const { busy, placer_id, placer_mode } = data;
  const loaded = !!data.loaded;
  const vouchers = data.vouchers ?? 0;
  const catalog = data.catalog ?? [];

  const [mode, setMode] = useState<'inventory' | 'store'>('inventory');
  const [search, setSearch] = useState('');
  const [category, setCategory] = useState(ALL);

  if (!data.catalog) {
    return (
      <NoticeBox danger>
        The registry sent no decor data. Check the server runtime log for an
        error in add_decor_ui_data.
      </NoticeBox>
    );
  }

  // Free unlimited pieces are always yours, so there is nothing to buy.
  const pool =
    mode === 'inventory'
      ? catalog.filter((e) => e.unlocked)
      : catalog.filter((e) => !(e.unlimited && e.unlocked && e.cost === 0));

  const categories = [
    ALL,
    ...Array.from(new Set(pool.map((e) => e.category))).sort(),
  ];
  // If the chosen category vanished (switching tabs), fall back to All.
  const activeCategory = categories.includes(category) ? category : ALL;

  const shown = pool
    .filter((e) => activeCategory === ALL || e.category === activeCategory)
    .filter((e) => matchesSearch(e, search));

  const countIn = (c: string) =>
    pool.filter((e) => c === ALL || e.category === c).length;

  return (
    <Stack vertical>
      <Stack.Item>
        <Stack align="center">
          <Stack.Item grow>
            <Tabs>
              <Tabs.Tab
                selected={mode === 'inventory'}
                onClick={() => setMode('inventory')}
              >
                Inventory
              </Tabs.Tab>
              <Tabs.Tab
                selected={mode === 'store'}
                onClick={() => setMode('store')}
              >
                Store
              </Tabs.Tab>
            </Tabs>
          </Stack.Item>
          <Stack.Item>
            <Box bold>Blood Bags: {vouchers}</Box>
          </Stack.Item>
        </Stack>
      </Stack.Item>
      <Stack.Item>
        <Input
          fluid
          autoFocus
          placeholder="Search by name, description or category"
          value={search}
          onChange={setSearch}
        />
      </Stack.Item>
      <Stack.Item>
        <Box>
          {categories.map((c) => (
            <Button
              key={c}
              selected={c === activeCategory}
              onClick={() => setCategory(c)}
            >
              {c} ({countIn(c)})
            </Button>
          ))}
        </Box>
      </Stack.Item>
      {mode === 'inventory' && (
        <>
          {!loaded && (
            <Stack.Item>
              <NoticeBox info>
                Unfold your residence before decorating.
              </NoticeBox>
            </Stack.Item>
          )}
          <Stack.Item>
            <Button
              fluid
              icon="hand"
              selected={placer_mode === 'remove'}
              disabled={busy || !loaded}
              onClick={() => act('equip_placer', { mode: 'remove' })}
            >
              Put pieces away
            </Button>
          </Stack.Item>
        </>
      )}
      <Stack.Item>
        <Section>
          {!shown.length && (
            <Box color="label">
              {pool.length
                ? 'Nothing matches that search.'
                : mode === 'inventory'
                  ? 'Nothing owned yet. Try the store.'
                  : 'Nothing for sale.'}
            </Box>
          )}
          <Stack vertical>
            {shown.map((e) =>
              mode === 'inventory' ? (
                <Stack.Item key={e.id}>
                  <Stack align="center">
                    <Stack.Item>
                      <DecorIcon entry={e} />
                    </Stack.Item>
                    <Stack.Item grow>
                      <Box bold>{e.name}</Box>
                      <Box color="label" fontSize="85%">
                        {e.category} ·{' '}
                        {e.unlimited
                          ? 'unlimited'
                          : `${e.available} in stock, ${e.placed} placed`}
                      </Box>
                    </Stack.Item>
                    <Stack.Item>
                      <Button
                        icon="location-crosshairs"
                        selected={placer_mode === 'place' && placer_id === e.id}
                        disabled={
                          busy || !loaded || (!e.unlimited && e.available <= 0)
                        }
                        onClick={() =>
                          act('equip_placer', { id: e.id, mode: 'place' })
                        }
                      >
                        Place
                      </Button>
                    </Stack.Item>
                  </Stack>
                </Stack.Item>
              ) : (
                <Stack.Item key={e.id}>
                  <Stack align="center">
                    <Stack.Item>
                      <DecorIcon entry={e} />
                    </Stack.Item>
                    <Stack.Item grow>
                      <Box bold>{e.name}</Box>
                      <Box color="label" fontSize="85%">
                        {e.category} · {e.desc} ·{' '}
                        {e.unlimited
                          ? e.unlocked
                            ? 'unlocked, unlimited'
                            : 'one-time unlock, unlimited use'
                          : `owned ${e.owned}/${e.max_owned}`}
                      </Box>
                    </Stack.Item>
                    <Stack.Item>
                      <Button
                        icon="droplet"
                        disabled={
                          busy ||
                          vouchers < e.cost ||
                          (e.unlimited ? e.unlocked : e.owned >= e.max_owned)
                        }
                        onClick={() => act('buy', { id: e.id })}
                      >
                        {e.cost}
                      </Button>
                    </Stack.Item>
                  </Stack>
                </Stack.Item>
              ),
            )}
          </Stack>
        </Section>
      </Stack.Item>
      {mode === 'inventory' && (
        <Stack.Item color="label" fontSize="85%">
          Place gives you a placer. Click a free spot in your residence to set a
          piece down. Pieces only go inside your own plot, and stock returns
          when one is put away, reverted or abandoned.
        </Stack.Item>
      )}
    </Stack>
  );
};
