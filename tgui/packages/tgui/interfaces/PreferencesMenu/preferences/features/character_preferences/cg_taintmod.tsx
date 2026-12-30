// THIS IS A Crimson Grid UI FILE
import { FeatureNumberInput, type FeatureNumeric } from '../base';

export const wyrm_taint_mod: FeatureNumeric = {
  name: 'Wyrm Taint Modifier',
  description:
    'A number between 0 and 5 which represents your level of taint to Synse Wyrm.  It will only take effect if you are not tainted from another merit or tribe.',
  component: FeatureNumberInput,
};
