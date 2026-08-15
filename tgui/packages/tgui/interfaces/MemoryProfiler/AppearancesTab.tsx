// THIS IS A CRIMSON UI FILE
import { useState } from 'react';
import {
  Box,
  NoticeBox,
  Section,
  Stack,
  Tabs,
  Tooltip,
} from 'tgui-core/components';

import { useBackend } from '../../backend';
import { AppearanceHolders, AppearanceRanking } from './AppearanceTables';
import { bytes, count, exact, meta_for } from './format';
import { EmptyState, ReportHeader } from './parts';
import type { AppearanceDetails, Data, StorageRow } from './types';

enum View {
  Icons = 'icons',
  States = 'states',
  Holders = 'holders',
}

function Pool(props: { pool: StorageRow; unlisted?: string }) {
  const { pool, unlisted } = props;
  const parts = [
    { label: 'Live records', value: pool.live_bytes, color: 'teal' },
    { label: 'Unused slots', value: pool.unused_bytes, color: 'orange' },
    { label: 'ID table', value: pool.id_table_bytes, color: 'blue' },
  ];

  return (
    <Section>
      <Stack align="center">
        <Stack.Item grow>
          <Box color="label">Total reserved</Box>
          <Box bold fontSize="1.4rem">
            {bytes(pool.bytes)}
          </Box>
        </Stack.Item>
        <Stack.Item grow>
          <Box color="label">Live appearances</Box>
          <Box bold fontSize="1.4rem">
            {count(pool.count)}
          </Box>
        </Stack.Item>
        {parts.map(({ label, value, color }) => (
          <Stack.Item grow key={label}>
            <Box color="label">
              <Box
                inline
                backgroundColor={color}
                width={0.8}
                height={0.8}
                mr={0.5}
              />
              {label}
            </Box>
            <Box bold fontSize="1.4rem">
              {value == null ? 'N/A' : bytes(value)}
            </Box>
          </Stack.Item>
        ))}
      </Stack>
      {parts.every((part) => part.value != null) && (
        <Box mt={1} height={0.6} style={{ display: 'flex' }}>
          {parts.map(({ label, value, color }) => (
            <Tooltip key={label} content={`${label}: ${count(value)} bytes`}>
              <Box backgroundColor={color} style={{ flexGrow: exact(value) }} />
            </Tooltip>
          ))}
        </Box>
      )}
      {exact(unlisted) > 0 && (
        <Box color="label" mt={1}>
          Live records without an icon ranking: {count(unlisted)}
        </Box>
      )}
    </Section>
  );
}

function Rankings(props: { details: AppearanceDetails; pool: StorageRow }) {
  const { details, pool } = props;
  const [view, setView] = useState(View.Icons);
  const truncated = details[`${view}_truncated`];
  const skipped = details.holders_skipped;

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Tabs fluid>
          <Tabs.Tab
            icon="image"
            selected={view === View.Icons}
            onClick={() => setView(View.Icons)}
          >
            Icons
          </Tabs.Tab>
          <Tabs.Tab
            icon="layer-group"
            selected={view === View.States}
            onClick={() => setView(View.States)}
          >
            Icon states
          </Tabs.Tab>
          <Tabs.Tab
            icon="link"
            selected={view === View.Holders}
            onClick={() => setView(View.Holders)}
          >
            Attached to
          </Tabs.Tab>
        </Tabs>
      </Stack.Item>
      {!!truncated && (
        <Stack.Item>
          <NoticeBox color="yellow">
            Showing the top {details[view].length} groups. Dump to a file from
            Overview for the rest.
          </NoticeBox>
        </Stack.Item>
      )}
      {view === View.Holders && skipped.length > 0 && (
        <Stack.Item>
          <NoticeBox color="yellow">
            Not counted: {skipped.join(', ')}
          </NoticeBox>
        </Stack.Item>
      )}
      <Stack.Item grow>
        {view === View.Holders ? (
          <AppearanceHolders
            rows={details.holders}
            layers={!skipped.includes('overlays and underlays')}
          />
        ) : (
          <AppearanceRanking
            key={view}
            rows={details[view]}
            showStates={view === View.States}
            liveBytes={exact(pool.live_bytes)}
          />
        )}
      </Stack.Item>
    </Stack>
  );
}

export function AppearancesTab() {
  const { act, data } = useBackend<Data>();
  const { busy, census, report_meta } = data;
  const pool = census?.footer.storage?.find(
    (row) => row.label === 'appearances',
  );
  const details = census?.footer.appearance_details;

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Section>
          <ReportHeader
            label="Scan everything"
            busy={busy}
            onCapture={() => act('capture_census')}
            meta={meta_for(report_meta, 'census')}
          />
        </Section>
      </Stack.Item>
      {!census ? (
        <Stack.Item>
          <EmptyState>
            No scan yet. The server freezes while it scans.
          </EmptyState>
        </Stack.Item>
      ) : !pool?.walked ? (
        <Stack.Item>
          <NoticeBox color="yellow">
            Appearance memory is unavailable for this scan.
          </NoticeBox>
        </Stack.Item>
      ) : (
        <>
          <Stack.Item>
            <Pool pool={pool} unlisted={details?.unlisted} />
          </Stack.Item>
          <Stack.Item grow>
            {!details || details.unavailable ? (
              <NoticeBox color="yellow">
                {details?.unavailable ||
                  'This scan has no appearance rankings.'}
              </NoticeBox>
            ) : (
              <Rankings details={details} pool={pool} />
            )}
          </Stack.Item>
        </>
      )}
    </Stack>
  );
}
