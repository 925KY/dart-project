/// Common words and passwords that attackers try first.
/// Lowercase letters only, at least four characters each.
const String _words = '''
about above abuse actor admin adult after again agent agree ahead alarm album alert alien alive allow alone along alpha angel anger angle angry animal apple april arrow aside asset avoid award aware
baby back badge bacon ball banana band bank base basket batman beach bear beauty beer bell best beta bible bike bird birthday black blue board body bomb bond bone book boom boss bottle brain brandy bread bright brother brown bubble buddy buffalo bulldog butter butterfly
cake call camera canada candy captain carlos cartoon castle chance change charlie cheese chelsea cherry chicken child chocolate christ cigar circle city classic clock cloud coffee color computer cookie cool cooper copper cowboy crazy cream cricket crystal
daddy daisy dallas dance dark dave david dawn death delta demon dennis diamond diesel dirty doctor dolphin donald donkey dragon dream driver drums duck eagle earth easy edward eight elephant elite emily empire engine england enter eric europe evil
falcon family fantasy farmer father fender fire fish flash flower flying football forest forever fox france freedom friend frog fuck funny future galaxy game garden gary gateway george ghost giant ginger girl gold golden golf gordon green guitar gunner
hacker hammer happy harley harry hawk heart heaven hello helpme hockey home honey hope horse hotdog house hunter hunting husky iceman india indigo insane iloveyou iron island jack jaguar james jasmine jason jazz jessica joker jordan joseph joshua journey judge jungle junior justin
kelly kevin killer king kitten kitty knight koala lady lakers lemon leader legend letmein light lion little lizard london lonely loser love lover lucky magic mailman maggie maria marine mario market martin master matrix maverick maxwell mercedes merlin michael michelle mickey midnight miller million minnie mirror mobile monday money monkey monster moon morgan morning mother mountain movie muffin music mustang
naked nascar nathan ninja nicholas nicole night nikita nintendo nirvana nissan noodle north november number office oliver olivia orange oscar panda pants paris parker parrot partner pass password patrick peace peanut pepper phoenix photo piano pickle pizza planet player please pokemon police pookie porsche power prince princess puppy purple qwerty
queen rabbit rachel racing rainbow raven rebel redsox ricardo river robert robot rocket rocky roman rose royal runner russia sabrina sailor salmon samantha samsung sandra saturn scooter scorpio scott secret security sergey shadow shannon shark sheep shelby shield shit silver simple skater slayer smith smile snake snoopy snow soccer soldier sparky speed spider spirit spring star starwars steelers steven stella storm strong student sugar summer sunday sunrise sunshine super superman surfer sweet swimming sydney tennis test tiger tigger tiny titan today tomcat tommy toyota travis trinity trouble truck trust turtle tweety
united valentine vampire velvet victor viking violet voyager walker wallet warrior water welcome western whale white wilson window winner winter wizard wolf wonder woody xavier yankee yellow zebra zero zombie
tuesday wednesday thursday friday saturday january february march june july august september october december
''';

/// Set of known words, built once.
final Set<String> commonWords =
    _words.split(RegExp(r'\s+')).where((w) => w.length >= 4).toSet();
