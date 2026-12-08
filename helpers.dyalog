:Namespace Helpers

    dtype←{
        code←⎕DR ⍵
        codes←11 80 83 160 163 320 323 326 643 645 1287 1289
        names←'Boolean (1-bit)' '8-bit character' '8-bit integer' '16-bit character' '16-bit integer' '32-bit character' '32-bit integer' 'Nested array' '64-bit integer' '64-bit binary floating point' '128-bit decimal floating point' '128-bit complex'
        ~code∊codes:'unlisted representation'
        ⊃names[codes⍳code]
    }

    numeric_type←{(⍕⎕DR ⍵),' : ',dtype ⍵}

    info←{
        s←'shape: [',(⍕⍴⍵),']  rank: ',(⍕≢⍴⍵),'  count: ',(⍕≢,⍵),'  depth: ',(⍕≡⍵),'  dtype: ',numeric_type ⍵
        numeric←(1≥≡⍵)∧(0≠≢,⍵)∧(⎕DR ⍵)∊11 83 163 323 645 1287
        ~numeric:s
        s,'  min: ',(⍕⌊/,⍵),'  max: ',⍕⌈/,⍵
    }

:EndNamespace
