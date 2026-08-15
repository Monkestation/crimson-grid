// THIS IS A CRIMSON UI FILE
import {
  Box,
  LabeledList,
  NoticeBox,
  Section,
  Stack,
  Table,
} from 'tgui-core/components';

import { useBackend } from '../../backend';
import { Dumps } from './Dumps';
import { bytes, count, exact, meta_for } from './format';
import { Honesty } from './Honesty';
import {
  BytesBar,
  EmptyState,
  PathCell,
  ReportHeader,
  SkipBreakdown,
  UnattributedList,
} from './parts';
import type { Census, Data, Retained } from './types';

/**
 * who's holding all the list bytes, when we managed to work that out. a scan that
 * couldn't gets the notice instead: this whole section is who-holds-what, and a column
 * of `0 B` would claim nothing is holding anything, which is a hell of a thing to say
 * when you named exactly zero owners.
 */
function RetainedSection(props: { census: Census }) {
  const { census } = props;

  // has to be `!== undefined` - it's a string, and an empty one is falsy, which would
  // quietly drop us into the wrong half of the union. don't "simplify" this.
  if (census.owners_unavailable !== undefined) {
    return (
      <Section title="List bytes by holder">
        <NoticeBox>Owners unavailable: {census.owners_unavailable}</NoticeBox>
      </Section>
    );
  }

  return <RetainedTable retained={census.retained} />;
}

function RetainedTable(props: { retained: Retained }) {
  const { retained } = props;

  const largest = Math.max(
    1,
    ...retained.by_type.map((row) => exact(row.bytes)),
  );

  return (
    <Section title="List bytes by holder">
      <UnattributedList unattributed={retained} />
      <Table mt={1}>
        <Table.Row header>
          <Table.Cell>Typepath</Table.Cell>
          <Table.Cell>Bytes</Table.Cell>
        </Table.Row>
        {retained.by_type.map((row) => (
          <Table.Row key={row.typepath} className="candystripe">
            <PathCell>{row.typepath}</PathCell>
            <Table.Cell>
              <BytesBar value={row.bytes} max={largest} color="olive" />
            </Table.Cell>
          </Table.Row>
        ))}
      </Table>
    </Section>
  );
}

export function Overview() {
  const { act, data } = useBackend<Data>();
  const { census, busy, report_meta, base_sizes } = data;
  const appearances = census?.footer.storage?.find(
    (row) => row.label === 'appearances',
  );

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
      <Stack.Item grow>
        <Section fill scrollable>
          <Stack vertical>
            {!census ? (
              <Stack.Item>
                <EmptyState>
                  No scan yet. The server freezes while it scans.
                </EmptyState>
              </Stack.Item>
            ) : (
              <>
                <Stack.Item>
                  <Section title="Totals">
                    <LabeledList>
                      <LabeledList.Item label="Instances">
                        {count(census.total_instances)} across{' '}
                        {count(census.types_total)} typepaths, holding{' '}
                        {bytes(census.total_self_bytes)}
                      </LabeledList.Item>
                      <LabeledList.Item label="Lists">
                        {count(census.lists_total)} holding{' '}
                        {bytes(census.list_bytes)}
                      </LabeledList.Item>
                      {!!appearances && (
                        <LabeledList.Item label="Appearances">
                          {appearances.walked
                            ? `${count(appearances.count)} live, ${bytes(appearances.bytes)} reserved`
                            : 'Unavailable'}
                        </LabeledList.Item>
                      )}
                      {/* an orphan count is a claim about owners, and a scan that
                          named no owners has no claim to make. a `0` here would
                          read as "all accounted for". */}
                      {census.owners_unavailable !== undefined ? (
                        <LabeledList.Item label="Orphans" color="average">
                          Unknown
                        </LabeledList.Item>
                      ) : (
                        <LabeledList.Item
                          label="Orphans"
                          color={
                            exact(census.orphan_lists) > 0
                              ? 'average'
                              : undefined
                          }
                        >
                          {count(census.orphan_lists)} lists
                        </LabeledList.Item>
                      )}
                      <SkipBreakdown header={census} />
                      <LabeledList.Item label="Var rows">
                        {count(census.var_rows_total)} rows across{' '}
                        {count(census.vars_total)} names, costing{' '}
                        {bytes(census.var_bytes)}
                      </LabeledList.Item>
                      <LabeledList.Item label="Build">
                        {census.build}
                      </LabeledList.Item>
                    </LabeledList>
                  </Section>
                </Stack.Item>
                <Stack.Item>
                  <RetainedSection census={census} />
                </Stack.Item>
                <Stack.Item>
                  <Honesty footer={census.footer} />
                </Stack.Item>
              </>
            )}
            <Stack.Item>
              <Dumps />
            </Stack.Item>
            <Stack.Item>
              <Section title="Base sizes">
                <LabeledList>
                  {base_sizes.map((entry) => (
                    <LabeledList.Item key={entry.label} label={entry.label}>
                      {entry.bytes} B
                      {!!entry.note && (
                        <Box inline color="average" ml={1}>
                          - {entry.note}
                        </Box>
                      )}
                    </LabeledList.Item>
                  ))}
                </LabeledList>
              </Section>
            </Stack.Item>
          </Stack>
        </Section>
      </Stack.Item>
    </Stack>
  );
}
