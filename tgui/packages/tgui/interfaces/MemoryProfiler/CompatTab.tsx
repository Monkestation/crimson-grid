// THIS IS A CRIMSON UI FILE
import {
  Box,
  Button,
  LabeledList,
  NoticeBox,
  Section,
  Stack,
  Table,
} from 'tgui-core/components';

import { useBackend } from '../../backend';
import { bytes, count, meta_for } from './format';
import { EmptyState, NumCell, ReportHeader } from './parts';
import type { Data } from './types';

// `pre-wrap` is what keeps BYOND's raw output on more than one line, which is why this
// isn't the `Mono` from parts.tsx.
const MONOSPACE = { fontFamily: 'monospace', whiteSpace: 'pre-wrap' } as const;

function names_or_none(labels: string[] | undefined) {
  return labels?.length ? labels.join(', ') : 'none';
}

export function CompatTab() {
  const { act, data } = useBackend<Data>();
  const { compat_report, coverage, debug_text, busy, report_meta } = data;

  return (
    <Stack fill vertical>
      <Stack.Item>
        <Section>
          <ReportHeader
            label="Compare with BYOND"
            busy={busy}
            onCapture={() => act('capture_compat')}
            meta={meta_for(report_meta, 'compat')}
          />
        </Section>
      </Stack.Item>
      <Stack.Item grow>
        <Section fill scrollable>
          <Stack vertical>
            {!compat_report ? (
              <Stack.Item>
                <EmptyState>Nothing compared yet.</EmptyState>
              </Stack.Item>
            ) : (
              <>
                <Stack.Item>
                  <Section title="byond_memprofile">
                    <Table>
                      <Table.Row header>
                        <Table.Cell>Kind</Table.Cell>
                        <Table.Cell collapsing>Count</Table.Cell>
                        <Table.Cell collapsing>Bytes</Table.Cell>
                      </Table.Row>
                      {compat_report.memprofile.map((row) => (
                        <Table.Row key={row.label} className="candystripe">
                          <Table.Cell>{row.label}</Table.Cell>
                          <NumCell>{count(row.count)}</NumCell>
                          <NumCell>{bytes(row.bytes)}</NumCell>
                        </Table.Row>
                      ))}
                    </Table>
                  </Section>
                </Stack.Item>
                <Stack.Item>
                  <Section title="BYOND GetServerMemUsage">
                    {compat_report.byond_available &&
                    compat_report.byond_raw ? (
                      <Box style={MONOSPACE}>{compat_report.byond_raw}</Box>
                    ) : (
                      <NoticeBox color="yellow">
                        BYOND's report is unavailable. It only exists on
                        Windows.
                      </NoticeBox>
                    )}
                  </Section>
                </Stack.Item>
              </>
            )}
            <Stack.Item>
              <Section title="Coverage">
                {!coverage ? (
                  <EmptyState>The extension did not start.</EmptyState>
                ) : (
                  <LabeledList>
                    <LabeledList.Item label="Build">
                      {coverage.build}
                    </LabeledList.Item>
                    <LabeledList.Item label="Scanned" color="good">
                      {names_or_none(coverage.scanned)}
                    </LabeledList.Item>
                    <LabeledList.Item label="Double-checked" color="teal">
                      {names_or_none(coverage.forward_validated)}
                    </LabeledList.Item>
                    <LabeledList.Item label="Guessed at" color="average">
                      {names_or_none(coverage.fallback)}
                    </LabeledList.Item>
                    <LabeledList.Item label="Could not reach" color="bad">
                      {names_or_none(coverage.unavailable)}
                    </LabeledList.Item>
                  </LabeledList>
                )}
              </Section>
            </Stack.Item>
            <Stack.Item>
              <Section
                title="Extension debug log"
                buttons={
                  <Button
                    icon="download"
                    tooltip="Clears the log on the extension side"
                    disabled={!!busy}
                    onClick={() => act('drain_debug')}
                  >
                    Fetch
                  </Button>
                }
              >
                {debug_text ? (
                  <Box style={MONOSPACE}>{debug_text}</Box>
                ) : (
                  <Box color="label">Empty.</Box>
                )}
              </Section>
            </Stack.Item>
          </Stack>
        </Section>
      </Stack.Item>
    </Stack>
  );
}
