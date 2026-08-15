// THIS IS A CRIMSON UI FILE
import { sortBy } from 'es-toolkit';
import { useState } from 'react';
import { Box, Section, Table } from 'tgui-core/components';
import { createSearch } from 'tgui-core/string';

import { SearchBar } from '../common/SearchBar';
import { count, exact } from './format';
import { BytesBar, NumCell, PathCell, SortCell, use_sort } from './parts';
import type { AppearanceHolder, AppearanceRow, Exact } from './types';

function live_share(value: Exact, total: number) {
  if (!total) {
    return 'N/A';
  }
  const share = (100 * exact(value)) / total;
  return share > 0 && share < 0.01 ? '<0.01%' : `${share.toFixed(2)}%`;
}

type RankKey = 'icon' | 'state' | 'count' | 'bytes';
const RANK_VALUES: Record<RankKey, (row: AppearanceRow) => string | number> = {
  icon: (row) => row.icon,
  state: (row) => row.state ?? '',
  count: (row) => exact(row.count),
  bytes: (row) => exact(row.bytes),
};

export function AppearanceRanking(props: {
  rows: AppearanceRow[];
  showStates: boolean;
  liveBytes: number;
}) {
  const { rows, showStates, liveBytes } = props;
  const [search, setSearch] = useState('');
  const { sort, sort_props } = use_sort<RankKey>('bytes');
  const matches = createSearch(
    search,
    (row: AppearanceRow) => `${row.icon} ${row.state ?? ''}`,
  );
  const sorted = sortBy(rows.filter(matches), [RANK_VALUES[sort.key]]);
  const largest = Math.max(1, ...rows.map((row) => exact(row.bytes)));

  return (
    <Section
      fill
      scrollable
      title={
        showStates
          ? 'Live appearances by icon and state'
          : 'Live appearances by icon'
      }
      buttons={
        <SearchBar
          query={search}
          onSearch={setSearch}
          placeholder={
            showStates ? 'Filter icons or states...' : 'Filter icons...'
          }
          style={{ width: '20rem' }}
        />
      }
    >
      <Table>
        <Table.Row header>
          <SortCell {...sort_props('icon')}>Icon</SortCell>
          {showStates && <SortCell {...sort_props('state')}>State</SortCell>}
          <SortCell collapsing {...sort_props('count')}>
            Distinct
          </SortCell>
          <Table.Cell collapsing>Share of live</Table.Cell>
          <SortCell {...sort_props('bytes')}>Memory</SortCell>
        </Table.Row>
        {(sort.desc ? sorted.reverse() : sorted).map((row) => (
          <Table.Row
            key={JSON.stringify([row.icon_id, row.state])}
            className="candystripe"
          >
            <PathCell>{row.icon}</PathCell>
            {showStates && (
              <PathCell>
                {row.state || <Box color="label">Default</Box>}
              </PathCell>
            )}
            <NumCell>{count(row.count)}</NumCell>
            <NumCell>{live_share(row.bytes, liveBytes)}</NumCell>
            <Table.Cell width="30%">
              <BytesBar value={row.bytes} max={largest} />
            </Table.Cell>
          </Table.Row>
        ))}
      </Table>
      {!sorted.length && (
        <Box color="label" mt={1}>
          {search ? 'No matching rows.' : 'No live appearances.'}
        </Box>
      )}
    </Section>
  );
}

type HolderKey = keyof Omit<AppearanceHolder, 'icon_id'> | 'total';
const HOLDER_VALUES: Record<
  HolderKey,
  (row: AppearanceHolder) => string | number
> = {
  typepath: (row) => row.typepath,
  icon: (row) => row.icon,
  direct: (row) => exact(row.direct),
  overlays: (row) => exact(row.overlays),
  underlays: (row) => exact(row.underlays),
  total: (row) =>
    exact(row.direct) + exact(row.overlays) + exact(row.underlays),
};

export function AppearanceHolders(props: {
  rows: AppearanceHolder[];
  layers: boolean;
}) {
  const { rows, layers } = props;
  const [search, setSearch] = useState('');
  const { sort, sort_props } = use_sort<HolderKey>(layers ? 'total' : 'direct');
  const matches = createSearch(
    search,
    (row: AppearanceHolder) => `${row.typepath} ${row.icon}`,
  );
  const sorted = sortBy(rows.filter(matches), [HOLDER_VALUES[sort.key]]);

  return (
    <Section
      fill
      scrollable
      title="Uses by type and icon"
      buttons={
        <SearchBar
          query={search}
          onSearch={setSearch}
          placeholder="Filter types or icons..."
          style={{ width: '20rem' }}
        />
      }
    >
      <Table>
        <Table.Row header>
          <SortCell {...sort_props('typepath')}>Typepath</SortCell>
          <SortCell {...sort_props('icon')}>Icon</SortCell>
          <SortCell collapsing {...sort_props('direct')}>
            Direct
          </SortCell>
          {layers && (
            <>
              <SortCell collapsing {...sort_props('overlays')}>
                Overlays
              </SortCell>
              <SortCell collapsing {...sort_props('underlays')}>
                Underlays
              </SortCell>
              <SortCell collapsing {...sort_props('total')}>
                Uses
              </SortCell>
            </>
          )}
        </Table.Row>
        {(sort.desc ? sorted.reverse() : sorted).map((row) => (
          <Table.Row
            key={`${row.icon_id}:${row.typepath}`}
            className="candystripe"
          >
            <PathCell>{row.typepath}</PathCell>
            <PathCell>{row.icon}</PathCell>
            <NumCell>{count(row.direct)}</NumCell>
            {layers && (
              <>
                <NumCell>{count(row.overlays)}</NumCell>
                <NumCell>{count(row.underlays)}</NumCell>
                <NumCell>{count(HOLDER_VALUES.total(row))}</NumCell>
              </>
            )}
          </Table.Row>
        ))}
      </Table>
      {!sorted.length && (
        <Box color="label" mt={1}>
          {search ? 'No matching rows.' : 'No attachments found.'}
        </Box>
      )}
    </Section>
  );
}
