# Framlög

Framlög til verkefnisins eru vel þegin. Ábendingar (e. *issues*) og breytingartillögur (e. *pull requests*) eru vel þegnar, einkum:

- **Leiðréttingar á niðurstöðum.** Ef villa sem skráð er í `results/` er ekki villa, eða hefur verið lagfærð með síðari
  lagabreytingu, skal stofna ábendingu. Tilgreinið ákvæðið og heimildina (Stjórnartíðindi, útgáfu Lagasafns eða Reglugerðasafn).
- **Athugasemdir við túlkun reglna.** Ábendingar um ranga aðila, skilyrði, tegundir reglna eða ákvæði sem vantar eru vel þegnar.
  Tilgreinið lögin eða reglugerðina, greinina og tilvitnun reglunnar, t.d. „27. gr. stjórnsýslulaga nr. 37/1993“.
- Endurbætur á kjarnanum, frumvarpsgreininum og skriftunum í `tools/`.

## Grundvallarreglur

1. **Engar flýtileiðir í sönnunum.** `sorry`, `admit`, `native_decide`, ný `axiom`, `implemented_by` og `@[extern` eru ekki leyfð;
   `tools/audit.sh` og sneiðaskrifturnar hafna þeim. Setningar mega aðeins byggja á frumsendunum `propext`, `Classical.choice` og
   `Quot.sound`.
2. **Þekkingarfræðilegu mörkin haldast.** Aldrei má bæta við leið til að breyta `Attestation` eða túlkun merktri `Basis` í
   `Proved`. Nýir smiðir `Cert` verða að byggja á Bool-prófara og hafa samsvarandi tilvik í `Cert.sound`.
3. **Engar ýktar fullyrðingar.** Í skjölun, niðurstöðum og lýsingum breytingartillagna skal tilgreina hvort fullyrðing byggist á
   kjarnavottorði eða sé skráð túlkun. Kjarninn sannreynir formgerð; hann sannar ekki lagalega merkingu.
4. **Gagnaeiningar.** Breytingar á gagnaeiningum í `IsLaw/Generated/` skulu vera vísvitandi og skráðar; keyra skal athugun á
   viðkomandi sneið að nýju.
5. **Engar netbeiðnir.** Hvorki Lean-kóðinn né niðurstöðuvefurinn mega sækja gögn af netinu; engar ytri efnisveitur (CDN) eða
   leturgerðir.

## Áður en breytingartillaga er send

```bash
lake build
bash tools/audit.sh
# ef breytt var IsLaw/Generated/Statutes, IsLaw/Generated/Regulations eða kjarnatögum sem sneiðarnar nota:
bash tools/build-shards.sh 6
bash tools/build-reg-shards.sh 8
```

Full sannprófun sneiða krefst a.m.k. 32 GB vinnsluminnis. Til að athuga aðeins valdar sneiðar má nota umhverfisbreytuna `SHARD_SAMPLE`
(sjá [docs/NOTKUN.md](docs/NOTKUN.md#athugun-valinna-sneiða)).

Sneiðaskrifturnar skrifa yfir `results/build-log*.txt`. Þær skrár skal aðeins senda inn ef breytingunni er ætlað að uppfæra skráðar
niðurstöður. Sendið ekki inn `.lake/` eða `build/`.

## Leyfi

Með því að leggja fram efni samþykkir framlagsaðili að framlagið falli undir leyfið CC BY-NC 4.0 ([LICENSE](LICENSE)) og að Legalcode megi jafnframt veita leyfi til notkunar þess í viðskiptaskyni.
