-- 8 İngilizce klasik (kaynak: Project Gutenberg, kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/5 — dosyaları SIRAYLA çalıştır. Bu dosyada: gatsby, dorian-gray, dracula
begin;
-- gatsby (9 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('gatsby', $kitap$F. Scott Fitzgerald$kitap$, array['roman', 'klasik']::text[], '#1E3A4A', '#F3E6C8', null, $kitap${"tr": "Caz Çağı'nda Long Island: gizemli milyoner Jay Gatsby'nin, kaybettiği aşkı Daisy'ye ulaşmak için kurduğu ışıltılı dünya ve Amerikan rüyasının karanlık yüzü.", "en": "Long Island in the Jazz Age: the mysterious millionaire Jay Gatsby, the glittering world he builds to win back Daisy, and the dark side of the American dream.", "uz": "Jaz davridagi Long-Aylend: sirli millioner Jey Getsbining yo‘qotgan muhabbati Deyzini qaytarish uchun qurgan yaltiroq dunyosi va Amerika orzusining qorong‘i yuzi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('gatsby', 'en', $kitap$The Great Gatsby$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'gatsby' and lang = 'en' and idx >= 9;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 0, $kitap$Chapter I$kitap$, $kitap$In my younger and more vulnerable years my father gave me some advice that I’ve been turning over in my mind ever since.

“Whenever you feel like criticizing anyone,” he told me, “just remember that all the people in this world haven’t had the advantages that you’ve had.”

He didn’t say any more, but we’ve always been unusually communicative in a reserved way, and I understood that he meant a great deal more than that. In consequence, I’m inclined to reserve all judgements, a habit that has opened up many curious natures to me and also made me the victim of not a few veteran bores. The abnormal mind is quick to detect and attach itself to this quality when it appears in a normal person, and so it came about that in college I was unjustly accused of being a politician, because I was privy to the secret griefs of wild, unknown men. Most of the confidences were unsought—frequently I have feigned sleep, preoccupation, or a hostile levity when I realized by some unmistakable sign that an intimate revelation was quivering on the horizon; for the intimate revelations of young men, or at least the terms in which they express them, are usually plagiaristic and marred by obvious suppressions. Reserving judgements is a matter of infinite hope. I am still a little afraid of missing something if I forget that, as my father snobbishly suggested, and I snobbishly repeat, a sense of the fundamental decencies is parcelled out unequally at birth.

And, after boasting this way of my tolerance, I come to the admission that it has a limit. Conduct may be founded on the hard rock or the wet marshes, but after a certain point I don’t care what it’s founded on. When I came back from the East last autumn I felt that I wanted the world to be in uniform and at a sort of moral attention forever; I wanted no more riotous excursions with privileged glimpses into the human heart. Only Gatsby, the man who gives his name to this book, was exempt from my reaction—Gatsby, who represented everything for which I have an unaffected scorn. If personality is an unbroken series of successful gestures, then there was something gorgeous about him, some heightened sensitivity to the promises of life, as if he were related to one of those intricate machines that register earthquakes ten thousand miles away. This responsiveness had nothing to do with that flabby impressionability which is dignified under the name of the “creative temperament”—it was an extraordinary gift for hope, a romantic readiness such as I have never found in any other person and which it is not likely I shall ever find again. No—Gatsby turned out all right at the end; it is what preyed on Gatsby, what foul dust floated in the wake of his dreams that temporarily closed out my interest in the abortive sorrows and short-winded elations of men.

————————————————————————————————————

My family have been prominent, well-to-do people in this Middle Western city for three generations. The Carraways are something of a clan, and we have a tradition that we’re descended from the Dukes of Buccleuch, but the actual founder of my line was my grandfather’s brother, who came here in fifty-one, sent a substitute to the Civil War, and started the wholesale hardware business that my father carries on today.

I never saw this great-uncle, but I’m supposed to look like him—with special reference to the rather hard-boiled painting that hangs in father’s office. I graduated from New Haven in 1915, just a quarter of a century after my father, and a little later I participated in that delayed Teutonic migration known as the Great War. I enjoyed the counter-raid so thoroughly that I came back restless. Instead of being the warm centre of the world, the Middle West now seemed like the ragged edge of the universe—so I decided to go East and learn the bond business. Everybody I knew was in the bond business, so I supposed it could support one more single man. All my aunts and uncles talked it over as if they were choosing a prep school for me, and finally said, “Why—ye-es,” with very grave, hesitant faces. Father agreed to finance me for a year, and after various delays I came East, permanently, I thought, in the spring of twenty-two.

The practical thing was to find rooms in the city, but it was a warm season, and I had just left a country of wide lawns and friendly trees, so when a young man at the office suggested that we take a house together in a commuting town, it sounded like a great idea. He found the house, a weather-beaten cardboard bungalow at eighty a month, but at the last minute the firm ordered him to Washington, and I went out to the country alone. I had a dog—at least I had him for a few days until he ran away—and an old Dodge and a Finnish woman, who made my bed and cooked breakfast and muttered Finnish wisdom to herself over the electric stove.

It was lonely for a day or so until one morning some man, more recently arrived than I, stopped me on the road.

“How do you get to West Egg village?” he asked helplessly.

I told him. And as I walked on I was lonely no longer. I was a guide, a pathfinder, an original settler. He had casually conferred on me the freedom of the neighbourhood.

And so with the sunshine and the great bursts of leaves growing on the trees, just as things grow in fast movies, I had that familiar conviction that life was beginning over again with the summer.

There was so much to read, for one thing, and so much fine health to be pulled down out of the young breath-giving air. I bought a dozen volumes on banking and credit and investment securities, and they stood on my shelf in red and gold like new money from the mint, promising to unfold the shining secrets that only Midas and Morgan and Maecenas knew. And I had the high intention of reading many other books besides. I was rather literary in college—one year I wrote a series of very solemn and obvious editorials for the Yale News—and now I was going to bring back all such things into my life and become again that most limited of all specialists, the “well-rounded man.” This isn’t just an epigram—life is much more successfully looked at from a single window, after all.

It was a matter of chance that I should have rented a house in one of the strangest communities in North America. It was on that slender riotous island which extends itself due east of New York—and where there are, among other natural curiosities, two unusual formations of land. Twenty miles from the city a pair of enormous eggs, identical in contour and separated only by a courtesy bay, jut out into the most domesticated body of salt water in the Western hemisphere, the great wet barnyard of Long Island Sound. They are not perfect ovals—like the egg in the Columbus story, they are both crushed flat at the contact end—but their physical resemblance must be a source of perpetual wonder to the gulls that fly overhead. To the wingless a more interesting phenomenon is their dissimilarity in every particular except shape and size.

I lived at West Egg, the—well, the less fashionable of the two, though this is a most superficial tag to express the bizarre and not a little sinister contrast between them. My house was at the very tip of the egg, only fifty yards from the Sound, and squeezed between two huge places that rented for twelve or fifteen thousand a season. The one on my right was a colossal affair by any standard—it was a factual imitation of some Hôtel de Ville in Normandy, with a tower on one side, spanking new under a thin beard of raw ivy, and a marble swimming pool, and more than forty acres of lawn and garden. It was Gatsby’s mansion. Or, rather, as I didn’t know Mr. Gatsby, it was a mansion inhabited by a gentleman of that name. My own house was an eyesore, but it was a small eyesore, and it had been overlooked, so I had a view of the water, a partial view of my neighbour’s lawn, and the consoling proximity of millionaires—all for eighty dollars a month.

Across the courtesy bay the white palaces of fashionable East Egg glittered along the water, and the history of the summer really begins on the evening I drove over there to have dinner with the Tom Buchanans. Daisy was my second cousin once removed, and I’d known Tom in college. And just after the war I spent two days with them in Chicago.

Her husband, among various physical accomplishments, had been one of the most powerful ends that ever played football at New Haven—a national figure in a way, one of those men who reach such an acute limited excellence at twenty-one that everything afterward savours of anticlimax. His family were enormously wealthy—even in college his freedom with money was a matter for reproach—but now he’d left Chicago and come East in a fashion that rather took your breath away: for instance, he’d brought down a string of polo ponies from Lake Forest. It was hard to realize that a man in my own generation was wealthy enough to do that.

Why they came East I don’t know. They had spent a year in France for no particular reason, and then drifted here and there unrestfully wherever people played polo and were rich together. This was a permanent move, said Daisy over the telephone, but I didn’t believe it—I had no sight into Daisy’s heart, but I felt that Tom would drift on forever seeking, a little wistfully, for the dramatic turbulence of some irrecoverable football game.

And so it happened that on a warm windy evening I drove over to East Egg to see two old friends whom I scarcely knew at all. Their house was even more elaborate than I expected, a cheerful red-and-white Georgian Colonial mansion, overlooking the bay. The lawn started at the beach and ran towards the front door for a quarter of a mile, jumping over sundials and brick walks and burning gardens—finally when it reached the house drifting up the side in bright vines as though from the momentum of its run. The front was broken by a line of French windows, glowing now with reflected gold and wide open to the warm windy afternoon, and Tom Buchanan in riding clothes was standing with his legs apart on the front porch.

He had changed since his New Haven years. Now he was a sturdy straw-haired man of thirty, with a rather hard mouth and a supercilious manner. Two shining arrogant eyes had established dominance over his face and gave him the appearance of always leaning aggressively forward. Not even the effeminate swank of his riding clothes could hide the enormous power of that body—he seemed to fill those glistening boots until he strained the top lacing, and you could see a great pack of muscle shifting when his shoulder moved under his thin coat. It was a body capable of enormous leverage—a cruel body.

His speaking voice, a gruff husky tenor, added to the impression of fractiousness he conveyed. There was a touch of paternal contempt in it, even toward people he liked—and there were men at New Haven who had hated his guts.

“Now, don’t think my opinion on these matters is final,” he seemed to say, “just because I’m stronger and more of a man than you are.” We were in the same senior society, and while we were never intimate I always had the impression that he approved of me and wanted me to like him with some harsh, defiant wistfulness of his own.

We talked for a few minutes on the sunny porch.

“I’ve got a nice place here,” he said, his eyes flashing about restlessly.

Turning me around by one arm, he moved a broad flat hand along the front vista, including in its sweep a sunken Italian garden, a half acre of deep, pungent roses, and a snub-nosed motorboat that bumped the tide offshore.

“It belonged to Demaine, the oil man.” He turned me around again, politely and abruptly. “We’ll go inside.”

We walked through a high hallway into a bright rosy-coloured space, fragilely bound into the house by French windows at either end. The windows were ajar and gleaming white against the fresh grass outside that seemed to grow a little way into the house. A breeze blew through the room, blew curtains in at one end and out the other like pale flags, twisting them up toward the frosted wedding-cake of the ceiling, and then rippled over the wine-coloured rug, making a shadow on it as wind does on the sea.

The only completely stationary object in the room was an enormous couch on which two young women were buoyed up as though upon an anchored balloon. They were both in white, and their dresses were rippling and fluttering as if they had just been blown back in after a short flight around the house. I must have stood for a few moments listening to the whip and snap of the curtains and the groan of a picture on the wall. Then there was a boom as Tom Buchanan shut the rear windows and the caught wind died out about the room, and the curtains and the rugs and the two young women ballooned slowly to the floor.

The younger of the two was a stranger to me. She was extended full length at her end of the divan, completely motionless, and with her chin raised a little, as if she were balancing something on it which was quite likely to fall. If she saw me out of the corner of her eyes she gave no hint of it—indeed, I was almost surprised into murmuring an apology for having disturbed her by coming in.

The other girl, Daisy, made an attempt to rise—she leaned slightly forward with a conscientious expression—then she laughed, an absurd, charming little laugh, and I laughed too and came forward into the room.

“I’m p-paralysed with happiness.”

She laughed again, as if she said something very witty, and held my hand for a moment, looking up into my face, promising that there was no one in the world she so much wanted to see. That was a way she had. She hinted in a murmur that the surname of the balancing girl was Baker. (I’ve heard it said that Daisy’s murmur was only to make people lean toward her; an irrelevant criticism that made it no less charming.)

At any rate, Miss Baker’s lips fluttered, she nodded at me almost imperceptibly, and then quickly tipped her head back again—the object she was balancing had obviously tottered a little and given her something of a fright. Again a sort of apology arose to my lips. Almost any exhibition of complete self-sufficiency draws a stunned tribute from me.

I looked back at my cousin, who began to ask me questions in her low, thrilling voice. It was the kind of voice that the ear follows up and down, as if each speech is an arrangement of notes that will never be played again. Her face was sad and lovely with bright things in it, bright eyes and a bright passionate mouth, but there was an excitement in her voice that men who had cared for her found difficult to forget: a singing compulsion, a whispered “Listen,” a promise that she had done gay, exciting things just a while since and that there were gay, exciting things hovering in the next hour.

I told her how I had stopped off in Chicago for a day on my way East, and how a dozen people had sent their love through me.

“Do they miss me?” she cried ecstatically.

“The whole town is desolate. All the cars have the left rear wheel painted black as a mourning wreath, and there’s a persistent wail all night along the north shore.”

“How gorgeous! Let’s go back, Tom. Tomorrow!” Then she added irrelevantly: “You ought to see the baby.”

“I’d like to.”

“She’s asleep. She’s three years old. Haven’t you ever seen her?”

“Never.”

“Well, you ought to see her. She’s—”

Tom Buchanan, who had been hovering restlessly about the room, stopped and rested his hand on my shoulder.

“What you doing, Nick?”

“I’m a bond man.”

“Who with?”

I told him.

“Never heard of them,” he remarked decisively.

This annoyed me.

“You will,” I answered shortly. “You will if you stay in the East.”

“Oh, I’ll stay in the East, don’t you worry,” he said, glancing at Daisy and then back at me, as if he were alert for something more. “I’d be a God damned fool to live anywhere else.”

At this point Miss Baker said: “Absolutely!” with such suddenness that I started—it was the first word she had uttered since I came into the room. Evidently it surprised her as much as it did me, for she yawned and with a series of rapid, deft movements stood up into the room.

“I’m stiff,” she complained, “I’ve been lying on that sofa for as long as I can remember.”

“Don’t look at me,” Daisy retorted, “I’ve been trying to get you to New York all afternoon.”

“No, thanks,” said Miss Baker to the four cocktails just in from the pantry. “I’m absolutely in training.”

Her host looked at her incredulously.

“You are!” He took down his drink as if it were a drop in the bottom of a glass. “How you ever get anything done is beyond me.”

I looked at Miss Baker, wondering what it was she “got done.” I enjoyed looking at her. She was a slender, small-breasted girl, with an erect carriage, which she accentuated by throwing her body backward at the shoulders like a young cadet. Her grey sun-strained eyes looked back at me with polite reciprocal curiosity out of a wan, charming, discontented face. It occurred to me now that I had seen her, or a picture of her, somewhere before.

“You live in West Egg,” she remarked contemptuously. “I know somebody there.”

“I don’t know a single—”

“You must know Gatsby.”

“Gatsby?” demanded Daisy. “What Gatsby?”

Before I could reply that he was my neighbour dinner was announced; wedging his tense arm imperatively under mine, Tom Buchanan compelled me from the room as though he were moving a checker to another square.

Slenderly, languidly, their hands set lightly on their hips, the two young women preceded us out on to a rosy-coloured porch, open toward the sunset, where four candles flickered on the table in the diminished wind.

“Why candles?” objected Daisy, frowning. She snapped them out with her fingers. “In two weeks it’ll be the longest day in the year.” She looked at us all radiantly. “Do you always watch for the longest day of the year and then miss it? I always watch for the longest day in the year and then miss it.”

“We ought to plan something,” yawned Miss Baker, sitting down at the table as if she were getting into bed.

“All right,” said Daisy. “What’ll we plan?” She turned to me helplessly: “What do people plan?”

Before I could answer her eyes fastened with an awed expression on her little finger.

“Look!” she complained; “I hurt it.”

We all looked—the knuckle was black and blue.

“You did it, Tom,” she said accusingly. “I know you didn’t mean to, but you did do it. That’s what I get for marrying a brute of a man, a great, big, hulking physical specimen of a—”

“I hate that word ‘hulking,’ ” objected Tom crossly, “even in kidding.”

“Hulking,” insisted Daisy.

Sometimes she and Miss Baker talked at once, unobtrusively and with a bantering inconsequence that was never quite chatter, that was as cool as their white dresses and their impersonal eyes in the absence of all desire. They were here, and they accepted Tom and me, making only a polite pleasant effort to entertain or to be entertained. They knew that presently dinner would be over and a little later the evening too would be over and casually put away. It was sharply different from the West, where an evening was hurried from phase to phase towards its close, in a continually disappointed anticipation or else in sheer nervous dread of the moment itself.

“You make me feel uncivilized, Daisy,” I confessed on my second glass of corky but rather impressive claret. “Can’t you talk about crops or something?”

I meant nothing in particular by this remark, but it was taken up in an unexpected way.

“Civilization’s going to pieces,” broke out Tom violently. “I’ve gotten to be a terrible pessimist about things. Have you read The Rise of the Coloured Empires by this man Goddard?”

“Why, no,” I answered, rather surprised by his tone.

“Well, it’s a fine book, and everybody ought to read it. The idea is if we don’t look out the white race will be—will be utterly submerged. It’s all scientific stuff; it’s been proved.”

“Tom’s getting very profound,” said Daisy, with an expression of unthoughtful sadness. “He reads deep books with long words in them. What was that word we—”

“Well, these books are all scientific,” insisted Tom, glancing at her impatiently. “This fellow has worked out the whole thing. It’s up to us, who are the dominant race, to watch out or these other races will have control of things.”

“We’ve got to beat them down,” whispered Daisy, winking ferociously toward the fervent sun.

“You ought to live in California—” began Miss Baker, but Tom interrupted her by shifting heavily in his chair.

“This idea is that we’re Nordics. I am, and you are, and you are, and—” After an infinitesimal hesitation he included Daisy with a slight nod, and she winked at me again. “—And we’ve produced all the things that go to make civilization—oh, science and art, and all that. Do you see?”

There was something pathetic in his concentration, as if his complacency, more acute than of old, was not enough to him any more. When, almost immediately, the telephone rang inside and the butler left the porch Daisy seized upon the momentary interruption and leaned towards me.

“I’ll tell you a family secret,” she whispered enthusiastically. “It’s about the butler’s nose. Do you want to hear about the butler’s nose?”

“That’s why I came over tonight.”

“Well, he wasn’t always a butler; he used to be the silver polisher for some people in New York that had a silver service for two hundred people. He had to polish it from morning till night, until finally it began to affect his nose—”

“Things went from bad to worse,” suggested Miss Baker.

“Yes. Things went from bad to worse, until finally he had to give up his position.”

For a moment the last sunshine fell with romantic affection upon her glowing face; her voice compelled me forward breathlessly as I listened—then the glow faded, each light deserting her with lingering regret, like children leaving a pleasant street at dusk.

The butler came back and murmured something close to Tom’s ear, whereupon Tom frowned, pushed back his chair, and without a word went inside. As if his absence quickened something within her, Daisy leaned forward again, her voice glowing and singing.

“I love to see you at my table, Nick. You remind me of a—of a rose, an absolute rose. Doesn’t he?” She turned to Miss Baker for confirmation: “An absolute rose?”

This was untrue. I am not even faintly like a rose. She was only extemporizing, but a stirring warmth flowed from her, as if her heart was trying to come out to you concealed in one of those breathless, thrilling words. Then suddenly she threw her napkin on the table and excused herself and went into the house.

Miss Baker and I exchanged a short glance consciously devoid of meaning. I was about to speak when she sat up alertly and said “Sh!” in a warning voice. A subdued impassioned murmur was audible in the room beyond, and Miss Baker leaned forward unashamed, trying to hear. The murmur trembled on the verge of coherence, sank down, mounted excitedly, and then ceased altogether.

“This Mr. Gatsby you spoke of is my neighbour—” I began.

“Don’t talk. I want to hear what happens.”

“Is something happening?” I inquired innocently.

“You mean to say you don’t know?” said Miss Baker, honestly surprised. “I thought everybody knew.”

“I don’t.”

“Why—” she said hesitantly. “Tom’s got some woman in New York.”

“Got some woman?” I repeated blankly.

Miss Baker nodded.

“She might have the decency not to telephone him at dinner time. Don’t you think?”

Almost before I had grasped her meaning there was the flutter of a dress and the crunch of leather boots, and Tom and Daisy were back at the table.

“It couldn’t be helped!” cried Daisy with tense gaiety.

She sat down, glanced searchingly at Miss Baker and then at me, and continued: “I looked outdoors for a minute, and it’s very romantic outdoors. There’s a bird on the lawn that I think must be a nightingale come over on the Cunard or White Star Line. He’s singing away—” Her voice sang: “It’s romantic, isn’t it, Tom?”

“Very romantic,” he said, and then miserably to me: “If it’s light enough after dinner, I want to take you down to the stables.”

The telephone rang inside, startlingly, and as Daisy shook her head decisively at Tom the subject of the stables, in fact all subjects, vanished into air. Among the broken fragments of the last five minutes at table I remember the candles being lit again, pointlessly, and I was conscious of wanting to look squarely at everyone, and yet to avoid all eyes. I couldn’t guess what Daisy and Tom were thinking, but I doubt if even Miss Baker, who seemed to have mastered a certain hardy scepticism, was able utterly to put this fifth guest’s shrill metallic urgency out of mind. To a certain temperament the situation might have seemed intriguing—my own instinct was to telephone immediately for the police.

The horses, needless to say, were not mentioned again. Tom and Miss Baker, with several feet of twilight between them, strolled back into the library, as if to a vigil beside a perfectly tangible body, while, trying to look pleasantly interested and a little deaf, I followed Daisy around a chain of connecting verandas to the porch in front. In its deep gloom we sat down side by side on a wicker settee.

Daisy took her face in her hands as if feeling its lovely shape, and her eyes moved gradually out into the velvet dusk. I saw that turbulent emotions possessed her, so I asked what I thought would be some sedative questions about her little girl.

“We don’t know each other very well, Nick,” she said suddenly. “Even if we are cousins. You didn’t come to my wedding.”

“I wasn’t back from the war.”

“That’s true.” She hesitated. “Well, I’ve had a very bad time, Nick, and I’m pretty cynical about everything.”

Evidently she had reason to be. I waited but she didn’t say any more, and after a moment I returned rather feebly to the subject of her daughter.

“I suppose she talks, and—eats, and everything.”

“Oh, yes.” She looked at me absently. “Listen, Nick; let me tell you what I said when she was born. Would you like to hear?”

“Very much.”

“It’ll show you how I’ve gotten to feel about—things. Well, she was less than an hour old and Tom was God knows where. I woke up out of the ether with an utterly abandoned feeling, and asked the nurse right away if it was a boy or a girl. She told me it was a girl, and so I turned my head away and wept. ‘All right,’ I said, ‘I’m glad it’s a girl. And I hope she’ll be a fool—that’s the best thing a girl can be in this world, a beautiful little fool.’

“You see I think everything’s terrible anyhow,” she went on in a convinced way. “Everybody thinks so—the most advanced people. And I know. I’ve been everywhere and seen everything and done everything.” Her eyes flashed around her in a defiant way, rather like Tom’s, and she laughed with thrilling scorn. “Sophisticated—God, I’m sophisticated!”

The instant her voice broke off, ceasing to compel my attention, my belief, I felt the basic insincerity of what she had said. It made me uneasy, as though the whole evening had been a trick of some sort to exact a contributory emotion from me. I waited, and sure enough, in a moment she looked at me with an absolute smirk on her lovely face, as if she had asserted her membership in a rather distinguished secret society to which she and Tom belonged.

————————————————————————————————————

Inside, the crimson room bloomed with light. Tom and Miss Baker sat at either end of the long couch and she read aloud to him from the Saturday Evening Post—the words, murmurous and uninflected, running together in a soothing tune. The lamplight, bright on his boots and dull on the autumn-leaf yellow of her hair, glinted along the paper as she turned a page with a flutter of slender muscles in her arms.

When we came in she held us silent for a moment with a lifted hand.

“To be continued,” she said, tossing the magazine on the table, “in our very next issue.”

Her body asserted itself with a restless movement of her knee, and she stood up.

“Ten o’clock,” she remarked, apparently finding the time on the ceiling. “Time for this good girl to go to bed.”

“Jordan’s going to play in the tournament tomorrow,” explained Daisy, “over at Westchester.”

“Oh—you’re Jordan Baker.”

I knew now why her face was familiar—its pleasing contemptuous expression had looked out at me from many rotogravure pictures of the sporting life at Asheville and Hot Springs and Palm Beach. I had heard some story of her too, a critical, unpleasant story, but what it was I had forgotten long ago.

“Good night,” she said softly. “Wake me at eight, won’t you.”

“If you’ll get up.”

“I will. Good night, Mr. Carraway. See you anon.”

“Of course you will,” confirmed Daisy. “In fact I think I’ll arrange a marriage. Come over often, Nick, and I’ll sort of—oh—fling you together. You know—lock you up accidentally in linen closets and push you out to sea in a boat, and all that sort of thing—”

“Good night,” called Miss Baker from the stairs. “I haven’t heard a word.”

“She’s a nice girl,” said Tom after a moment. “They oughtn’t to let her run around the country this way.”

“Who oughtn’t to?” inquired Daisy coldly.

“Her family.”

“Her family is one aunt about a thousand years old. Besides, Nick’s going to look after her, aren’t you, Nick? She’s going to spend lots of weekends out here this summer. I think the home influence will be very good for her.”

Daisy and Tom looked at each other for a moment in silence.

“Is she from New York?” I asked quickly.

“From Louisville. Our white girlhood was passed together there. Our beautiful white—”

“Did you give Nick a little heart to heart talk on the veranda?” demanded Tom suddenly.

“Did I?” She looked at me. “I can’t seem to remember, but I think we talked about the Nordic race. Yes, I’m sure we did. It sort of crept up on us and first thing you know—”

“Don’t believe everything you hear, Nick,” he advised me.

I said lightly that I had heard nothing at all, and a few minutes later I got up to go home. They came to the door with me and stood side by side in a cheerful square of light. As I started my motor Daisy peremptorily called: “Wait!

“I forgot to ask you something, and it’s important. We heard you were engaged to a girl out West.”

“That’s right,” corroborated Tom kindly. “We heard that you were engaged.”

“It’s a libel. I’m too poor.”

“But we heard it,” insisted Daisy, surprising me by opening up again in a flower-like way. “We heard it from three people, so it must be true.”

Of course I knew what they were referring to, but I wasn’t even vaguely engaged. The fact that gossip had published the banns was one of the reasons I had come East. You can’t stop going with an old friend on account of rumours, and on the other hand I had no intention of being rumoured into marriage.

Their interest rather touched me and made them less remotely rich—nevertheless, I was confused and a little disgusted as I drove away. It seemed to me that the thing for Daisy to do was to rush out of the house, child in arms—but apparently there were no such intentions in her head. As for Tom, the fact that he “had some woman in New York” was really less surprising than that he had been depressed by a book. Something was making him nibble at the edge of stale ideas as if his sturdy physical egotism no longer nourished his peremptory heart.

Already it was deep summer on roadhouse roofs and in front of wayside garages, where new red petrol-pumps sat out in pools of light, and when I reached my estate at West Egg I ran the car under its shed and sat for a while on an abandoned grass roller in the yard. The wind had blown off, leaving a loud, bright night, with wings beating in the trees and a persistent organ sound as the full bellows of the earth blew the frogs full of life. The silhouette of a moving cat wavered across the moonlight, and, turning my head to watch it, I saw that I was not alone—fifty feet away a figure had emerged from the shadow of my neighbour’s mansion and was standing with his hands in his pockets regarding the silver pepper of the stars. Something in his leisurely movements and the secure position of his feet upon the lawn suggested that it was Mr. Gatsby himself, come out to determine what share was his of our local heavens.

I decided to call to him. Miss Baker had mentioned him at dinner, and that would do for an introduction. But I didn’t call to him, for he gave a sudden intimation that he was content to be alone—he stretched out his arms toward the dark water in a curious way, and, far as I was from him, I could have sworn he was trembling. Involuntarily I glanced seaward—and distinguished nothing except a single green light, minute and far away, that might have been the end of a dock. When I looked once more for Gatsby he had vanished, and I was alone again in the unquiet darkness.$kitap$, 2356) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 1, $kitap$Chapter II$kitap$, $kitap$About halfway between West Egg and New York the motor road hastily joins the railroad and runs beside it for a quarter of a mile, so as to shrink away from a certain desolate area of land. This is a valley of ashes—a fantastic farm where ashes grow like wheat into ridges and hills and grotesque gardens; where ashes take the forms of houses and chimneys and rising smoke and, finally, with a transcendent effort, of ash-grey men, who move dimly and already crumbling through the powdery air. Occasionally a line of grey cars crawls along an invisible track, gives out a ghastly creak, and comes to rest, and immediately the ash-grey men swarm up with leaden spades and stir up an impenetrable cloud, which screens their obscure operations from your sight.

But above the grey land and the spasms of bleak dust which drift endlessly over it, you perceive, after a moment, the eyes of Doctor T. J. Eckleburg. The eyes of Doctor T. J. Eckleburg are blue and gigantic—their retinas are one yard high. They look out of no face, but, instead, from a pair of enormous yellow spectacles which pass over a nonexistent nose. Evidently some wild wag of an oculist set them there to fatten his practice in the borough of Queens, and then sank down himself into eternal blindness, or forgot them and moved away. But his eyes, dimmed a little by many paintless days, under sun and rain, brood on over the solemn dumping ground.

The valley of ashes is bounded on one side by a small foul river, and, when the drawbridge is up to let barges through, the passengers on waiting trains can stare at the dismal scene for as long as half an hour. There is always a halt there of at least a minute, and it was because of this that I first met Tom Buchanan’s mistress.

The fact that he had one was insisted upon wherever he was known. His acquaintances resented the fact that he turned up in popular cafés with her and, leaving her at a table, sauntered about, chatting with whomsoever he knew. Though I was curious to see her, I had no desire to meet her—but I did. I went up to New York with Tom on the train one afternoon, and when we stopped by the ash-heaps he jumped to his feet and, taking hold of my elbow, literally forced me from the car.

“We’re getting off,” he insisted. “I want you to meet my girl.”

I think he’d tanked up a good deal at luncheon, and his determination to have my company bordered on violence. The supercilious assumption was that on Sunday afternoon I had nothing better to do.

I followed him over a low whitewashed railroad fence, and we walked back a hundred yards along the road under Doctor Eckleburg’s persistent stare. The only building in sight was a small block of yellow brick sitting on the edge of the waste land, a sort of compact Main Street ministering to it, and contiguous to absolutely nothing. One of the three shops it contained was for rent and another was an all-night restaurant, approached by a trail of ashes; the third was a garage—Repairs. George B. Wilson. Cars bought and sold.—and I followed Tom inside.

The interior was unprosperous and bare; the only car visible was the dust-covered wreck of a Ford which crouched in a dim corner. It had occurred to me that this shadow of a garage must be a blind, and that sumptuous and romantic apartments were concealed overhead, when the proprietor himself appeared in the door of an office, wiping his hands on a piece of waste. He was a blond, spiritless man, anaemic, and faintly handsome. When he saw us a damp gleam of hope sprang into his light blue eyes.

“Hello, Wilson, old man,” said Tom, slapping him jovially on the shoulder. “How’s business?”

“I can’t complain,” answered Wilson unconvincingly. “When are you going to sell me that car?”

“Next week; I’ve got my man working on it now.”

“Works pretty slow, don’t he?”

“No, he doesn’t,” said Tom coldly. “And if you feel that way about it, maybe I’d better sell it somewhere else after all.”

“I don’t mean that,” explained Wilson quickly. “I just meant—”

His voice faded off and Tom glanced impatiently around the garage. Then I heard footsteps on a stairs, and in a moment the thickish figure of a woman blocked out the light from the office door. She was in the middle thirties, and faintly stout, but she carried her flesh sensuously as some women can. Her face, above a spotted dress of dark blue crêpe-de-chine, contained no facet or gleam of beauty, but there was an immediately perceptible vitality about her as if the nerves of her body were continually smouldering. She smiled slowly and, walking through her husband as if he were a ghost, shook hands with Tom, looking him flush in the eye. Then she wet her lips, and without turning around spoke to her husband in a soft, coarse voice:

“Get some chairs, why don’t you, so somebody can sit down.”

“Oh, sure,” agreed Wilson hurriedly, and went toward the little office, mingling immediately with the cement colour of the walls. A white ashen dust veiled his dark suit and his pale hair as it veiled everything in the vicinity—except his wife, who moved close to Tom.

“I want to see you,” said Tom intently. “Get on the next train.”

“All right.”

“I’ll meet you by the newsstand on the lower level.”

She nodded and moved away from him just as George Wilson emerged with two chairs from his office door.

We waited for her down the road and out of sight. It was a few days before the Fourth of July, and a grey, scrawny Italian child was setting torpedoes in a row along the railroad track.

“Terrible place, isn’t it,” said Tom, exchanging a frown with Doctor Eckleburg.

“Awful.”

“It does her good to get away.”

“Doesn’t her husband object?”

“Wilson? He thinks she goes to see her sister in New York. He’s so dumb he doesn’t know he’s alive.”

So Tom Buchanan and his girl and I went up together to New York—or not quite together, for Mrs. Wilson sat discreetly in another car. Tom deferred that much to the sensibilities of those East Eggers who might be on the train.

She had changed her dress to a brown figured muslin, which stretched tight over her rather wide hips as Tom helped her to the platform in New York. At the newsstand she bought a copy of Town Tattle and a moving-picture magazine, and in the station drugstore some cold cream and a small flask of perfume. Upstairs, in the solemn echoing drive she let four taxicabs drive away before she selected a new one, lavender-coloured with grey upholstery, and in this we slid out from the mass of the station into the glowing sunshine. But immediately she turned sharply from the window and, leaning forward, tapped on the front glass.

“I want to get one of those dogs,” she said earnestly. “I want to get one for the apartment. They’re nice to have—a dog.”

We backed up to a grey old man who bore an absurd resemblance to John D. Rockefeller. In a basket swung from his neck cowered a dozen very recent puppies of an indeterminate breed.

“What kind are they?” asked Mrs. Wilson eagerly, as he came to the taxi-window.

“All kinds. What kind do you want, lady?”

“I’d like to get one of those police dogs; I don’t suppose you got that kind?”

The man peered doubtfully into the basket, plunged in his hand and drew one up, wriggling, by the back of the neck.

“That’s no police dog,” said Tom.

“No, it’s not exactly a police dog,” said the man with disappointment in his voice. “It’s more of an Airedale.” He passed his hand over the brown washrag of a back. “Look at that coat. Some coat. That’s a dog that’ll never bother you with catching cold.”

“I think it’s cute,” said Mrs. Wilson enthusiastically. “How much is it?”

“That dog?” He looked at it admiringly. “That dog will cost you ten dollars.”

The Airedale—undoubtedly there was an Airedale concerned in it somewhere, though its feet were startlingly white—changed hands and settled down into Mrs. Wilson’s lap, where she fondled the weatherproof coat with rapture.

“Is it a boy or a girl?” she asked delicately.

“That dog? That dog’s a boy.”

“It’s a bitch,” said Tom decisively. “Here’s your money. Go and buy ten more dogs with it.”

We drove over to Fifth Avenue, warm and soft, almost pastoral, on the summer Sunday afternoon. I wouldn’t have been surprised to see a great flock of white sheep turn the corner.

“Hold on,” I said, “I have to leave you here.”

“No you don’t,” interposed Tom quickly. “Myrtle’ll be hurt if you don’t come up to the apartment. Won’t you, Myrtle?”

“Come on,” she urged. “I’ll telephone my sister Catherine. She’s said to be very beautiful by people who ought to know.”

“Well, I’d like to, but—”

We went on, cutting back again over the Park toward the West Hundreds. At 158th Street the cab stopped at one slice in a long white cake of apartment-houses. Throwing a regal homecoming glance around the neighbourhood, Mrs. Wilson gathered up her dog and her other purchases, and went haughtily in.

“I’m going to have the McKees come up,” she announced as we rose in the elevator. “And, of course, I got to call up my sister, too.”

The apartment was on the top floor—a small living-room, a small dining-room, a small bedroom, and a bath. The living-room was crowded to the doors with a set of tapestried furniture entirely too large for it, so that to move about was to stumble continually over scenes of ladies swinging in the gardens of Versailles. The only picture was an over-enlarged photograph, apparently a hen sitting on a blurred rock. Looked at from a distance, however, the hen resolved itself into a bonnet, and the countenance of a stout old lady beamed down into the room. Several old copies of Town Tattle lay on the table together with a copy of Simon Called Peter, and some of the small scandal magazines of Broadway. Mrs. Wilson was first concerned with the dog. A reluctant elevator boy went for a box full of straw and some milk, to which he added on his own initiative a tin of large, hard dog biscuits—one of which decomposed apathetically in the saucer of milk all afternoon. Meanwhile Tom brought out a bottle of whisky from a locked bureau door.

I have been drunk just twice in my life, and the second time was that afternoon; so everything that happened has a dim, hazy cast over it, although until after eight o’clock the apartment was full of cheerful sun. Sitting on Tom’s lap Mrs. Wilson called up several people on the telephone; then there were no cigarettes, and I went out to buy some at the drugstore on the corner. When I came back they had both disappeared, so I sat down discreetly in the living-room and read a chapter of Simon Called Peter—either it was terrible stuff or the whisky distorted things, because it didn’t make any sense to me.

Just as Tom and Myrtle (after the first drink Mrs. Wilson and I called each other by our first names) reappeared, company commenced to arrive at the apartment door.

The sister, Catherine, was a slender, worldly girl of about thirty, with a solid, sticky bob of red hair, and a complexion powdered milky white. Her eyebrows had been plucked and then drawn on again at a more rakish angle, but the efforts of nature toward the restoration of the old alignment gave a blurred air to her face. When she moved about there was an incessant clicking as innumerable pottery bracelets jingled up and down upon her arms. She came in with such a proprietary haste, and looked around so possessively at the furniture that I wondered if she lived here. But when I asked her she laughed immoderately, repeated my question aloud, and told me she lived with a girl friend at a hotel.

Mr. McKee was a pale, feminine man from the flat below. He had just shaved, for there was a white spot of lather on his cheekbone, and he was most respectful in his greeting to everyone in the room. He informed me that he was in the “artistic game,” and I gathered later that he was a photographer and had made the dim enlargement of Mrs. Wilson’s mother which hovered like an ectoplasm on the wall. His wife was shrill, languid, handsome, and horrible. She told me with pride that her husband had photographed her a hundred and twenty-seven times since they had been married.

Mrs. Wilson had changed her costume some time before, and was now attired in an elaborate afternoon dress of cream-coloured chiffon, which gave out a continual rustle as she swept about the room. With the influence of the dress her personality had also undergone a change. The intense vitality that had been so remarkable in the garage was converted into impressive hauteur. Her laughter, her gestures, her assertions became more violently affected moment by moment, and as she expanded the room grew smaller around her, until she seemed to be revolving on a noisy, creaking pivot through the smoky air.

“My dear,” she told her sister in a high, mincing shout, “most of these fellas will cheat you every time. All they think of is money. I had a woman up here last week to look at my feet, and when she gave me the bill you’d of thought she had my appendicitis out.”

“What was the name of the woman?” asked Mrs. McKee.

“Mrs. Eberhardt. She goes around looking at people’s feet in their own homes.”

“I like your dress,” remarked Mrs. McKee, “I think it’s adorable.”

Mrs. Wilson rejected the compliment by raising her eyebrow in disdain.

“It’s just a crazy old thing,” she said. “I just slip it on sometimes when I don’t care what I look like.”

“But it looks wonderful on you, if you know what I mean,” pursued Mrs. McKee. “If Chester could only get you in that pose I think he could make something of it.”

We all looked in silence at Mrs. Wilson, who removed a strand of hair from over her eyes and looked back at us with a brilliant smile. Mr. McKee regarded her intently with his head on one side, and then moved his hand back and forth slowly in front of his face.

“I should change the light,” he said after a moment. “I’d like to bring out the modelling of the features. And I’d try to get hold of all the back hair.”

“I wouldn’t think of changing the light,” cried Mrs. McKee. “I think it’s—”

Her husband said “Sh!” and we all looked at the subject again, whereupon Tom Buchanan yawned audibly and got to his feet.

“You McKees have something to drink,” he said. “Get some more ice and mineral water, Myrtle, before everybody goes to sleep.”

“I told that boy about the ice.” Myrtle raised her eyebrows in despair at the shiftlessness of the lower orders. “These people! You have to keep after them all the time.”

She looked at me and laughed pointlessly. Then she flounced over to the dog, kissed it with ecstasy, and swept into the kitchen, implying that a dozen chefs awaited her orders there.

“I’ve done some nice things out on Long Island,” asserted Mr. McKee.

Tom looked at him blankly.

“Two of them we have framed downstairs.”

“Two what?” demanded Tom.

“Two studies. One of them I call Montauk Point—The Gulls, and the other I call Montauk Point—The Sea.”

The sister Catherine sat down beside me on the couch.

“Do you live down on Long Island, too?” she inquired.

“I live at West Egg.”

“Really? I was down there at a party about a month ago. At a man named Gatsby’s. Do you know him?”

“I live next door to him.”

“Well, they say he’s a nephew or a cousin of Kaiser Wilhelm’s. That’s where all his money comes from.”

“Really?”

She nodded.

“I’m scared of him. I’d hate to have him get anything on me.”

This absorbing information about my neighbour was interrupted by Mrs. McKee’s pointing suddenly at Catherine:

“Chester, I think you could do something with her,” she broke out, but Mr. McKee only nodded in a bored way, and turned his attention to Tom.

“I’d like to do more work on Long Island, if I could get the entry. All I ask is that they should give me a start.”

“Ask Myrtle,” said Tom, breaking into a short shout of laughter as Mrs. Wilson entered with a tray. “She’ll give you a letter of introduction, won’t you, Myrtle?”

“Do what?” she asked, startled.

“You’ll give McKee a letter of introduction to your husband, so he can do some studies of him.” His lips moved silently for a moment as he invented, “ ‘George B. Wilson at the Gasoline Pump,’ or something like that.”

Catherine leaned close to me and whispered in my ear:

“Neither of them can stand the person they’re married to.”

“Can’t they?”

“Can’t stand them.” She looked at Myrtle and then at Tom. “What I say is, why go on living with them if they can’t stand them? If I was them I’d get a divorce and get married to each other right away.”

“Doesn’t she like Wilson either?”

The answer to this was unexpected. It came from Myrtle, who had overheard the question, and it was violent and obscene.

“You see,” cried Catherine triumphantly. She lowered her voice again. “It’s really his wife that’s keeping them apart. She’s a Catholic, and they don’t believe in divorce.”

Daisy was not a Catholic, and I was a little shocked at the elaborateness of the lie.

“When they do get married,” continued Catherine, “they’re going West to live for a while until it blows over.”

“It’d be more discreet to go to Europe.”

“Oh, do you like Europe?” she exclaimed surprisingly. “I just got back from Monte Carlo.”

“Really.”

“Just last year. I went over there with another girl.”

“Stay long?”

“No, we just went to Monte Carlo and back. We went by way of Marseilles. We had over twelve hundred dollars when we started, but we got gyped out of it all in two days in the private rooms. We had an awful time getting back, I can tell you. God, how I hated that town!”

The late afternoon sky bloomed in the window for a moment like the blue honey of the Mediterranean—then the shrill voice of Mrs. McKee called me back into the room.

“I almost made a mistake, too,” she declared vigorously. “I almost married a little kike who’d been after me for years. I knew he was below me. Everybody kept saying to me: ‘Lucille, that man’s way below you!’ But if I hadn’t met Chester, he’d of got me sure.”

“Yes, but listen,” said Myrtle Wilson, nodding her head up and down, “at least you didn’t marry him.”

“I know I didn’t.”

“Well, I married him,” said Myrtle, ambiguously. “And that’s the difference between your case and mine.”

“Why did you, Myrtle?” demanded Catherine. “Nobody forced you to.”

Myrtle considered.

“I married him because I thought he was a gentleman,” she said finally. “I thought he knew something about breeding, but he wasn’t fit to lick my shoe.”

“You were crazy about him for a while,” said Catherine.

“Crazy about him!” cried Myrtle incredulously. “Who said I was crazy about him? I never was any more crazy about him than I was about that man there.”

She pointed suddenly at me, and everyone looked at me accusingly. I tried to show by my expression that I expected no affection.

“The only crazy I was was when I married him. I knew right away I made a mistake. He borrowed somebody’s best suit to get married in, and never even told me about it, and the man came after it one day when he was out: ‘Oh, is that your suit?’ I said. ‘This is the first I ever heard about it.’ But I gave it to him and then I lay down and cried to beat the band all afternoon.”

“She really ought to get away from him,” resumed Catherine to me. “They’ve been living over that garage for eleven years. And Tom’s the first sweetie she ever had.”

The bottle of whisky—a second one—was now in constant demand by all present, excepting Catherine, who “felt just as good on nothing at all.” Tom rang for the janitor and sent him for some celebrated sandwiches, which were a complete supper in themselves. I wanted to get out and walk eastward toward the park through the soft twilight, but each time I tried to go I became entangled in some wild, strident argument which pulled me back, as if with ropes, into my chair. Yet high over the city our line of yellow windows must have contributed their share of human secrecy to the casual watcher in the darkening streets, and I saw him too, looking up and wondering. I was within and without, simultaneously enchanted and repelled by the inexhaustible variety of life.

Myrtle pulled her chair close to mine, and suddenly her warm breath poured over me the story of her first meeting with Tom.

“It was on the two little seats facing each other that are always the last ones left on the train. I was going up to New York to see my sister and spend the night. He had on a dress suit and patent leather shoes, and I couldn’t keep my eyes off him, but every time he looked at me I had to pretend to be looking at the advertisement over his head. When we came into the station he was next to me, and his white shirtfront pressed against my arm, and so I told him I’d have to call a policeman, but he knew I lied. I was so excited that when I got into a taxi with him I didn’t hardly know I wasn’t getting into a subway train. All I kept thinking about, over and over, was ‘You can’t live forever; you can’t live forever.’ ”

She turned to Mrs. McKee and the room rang full of her artificial laughter.

“My dear,” she cried, “I’m going to give you this dress as soon as I’m through with it. I’ve got to get another one tomorrow. I’m going to make a list of all the things I’ve got to get. A massage and a wave, and a collar for the dog, and one of those cute little ashtrays where you touch a spring, and a wreath with a black silk bow for mother’s grave that’ll last all summer. I got to write down a list so I won’t forget all the things I got to do.”

It was nine o’clock—almost immediately afterward I looked at my watch and found it was ten. Mr. McKee was asleep on a chair with his fists clenched in his lap, like a photograph of a man of action. Taking out my handkerchief I wiped from his cheek the spot of dried lather that had worried me all the afternoon.

The little dog was sitting on the table looking with blind eyes through the smoke, and from time to time groaning faintly. People disappeared, reappeared, made plans to go somewhere, and then lost each other, searched for each other, found each other a few feet away. Some time toward midnight Tom Buchanan and Mrs. Wilson stood face to face discussing, in impassioned voices, whether Mrs. Wilson had any right to mention Daisy’s name.

“Daisy! Daisy! Daisy!” shouted Mrs. Wilson. “I’ll say it whenever I want to! Daisy! Dai—”

Making a short deft movement, Tom Buchanan broke her nose with his open hand.

Then there were bloody towels upon the bathroom floor, and women’s voices scolding, and high over the confusion a long broken wail of pain. Mr. McKee awoke from his doze and started in a daze toward the door. When he had gone halfway he turned around and stared at the scene—his wife and Catherine scolding and consoling as they stumbled here and there among the crowded furniture with articles of aid, and the despairing figure on the couch, bleeding fluently, and trying to spread a copy of Town Tattle over the tapestry scenes of Versailles. Then Mr. McKee turned and continued on out the door. Taking my hat from the chandelier, I followed.

“Come to lunch some day,” he suggested, as we groaned down in the elevator.

“Where?”

“Anywhere.”

“Keep your hands off the lever,” snapped the elevator boy.

“I beg your pardon,” said Mr. McKee with dignity, “I didn’t know I was touching it.”

“All right,” I agreed, “I’ll be glad to.”

… I was standing beside his bed and he was sitting up between the sheets, clad in his underwear, with a great portfolio in his hands.

“Beauty and the Beast … Loneliness … Old Grocery Horse … Brook’n Bridge …”

Then I was lying half asleep in the cold lower level of the Pennsylvania Station, staring at the morning Tribune, and waiting for the four o’clock train.$kitap$, 1712) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 2, $kitap$Chapter III$kitap$, $kitap$There was music from my neighbour’s house through the summer nights. In his blue gardens men and girls came and went like moths among the whisperings and the champagne and the stars. At high tide in the afternoon I watched his guests diving from the tower of his raft, or taking the sun on the hot sand of his beach while his two motorboats slit the waters of the Sound, drawing aquaplanes over cataracts of foam. On weekends his Rolls-Royce became an omnibus, bearing parties to and from the city between nine in the morning and long past midnight, while his station wagon scampered like a brisk yellow bug to meet all trains. And on Mondays eight servants, including an extra gardener, toiled all day with mops and scrubbing-brushes and hammers and garden-shears, repairing the ravages of the night before.

Every Friday five crates of oranges and lemons arrived from a fruiterer in New York—every Monday these same oranges and lemons left his back door in a pyramid of pulpless halves. There was a machine in the kitchen which could extract the juice of two hundred oranges in half an hour if a little button was pressed two hundred times by a butler’s thumb.

At least once a fortnight a corps of caterers came down with several hundred feet of canvas and enough coloured lights to make a Christmas tree of Gatsby’s enormous garden. On buffet tables, garnished with glistening hors-d’oeuvre, spiced baked hams crowded against salads of harlequin designs and pastry pigs and turkeys bewitched to a dark gold. In the main hall a bar with a real brass rail was set up, and stocked with gins and liquors and with cordials so long forgotten that most of his female guests were too young to know one from another.

By seven o’clock the orchestra has arrived, no thin five-piece affair, but a whole pitful of oboes and trombones and saxophones and viols and cornets and piccolos, and low and high drums. The last swimmers have come in from the beach now and are dressing upstairs; the cars from New York are parked five deep in the drive, and already the halls and salons and verandas are gaudy with primary colours, and hair bobbed in strange new ways, and shawls beyond the dreams of Castile. The bar is in full swing, and floating rounds of cocktails permeate the garden outside, until the air is alive with chatter and laughter, and casual innuendo and introductions forgotten on the spot, and enthusiastic meetings between women who never knew each other’s names.

The lights grow brighter as the earth lurches away from the sun, and now the orchestra is playing yellow cocktail music, and the opera of voices pitches a key higher. Laughter is easier minute by minute, spilled with prodigality, tipped out at a cheerful word. The groups change more swiftly, swell with new arrivals, dissolve and form in the same breath; already there are wanderers, confident girls who weave here and there among the stouter and more stable, become for a sharp, joyous moment the centre of a group, and then, excited with triumph, glide on through the sea-change of faces and voices and colour under the constantly changing light.

Suddenly one of these gypsies, in trembling opal, seizes a cocktail out of the air, dumps it down for courage and, moving her hands like Frisco, dances out alone on the canvas platform. A momentary hush; the orchestra leader varies his rhythm obligingly for her, and there is a burst of chatter as the erroneous news goes around that she is Gilda Gray’s understudy from the Follies. The party has begun.

I believe that on the first night I went to Gatsby’s house I was one of the few guests who had actually been invited. People were not invited—they went there. They got into automobiles which bore them out to Long Island, and somehow they ended up at Gatsby’s door. Once there they were introduced by somebody who knew Gatsby, and after that they conducted themselves according to the rules of behaviour associated with an amusement park. Sometimes they came and went without having met Gatsby at all, came for the party with a simplicity of heart that was its own ticket of admission.

I had been actually invited. A chauffeur in a uniform of robin’s-egg blue crossed my lawn early that Saturday morning with a surprisingly formal note from his employer: the honour would be entirely Gatsby’s, it said, if I would attend his “little party” that night. He had seen me several times, and had intended to call on me long before, but a peculiar combination of circumstances had prevented it—signed Jay Gatsby, in a majestic hand.

Dressed up in white flannels I went over to his lawn a little after seven, and wandered around rather ill at ease among swirls and eddies of people I didn’t know—though here and there was a face I had noticed on the commuting train. I was immediately struck by the number of young Englishmen dotted about; all well dressed, all looking a little hungry, and all talking in low, earnest voices to solid and prosperous Americans. I was sure that they were selling something: bonds or insurance or automobiles. They were at least agonizingly aware of the easy money in the vicinity and convinced that it was theirs for a few words in the right key.

As soon as I arrived I made an attempt to find my host, but the two or three people of whom I asked his whereabouts stared at me in such an amazed way, and denied so vehemently any knowledge of his movements, that I slunk off in the direction of the cocktail table—the only place in the garden where a single man could linger without looking purposeless and alone.

I was on my way to get roaring drunk from sheer embarrassment when Jordan Baker came out of the house and stood at the head of the marble steps, leaning a little backward and looking with contemptuous interest down into the garden.

Welcome or not, I found it necessary to attach myself to someone before I should begin to address cordial remarks to the passersby.

“Hello!” I roared, advancing toward her. My voice seemed unnaturally loud across the garden.

“I thought you might be here,” she responded absently as I came up. “I remembered you lived next door to—”

She held my hand impersonally, as a promise that she’d take care of me in a minute, and gave ear to two girls in twin yellow dresses, who stopped at the foot of the steps.

“Hello!” they cried together. “Sorry you didn’t win.”

That was for the golf tournament. She had lost in the finals the week before.

“You don’t know who we are,” said one of the girls in yellow, “but we met you here about a month ago.”

“You’ve dyed your hair since then,” remarked Jordan, and I started, but the girls had moved casually on and her remark was addressed to the premature moon, produced like the supper, no doubt, out of a caterer’s basket. With Jordan’s slender golden arm resting in mine, we descended the steps and sauntered about the garden. A tray of cocktails floated at us through the twilight, and we sat down at a table with the two girls in yellow and three men, each one introduced to us as Mr. Mumble.

“Do you come to these parties often?” inquired Jordan of the girl beside her.

“The last one was the one I met you at,” answered the girl, in an alert confident voice. She turned to her companion: “Wasn’t it for you, Lucille?”

It was for Lucille, too.

“I like to come,” Lucille said. “I never care what I do, so I always have a good time. When I was here last I tore my gown on a chair, and he asked me my name and address—inside of a week I got a package from Croirier’s with a new evening gown in it.”

“Did you keep it?” asked Jordan.

“Sure I did. I was going to wear it tonight, but it was too big in the bust and had to be altered. It was gas blue with lavender beads. Two hundred and sixty-five dollars.”

“There’s something funny about a fellow that’ll do a thing like that,” said the other girl eagerly. “He doesn’t want any trouble with anybody.”

“Who doesn’t?” I inquired.

“Gatsby. Somebody told me—”

The two girls and Jordan leaned together confidentially.

“Somebody told me they thought he killed a man once.”

A thrill passed over all of us. The three Mr. Mumbles bent forward and listened eagerly.

“I don’t think it’s so much that,” argued Lucille sceptically; “It’s more that he was a German spy during the war.”

One of the men nodded in confirmation.

“I heard that from a man who knew all about him, grew up with him in Germany,” he assured us positively.

“Oh, no,” said the first girl, “it couldn’t be that, because he was in the American army during the war.” As our credulity switched back to her she leaned forward with enthusiasm. “You look at him sometimes when he thinks nobody’s looking at him. I’ll bet he killed a man.”

She narrowed her eyes and shivered. Lucille shivered. We all turned and looked around for Gatsby. It was testimony to the romantic speculation he inspired that there were whispers about him from those who had found little that it was necessary to whisper about in this world.

The first supper—there would be another one after midnight—was now being served, and Jordan invited me to join her own party, who were spread around a table on the other side of the garden. There were three married couples and Jordan’s escort, a persistent undergraduate given to violent innuendo, and obviously under the impression that sooner or later Jordan was going to yield him up her person to a greater or lesser degree. Instead of rambling, this party had preserved a dignified homogeneity, and assumed to itself the function of representing the staid nobility of the countryside—East Egg condescending to West Egg and carefully on guard against its spectroscopic gaiety.

“Let’s get out,” whispered Jordan, after a somehow wasteful and inappropriate half-hour; “this is much too polite for me.”

We got up, and she explained that we were going to find the host: I had never met him, she said, and it was making me uneasy. The undergraduate nodded in a cynical, melancholy way.

The bar, where we glanced first, was crowded, but Gatsby was not there. She couldn’t find him from the top of the steps, and he wasn’t on the veranda. On a chance we tried an important-looking door, and walked into a high Gothic library, panelled with carved English oak, and probably transported complete from some ruin overseas.

A stout, middle-aged man, with enormous owl-eyed spectacles, was sitting somewhat drunk on the edge of a great table, staring with unsteady concentration at the shelves of books. As we entered he wheeled excitedly around and examined Jordan from head to foot.

“What do you think?” he demanded impetuously.

“About what?”

He waved his hand toward the bookshelves.

“About that. As a matter of fact you needn’t bother to ascertain. I ascertained. They’re real.”

“The books?”

He nodded.

“Absolutely real—have pages and everything. I thought they’d be a nice durable cardboard. Matter of fact, they’re absolutely real. Pages and—Here! Lemme show you.”

Taking our scepticism for granted, he rushed to the bookcases and returned with Volume One of the Stoddard Lectures.

“See!” he cried triumphantly. “It’s a bona-fide piece of printed matter. It fooled me. This fella’s a regular Belasco. It’s a triumph. What thoroughness! What realism! Knew when to stop, too—didn’t cut the pages. But what do you want? What do you expect?”

He snatched the book from me and replaced it hastily on its shelf, muttering that if one brick was removed the whole library was liable to collapse.

“Who brought you?” he demanded. “Or did you just come? I was brought. Most people were brought.”

Jordan looked at him alertly, cheerfully, without answering.

“I was brought by a woman named Roosevelt,” he continued. “Mrs. Claud Roosevelt. Do you know her? I met her somewhere last night. I’ve been drunk for about a week now, and I thought it might sober me up to sit in a library.”

“Has it?”

“A little bit, I think. I can’t tell yet. I’ve only been here an hour. Did I tell you about the books? They’re real. They’re—”

“You told us.”

We shook hands with him gravely and went back outdoors.

There was dancing now on the canvas in the garden; old men pushing young girls backward in eternal graceless circles, superior couples holding each other tortuously, fashionably, and keeping in the corners—and a great number of single girls dancing individually or relieving the orchestra for a moment of the burden of the banjo or the traps. By midnight the hilarity had increased. A celebrated tenor had sung in Italian, and a notorious contralto had sung in jazz, and between the numbers people were doing “stunts” all over the garden, while happy, vacuous bursts of laughter rose toward the summer sky. A pair of stage twins, who turned out to be the girls in yellow, did a baby act in costume, and champagne was served in glasses bigger than finger-bowls. The moon had risen higher, and floating in the Sound was a triangle of silver scales, trembling a little to the stiff, tinny drip of the banjoes on the lawn.

I was still with Jordan Baker. We were sitting at a table with a man of about my age and a rowdy little girl, who gave way upon the slightest provocation to uncontrollable laughter. I was enjoying myself now. I had taken two finger-bowls of champagne, and the scene had changed before my eyes into something significant, elemental, and profound.

At a lull in the entertainment the man looked at me and smiled.

“Your face is familiar,” he said politely. “Weren’t you in the First Division during the war?”

“Why yes. I was in the Twenty-eighth Infantry.”

“I was in the Sixteenth until June nineteen-eighteen. I knew I’d seen you somewhere before.”

We talked for a moment about some wet, grey little villages in France. Evidently he lived in this vicinity, for he told me that he had just bought a hydroplane, and was going to try it out in the morning.

“Want to go with me, old sport? Just near the shore along the Sound.”

“What time?”

“Any time that suits you best.”

It was on the tip of my tongue to ask his name when Jordan looked around and smiled.

“Having a gay time now?” she inquired.

“Much better.” I turned again to my new acquaintance. “This is an unusual party for me. I haven’t even seen the host. I live over there—” I waved my hand at the invisible hedge in the distance, “and this man Gatsby sent over his chauffeur with an invitation.”

For a moment he looked at me as if he failed to understand.

“I’m Gatsby,” he said suddenly.

“What!” I exclaimed. “Oh, I beg your pardon.”

“I thought you knew, old sport. I’m afraid I’m not a very good host.”

He smiled understandingly—much more than understandingly. It was one of those rare smiles with a quality of eternal reassurance in it, that you may come across four or five times in life. It faced—or seemed to face—the whole eternal world for an instant, and then concentrated on you with an irresistible prejudice in your favour. It understood you just so far as you wanted to be understood, believed in you as you would like to believe in yourself, and assured you that it had precisely the impression of you that, at your best, you hoped to convey. Precisely at that point it vanished—and I was looking at an elegant young roughneck, a year or two over thirty, whose elaborate formality of speech just missed being absurd. Some time before he introduced himself I’d got a strong impression that he was picking his words with care.

Almost at the moment when Mr. Gatsby identified himself a butler hurried toward him with the information that Chicago was calling him on the wire. He excused himself with a small bow that included each of us in turn.

“If you want anything just ask for it, old sport,” he urged me. “Excuse me. I will rejoin you later.”

When he was gone I turned immediately to Jordan—constrained to assure her of my surprise. I had expected that Mr. Gatsby would be a florid and corpulent person in his middle years.

“Who is he?” I demanded. “Do you know?”

“He’s just a man named Gatsby.”

“Where is he from, I mean? And what does he do?”

“Now you’re started on the subject,” she answered with a wan smile. “Well, he told me once he was an Oxford man.”

A dim background started to take shape behind him, but at her next remark it faded away.

“However, I don’t believe it.”

“Why not?”

“I don’t know,” she insisted, “I just don’t think he went there.”

Something in her tone reminded me of the other girl’s “I think he killed a man,” and had the effect of stimulating my curiosity. I would have accepted without question the information that Gatsby sprang from the swamps of Louisiana or from the lower East Side of New York. That was comprehensible. But young men didn’t—at least in my provincial inexperience I believed they didn’t—drift coolly out of nowhere and buy a palace on Long Island Sound.

“Anyhow, he gives large parties,” said Jordan, changing the subject with an urban distaste for the concrete. “And I like large parties. They’re so intimate. At small parties there isn’t any privacy.”

There was the boom of a bass drum, and the voice of the orchestra leader rang out suddenly above the echolalia of the garden.

“Ladies and gentlemen,” he cried. “At the request of Mr. Gatsby we are going to play for you Mr. Vladmir Tostoff’s latest work, which attracted so much attention at Carnegie Hall last May. If you read the papers you know there was a big sensation.” He smiled with jovial condescension, and added: “Some sensation!” Whereupon everybody laughed.

“The piece is known,” he concluded lustily, “as ‘Vladmir Tostoff’s Jazz History of the World!’ ”

The nature of Mr. Tostoff’s composition eluded me, because just as it began my eyes fell on Gatsby, standing alone on the marble steps and looking from one group to another with approving eyes. His tanned skin was drawn attractively tight on his face and his short hair looked as though it were trimmed every day. I could see nothing sinister about him. I wondered if the fact that he was not drinking helped to set him off from his guests, for it seemed to me that he grew more correct as the fraternal hilarity increased. When the “Jazz History of the World” was over, girls were putting their heads on men’s shoulders in a puppyish, convivial way, girls were swooning backward playfully into men’s arms, even into groups, knowing that someone would arrest their falls—but no one swooned backward on Gatsby, and no French bob touched Gatsby’s shoulder, and no singing quartets were formed with Gatsby’s head for one link.

“I beg your pardon.”

Gatsby’s butler was suddenly standing beside us.

“Miss Baker?” he inquired. “I beg your pardon, but Mr. Gatsby would like to speak to you alone.”

“With me?” she exclaimed in surprise.

“Yes, madame.”

She got up slowly, raising her eyebrows at me in astonishment, and followed the butler toward the house. I noticed that she wore her evening-dress, all her dresses, like sports clothes—there was a jauntiness about her movements as if she had first learned to walk upon golf courses on clean, crisp mornings.

I was alone and it was almost two. For some time confused and intriguing sounds had issued from a long, many-windowed room which overhung the terrace. Eluding Jordan’s undergraduate, who was now engaged in an obstetrical conversation with two chorus girls, and who implored me to join him, I went inside.

The large room was full of people. One of the girls in yellow was playing the piano, and beside her stood a tall, red-haired young lady from a famous chorus, engaged in song. She had drunk a quantity of champagne, and during the course of her song she had decided, ineptly, that everything was very, very sad—she was not only singing, she was weeping too. Whenever there was a pause in the song she filled it with gasping, broken sobs, and then took up the lyric again in a quavering soprano. The tears coursed down her cheeks—not freely, however, for when they came into contact with her heavily beaded eyelashes they assumed an inky colour, and pursued the rest of their way in slow black rivulets. A humorous suggestion was made that she sing the notes on her face, whereupon she threw up her hands, sank into a chair, and went off into a deep vinous sleep.

“She had a fight with a man who says he’s her husband,” explained a girl at my elbow.

I looked around. Most of the remaining women were now having fights with men said to be their husbands. Even Jordan’s party, the quartet from East Egg, were rent asunder by dissension. One of the men was talking with curious intensity to a young actress, and his wife, after attempting to laugh at the situation in a dignified and indifferent way, broke down entirely and resorted to flank attacks—at intervals she appeared suddenly at his side like an angry diamond, and hissed: “You promised!” into his ear.

The reluctance to go home was not confined to wayward men. The hall was at present occupied by two deplorably sober men and their highly indignant wives. The wives were sympathizing with each other in slightly raised voices.

“Whenever he sees I’m having a good time he wants to go home.”

“Never heard anything so selfish in my life.”

“We’re always the first ones to leave.”

“So are we.”

“Well, we’re almost the last tonight,” said one of the men sheepishly. “The orchestra left half an hour ago.”

In spite of the wives’ agreement that such malevolence was beyond credibility, the dispute ended in a short struggle, and both wives were lifted, kicking, into the night.

As I waited for my hat in the hall the door of the library opened and Jordan Baker and Gatsby came out together. He was saying some last word to her, but the eagerness in his manner tightened abruptly into formality as several people approached him to say goodbye.

Jordan’s party were calling impatiently to her from the porch, but she lingered for a moment to shake hands.

“I’ve just heard the most amazing thing,” she whispered. “How long were we in there?”

“Why, about an hour.”

“It was … simply amazing,” she repeated abstractedly. “But I swore I wouldn’t tell it and here I am tantalizing you.” She yawned gracefully in my face. “Please come and see me … Phone book … Under the name of Mrs. Sigourney Howard … My aunt …” She was hurrying off as she talked—her brown hand waved a jaunty salute as she melted into her party at the door.

Rather ashamed that on my first appearance I had stayed so late, I joined the last of Gatsby’s guests, who were clustered around him. I wanted to explain that I’d hunted for him early in the evening and to apologize for not having known him in the garden.

“Don’t mention it,” he enjoined me eagerly. “Don’t give it another thought, old sport.” The familiar expression held no more familiarity than the hand which reassuringly brushed my shoulder. “And don’t forget we’re going up in the hydroplane tomorrow morning, at nine o’clock.”

Then the butler, behind his shoulder:

“Philadelphia wants you on the phone, sir.”

“All right, in a minute. Tell them I’ll be right there … Good night.”

“Good night.”

“Good night.” He smiled—and suddenly there seemed to be a pleasant significance in having been among the last to go, as if he had desired it all the time. “Good night, old sport … Good night.”

But as I walked down the steps I saw that the evening was not quite over. Fifty feet from the door a dozen headlights illuminated a bizarre and tumultuous scene. In the ditch beside the road, right side up, but violently shorn of one wheel, rested a new coupé which had left Gatsby’s drive not two minutes before. The sharp jut of a wall accounted for the detachment of the wheel, which was now getting considerable attention from half a dozen curious chauffeurs. However, as they had left their cars blocking the road, a harsh, discordant din from those in the rear had been audible for some time, and added to the already violent confusion of the scene.

A man in a long duster had dismounted from the wreck and now stood in the middle of the road, looking from the car to the tyre and from the tyre to the observers in a pleasant, puzzled way.

“See!” he explained. “It went in the ditch.”

The fact was infinitely astonishing to him, and I recognized first the unusual quality of wonder, and then the man—it was the late patron of Gatsby’s library.

“How’d it happen?”

He shrugged his shoulders.

“I know nothing whatever about mechanics,” he said decisively.

“But how did it happen? Did you run into the wall?”

“Don’t ask me,” said Owl Eyes, washing his hands of the whole matter. “I know very little about driving—next to nothing. It happened, and that’s all I know.”

“Well, if you’re a poor driver you oughtn’t to try driving at night.”

“But I wasn’t even trying,” he explained indignantly, “I wasn’t even trying.”

An awed hush fell upon the bystanders.

“Do you want to commit suicide?”

“You’re lucky it was just a wheel! A bad driver and not even trying!”

“You don’t understand,” explained the criminal. “I wasn’t driving. There’s another man in the car.”

The shock that followed this declaration found voice in a sustained “Ah-h-h!” as the door of the coupé swung slowly open. The crowd—it was now a crowd—stepped back involuntarily, and when the door had opened wide there was a ghostly pause. Then, very gradually, part by part, a pale, dangling individual stepped out of the wreck, pawing tentatively at the ground with a large uncertain dancing shoe.

Blinded by the glare of the headlights and confused by the incessant groaning of the horns, the apparition stood swaying for a moment before he perceived the man in the duster.

“Wha’s matter?” he inquired calmly. “Did we run outa gas?”

“Look!”

Half a dozen fingers pointed at the amputated wheel—he stared at it for a moment, and then looked upward as though he suspected that it had dropped from the sky.

“It came off,” someone explained.

He nodded.

“At first I din’ notice we’d stopped.”

A pause. Then, taking a long breath and straightening his shoulders, he remarked in a determined voice:

“Wonder’ff tell me where there’s a gas’line station?”

At least a dozen men, some of them a little better off than he was, explained to him that wheel and car were no longer joined by any physical bond.

“Back out,” he suggested after a moment. “Put her in reverse.”

“But the wheel’s off!”

He hesitated.

“No harm in trying,” he said.

The caterwauling horns had reached a crescendo and I turned away and cut across the lawn toward home. I glanced back once. A wafer of a moon was shining over Gatsby’s house, making the night fine as before, and surviving the laughter and the sound of his still glowing garden. A sudden emptiness seemed to flow now from the windows and the great doors, endowing with complete isolation the figure of the host, who stood on the porch, his hand up in a formal gesture of farewell.

————————————————————————————————————

Reading over what I have written so far, I see I have given the impression that the events of three nights several weeks apart were all that absorbed me. On the contrary, they were merely casual events in a crowded summer, and, until much later, they absorbed me infinitely less than my personal affairs.

Most of the time I worked. In the early morning the sun threw my shadow westward as I hurried down the white chasms of lower New York to the Probity Trust. I knew the other clerks and young bond-salesmen by their first names, and lunched with them in dark, crowded restaurants on little pig sausages and mashed potatoes and coffee. I even had a short affair with a girl who lived in Jersey City and worked in the accounting department, but her brother began throwing mean looks in my direction, so when she went on her vacation in July I let it blow quietly away.

I took dinner usually at the Yale Club—for some reason it was the gloomiest event of my day—and then I went upstairs to the library and studied investments and securities for a conscientious hour. There were generally a few rioters around, but they never came into the library, so it was a good place to work. After that, if the night was mellow, I strolled down Madison Avenue past the old Murray Hill Hotel, and over 33rd Street to the Pennsylvania Station.

I began to like New York, the racy, adventurous feel of it at night, and the satisfaction that the constant flicker of men and women and machines gives to the restless eye. I liked to walk up Fifth Avenue and pick out romantic women from the crowd and imagine that in a few minutes I was going to enter into their lives, and no one would ever know or disapprove. Sometimes, in my mind, I followed them to their apartments on the corners of hidden streets, and they turned and smiled back at me before they faded through a door into warm darkness. At the enchanted metropolitan twilight I felt a haunting loneliness sometimes, and felt it in others—poor young clerks who loitered in front of windows waiting until it was time for a solitary restaurant dinner—young clerks in the dusk, wasting the most poignant moments of night and life.

Again at eight o’clock, when the dark lanes of the Forties were lined five deep with throbbing taxicabs, bound for the theatre district, I felt a sinking in my heart. Forms leaned together in the taxis as they waited, and voices sang, and there was laughter from unheard jokes, and lighted cigarettes made unintelligible circles inside. Imagining that I, too, was hurrying towards gaiety and sharing their intimate excitement, I wished them well.

For a while I lost sight of Jordan Baker, and then in midsummer I found her again. At first I was flattered to go places with her, because she was a golf champion, and everyone knew her name. Then it was something more. I wasn’t actually in love, but I felt a sort of tender curiosity. The bored haughty face that she turned to the world concealed something—most affectations conceal something eventually, even though they don’t in the beginning—and one day I found what it was. When we were on a house-party together up in Warwick, she left a borrowed car out in the rain with the top down, and then lied about it—and suddenly I remembered the story about her that had eluded me that night at Daisy’s. At her first big golf tournament there was a row that nearly reached the newspapers—a suggestion that she had moved her ball from a bad lie in the semifinal round. The thing approached the proportions of a scandal—then died away. A caddy retracted his statement, and the only other witness admitted that he might have been mistaken. The incident and the name had remained together in my mind.

Jordan Baker instinctively avoided clever, shrewd men, and now I saw that this was because she felt safer on a plane where any divergence from a code would be thought impossible. She was incurably dishonest. She wasn’t able to endure being at a disadvantage and, given this unwillingness, I suppose she had begun dealing in subterfuges when she was very young in order to keep that cool, insolent smile turned to the world and yet satisfy the demands of her hard, jaunty body.

It made no difference to me. Dishonesty in a woman is a thing you never blame deeply—I was casually sorry, and then I forgot. It was on that same house-party that we had a curious conversation about driving a car. It started because she passed so close to some workmen that our fender flicked a button on one man’s coat.

“You’re a rotten driver,” I protested. “Either you ought to be more careful, or you oughtn’t to drive at all.”

“I am careful.”

“No, you’re not.”

“Well, other people are,” she said lightly.

“What’s that got to do with it?”

“They’ll keep out of my way,” she insisted. “It takes two to make an accident.”

“Suppose you met somebody just as careless as yourself.”

“I hope I never will,” she answered. “I hate careless people. That’s why I like you.”

Her grey, sun-strained eyes stared straight ahead, but she had deliberately shifted our relations, and for a moment I thought I loved her. But I am slow-thinking and full of interior rules that act as brakes on my desires, and I knew that first I had to get myself definitely out of that tangle back home. I’d been writing letters once a week and signing them: “Love, Nick,” and all I could think of was how, when that certain girl played tennis, a faint moustache of perspiration appeared on her upper lip. Nevertheless there was a vague understanding that had to be tactfully broken off before I was free.

Everyone suspects himself of at least one of the cardinal virtues, and this is mine: I am one of the few honest people that I have ever known.$kitap$, 2293) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 3, $kitap$Chapter IV$kitap$, $kitap$On Sunday morning while church bells rang in the villages alongshore, the world and its mistress returned to Gatsby’s house and twinkled hilariously on his lawn.

“He’s a bootlegger,” said the young ladies, moving somewhere between his cocktails and his flowers. “One time he killed a man who had found out that he was nephew to Von Hindenburg and second cousin to the devil. Reach me a rose, honey, and pour me a last drop into that there crystal glass.”

Once I wrote down on the empty spaces of a timetable the names of those who came to Gatsby’s house that summer. It is an old timetable now, disintegrating at its folds, and headed “This schedule in effect July 5th, 1922.” But I can still read the grey names, and they will give you a better impression than my generalities of those who accepted Gatsby’s hospitality and paid him the subtle tribute of knowing nothing whatever about him.

From East Egg, then, came the Chester Beckers and the Leeches, and a man named Bunsen, whom I knew at Yale, and Doctor Webster Civet, who was drowned last summer up in Maine. And the Hornbeams and the Willie Voltaires, and a whole clan named Blackbuck, who always gathered in a corner and flipped up their noses like goats at whosoever came near. And the Ismays and the Chrysties (or rather Hubert Auerbach and Mr. Chrystie’s wife), and Edgar Beaver, whose hair, they say, turned cotton-white one winter afternoon for no good reason at all.

Clarence Endive was from East Egg, as I remember. He came only once, in white knickerbockers, and had a fight with a bum named Etty in the garden. From farther out on the Island came the Cheadles and the O. R. P. Schraeders, and the Stonewall Jackson Abrams of Georgia, and the Fishguards and the Ripley Snells. Snell was there three days before he went to the penitentiary, so drunk out on the gravel drive that Mrs. Ulysses Swett’s automobile ran over his right hand. The Dancies came, too, and S. B. Whitebait, who was well over sixty, and Maurice A. Flink, and the Hammerheads, and Beluga the tobacco importer, and Beluga’s girls.

From West Egg came the Poles and the Mulreadys and Cecil Roebuck and Cecil Schoen and Gulick the State senator and Newton Orchid, who controlled Films Par Excellence, and Eckhaust and Clyde Cohen and Don S. Schwartz (the son) and Arthur McCarty, all connected with the movies in one way or another. And the Catlips and the Bembergs and G. Earl Muldoon, brother to that Muldoon who afterward strangled his wife. Da Fontano the promoter came there, and Ed Legros and James B. (“Rot-Gut”) Ferret and the De Jongs and Ernest Lilly—they came to gamble, and when Ferret wandered into the garden it meant he was cleaned out and Associated Traction would have to fluctuate profitably next day.

A man named Klipspringer was there so often that he became known as “the boarder”—I doubt if he had any other home. Of theatrical people there were Gus Waize and Horace O’Donavan and Lester Myer and George Duckweed and Francis Bull. Also from New York were the Chromes and the Backhyssons and the Dennickers and Russel Betty and the Corrigans and the Kellehers and the Dewars and the Scullys and S. W. Belcher and the Smirkes and the young Quinns, divorced now, and Henry L. Palmetto, who killed himself by jumping in front of a subway train in Times Square.

Benny McClenahan arrived always with four girls. They were never quite the same ones in physical person, but they were so identical one with another that it inevitably seemed they had been there before. I have forgotten their names—Jaqueline, I think, or else Consuela, or Gloria or Judy or June, and their last names were either the melodious names of flowers and months or the sterner ones of the great American capitalists whose cousins, if pressed, they would confess themselves to be.

In addition to all these I can remember that Faustina O’Brien came there at least once and the Baedeker girls and young Brewer, who had his nose shot off in the war, and Mr. Albrucksburger and Miss Haag, his fiancée, and Ardita Fitz-Peters and Mr. P. Jewett, once head of the American Legion, and Miss Claudia Hip, with a man reputed to be her chauffeur, and a prince of something, whom we called Duke, and whose name, if I ever knew it, I have forgotten.

All these people came to Gatsby’s house in the summer.

————————————————————————————————————

At nine o’clock, one morning late in July, Gatsby’s gorgeous car lurched up the rocky drive to my door and gave out a burst of melody from its three-noted horn.

It was the first time he had called on me, though I had gone to two of his parties, mounted in his hydroplane, and, at his urgent invitation, made frequent use of his beach.

“Good morning, old sport. You’re having lunch with me today and I thought we’d ride up together.”

He was balancing himself on the dashboard of his car with that resourcefulness of movement that is so peculiarly American—that comes, I suppose, with the absence of lifting work in youth and, even more, with the formless grace of our nervous, sporadic games. This quality was continually breaking through his punctilious manner in the shape of restlessness. He was never quite still; there was always a tapping foot somewhere or the impatient opening and closing of a hand.

He saw me looking with admiration at his car.

“It’s pretty, isn’t it, old sport?” He jumped off to give me a better view. “Haven’t you ever seen it before?”

I’d seen it. Everybody had seen it. It was a rich cream colour, bright with nickel, swollen here and there in its monstrous length with triumphant hatboxes and supper-boxes and toolboxes, and terraced with a labyrinth of windshields that mirrored a dozen suns. Sitting down behind many layers of glass in a sort of green leather conservatory, we started to town.

I had talked with him perhaps half a dozen times in the past month and found, to my disappointment, that he had little to say. So my first impression, that he was a person of some undefined consequence, had gradually faded and he had become simply the proprietor of an elaborate roadhouse next door.

And then came that disconcerting ride. We hadn’t reached West Egg village before Gatsby began leaving his elegant sentences unfinished and slapping himself indecisively on the knee of his caramel-coloured suit.

“Look here, old sport,” he broke out surprisingly, “what’s your opinion of me, anyhow?”

A little overwhelmed, I began the generalized evasions which that question deserves.

“Well, I’m going to tell you something about my life,” he interrupted. “I don’t want you to get a wrong idea of me from all these stories you hear.”

So he was aware of the bizarre accusations that flavoured conversation in his halls.

“I’ll tell you God’s truth.” His right hand suddenly ordered divine retribution to stand by. “I am the son of some wealthy people in the Middle West—all dead now. I was brought up in America but educated at Oxford, because all my ancestors have been educated there for many years. It is a family tradition.”

He looked at me sideways—and I knew why Jordan Baker had believed he was lying. He hurried the phrase “educated at Oxford,” or swallowed it, or choked on it, as though it had bothered him before. And with this doubt, his whole statement fell to pieces, and I wondered if there wasn’t something a little sinister about him, after all.

“What part of the Middle West?” I inquired casually.

“San Francisco.”

“I see.”

“My family all died and I came into a good deal of money.”

His voice was solemn, as if the memory of that sudden extinction of a clan still haunted him. For a moment I suspected that he was pulling my leg, but a glance at him convinced me otherwise.

“After that I lived like a young rajah in all the capitals of Europe—Paris, Venice, Rome—collecting jewels, chiefly rubies, hunting big game, painting a little, things for myself only, and trying to forget something very sad that had happened to me long ago.”

With an effort I managed to restrain my incredulous laughter. The very phrases were worn so threadbare that they evoked no image except that of a turbaned “character” leaking sawdust at every pore as he pursued a tiger through the Bois de Boulogne.

“Then came the war, old sport. It was a great relief, and I tried very hard to die, but I seemed to bear an enchanted life. I accepted a commission as first lieutenant when it began. In the Argonne Forest I took the remains of my machine-gun battalion so far forward that there was a half mile gap on either side of us where the infantry couldn’t advance. We stayed there two days and two nights, a hundred and thirty men with sixteen Lewis guns, and when the infantry came up at last they found the insignia of three German divisions among the piles of dead. I was promoted to be a major, and every Allied government gave me a decoration—even Montenegro, little Montenegro down on the Adriatic Sea!”

Little Montenegro! He lifted up the words and nodded at them—with his smile. The smile comprehended Montenegro’s troubled history and sympathized with the brave struggles of the Montenegrin people. It appreciated fully the chain of national circumstances which had elicited this tribute from Montenegro’s warm little heart. My incredulity was submerged in fascination now; it was like skimming hastily through a dozen magazines.

He reached in his pocket, and a piece of metal, slung on a ribbon, fell into my palm.

“That’s the one from Montenegro.”

To my astonishment, the thing had an authentic look. “Orderi di Danilo,” ran the circular legend, “Montenegro, Nicolas Rex.”

“Turn it.”

“Major Jay Gatsby,” I read, “For Valour Extraordinary.”

“Here’s another thing I always carry. A souvenir of Oxford days. It was taken in Trinity Quad—the man on my left is now the Earl of Doncaster.”

It was a photograph of half a dozen young men in blazers loafing in an archway through which were visible a host of spires. There was Gatsby, looking a little, not much, younger—with a cricket bat in his hand.

Then it was all true. I saw the skins of tigers flaming in his palace on the Grand Canal; I saw him opening a chest of rubies to ease, with their crimson-lighted depths, the gnawings of his broken heart.

“I’m going to make a big request of you today,” he said, pocketing his souvenirs with satisfaction, “so I thought you ought to know something about me. I didn’t want you to think I was just some nobody. You see, I usually find myself among strangers because I drift here and there trying to forget the sad things that happened to me.” He hesitated. “You’ll hear about it this afternoon.”

“At lunch?”

“No, this afternoon. I happened to find out that you’re taking Miss Baker to tea.”

“Do you mean you’re in love with Miss Baker?”

“No, old sport, I’m not. But Miss Baker has kindly consented to speak to you about this matter.”

I hadn’t the faintest idea what “this matter” was, but I was more annoyed than interested. I hadn’t asked Jordan to tea in order to discuss Mr. Jay Gatsby. I was sure the request would be something utterly fantastic, and for a moment I was sorry I’d ever set foot upon his overpopulated lawn.

He wouldn’t say another word. His correctness grew on him as we neared the city. We passed Port Roosevelt, where there was a glimpse of red-belted oceangoing ships, and sped along a cobbled slum lined with the dark, undeserted saloons of the faded-gilt nineteen-hundreds. Then the valley of ashes opened out on both sides of us, and I had a glimpse of Mrs. Wilson straining at the garage pump with panting vitality as we went by.

With fenders spread like wings we scattered light through half Astoria—only half, for as we twisted among the pillars of the elevated I heard the familiar “jug-jug-spat!” of a motorcycle, and a frantic policeman rode alongside.

“All right, old sport,” called Gatsby. We slowed down. Taking a white card from his wallet, he waved it before the man’s eyes.

“Right you are,” agreed the policeman, tipping his cap. “Know you next time, Mr. Gatsby. Excuse me!”

“What was that?” I inquired. “The picture of Oxford?”

“I was able to do the commissioner a favour once, and he sends me a Christmas card every year.”

Over the great bridge, with the sunlight through the girders making a constant flicker upon the moving cars, with the city rising up across the river in white heaps and sugar lumps all built with a wish out of nonolfactory money. The city seen from the Queensboro Bridge is always the city seen for the first time, in its first wild promise of all the mystery and the beauty in the world.

A dead man passed us in a hearse heaped with blooms, followed by two carriages with drawn blinds, and by more cheerful carriages for friends. The friends looked out at us with the tragic eyes and short upper lips of southeastern Europe, and I was glad that the sight of Gatsby’s splendid car was included in their sombre holiday. As we crossed Blackwell’s Island a limousine passed us, driven by a white chauffeur, in which sat three modish negroes, two bucks and a girl. I laughed aloud as the yolks of their eyeballs rolled toward us in haughty rivalry.

“Anything can happen now that we’ve slid over this bridge,” I thought; “anything at all …”

Even Gatsby could happen, without any particular wonder.

————————————————————————————————————

Roaring noon. In a well-fanned Forty-second Street cellar I met Gatsby for lunch. Blinking away the brightness of the street outside, my eyes picked him out obscurely in the anteroom, talking to another man.

“Mr. Carraway, this is my friend Mr. Wolfshiem.”

A small, flat-nosed Jew raised his large head and regarded me with two fine growths of hair which luxuriated in either nostril. After a moment I discovered his tiny eyes in the half-darkness.

“—So I took one look at him,” said Mr. Wolfshiem, shaking my hand earnestly, “and what do you think I did?”

“What?” I inquired politely.

But evidently he was not addressing me, for he dropped my hand and covered Gatsby with his expressive nose.

“I handed the money to Katspaugh and I said: ‘All right, Katspaugh, don’t pay him a penny till he shuts his mouth.’ He shut it then and there.”

Gatsby took an arm of each of us and moved forward into the restaurant, whereupon Mr. Wolfshiem swallowed a new sentence he was starting and lapsed into a somnambulatory abstraction.

“Highballs?” asked the head waiter.

“This is a nice restaurant here,” said Mr. Wolfshiem, looking at the presbyterian nymphs on the ceiling. “But I like across the street better!”

“Yes, highballs,” agreed Gatsby, and then to Mr. Wolfshiem: “It’s too hot over there.”

“Hot and small—yes,” said Mr. Wolfshiem, “but full of memories.”

“What place is that?” I asked.

“The old Metropole.”

“The old Metropole,” brooded Mr. Wolfshiem gloomily. “Filled with faces dead and gone. Filled with friends gone now forever. I can’t forget so long as I live the night they shot Rosy Rosenthal there. It was six of us at the table, and Rosy had eat and drunk a lot all evening. When it was almost morning the waiter came up to him with a funny look and says somebody wants to speak to him outside. ‘All right,’ says Rosy, and begins to get up, and I pulled him down in his chair.

“ ‘Let the bastards come in here if they want you, Rosy, but don’t you, so help me, move outside this room.’

“It was four o’clock in the morning then, and if we’d of raised the blinds we’d of seen daylight.”

“Did he go?” I asked innocently.

“Sure he went.” Mr. Wolfshiem’s nose flashed at me indignantly. “He turned around in the door and says: ‘Don’t let that waiter take away my coffee!’ Then he went out on the sidewalk, and they shot him three times in his full belly and drove away.”

“Four of them were electrocuted,” I said, remembering.

“Five, with Becker.” His nostrils turned to me in an interested way. “I understand you’re looking for a business gonnegtion.”

The juxtaposition of these two remarks was startling. Gatsby answered for me:

“Oh, no,” he exclaimed, “this isn’t the man.”

“No?” Mr. Wolfshiem seemed disappointed.

“This is just a friend. I told you we’d talk about that some other time.”

“I beg your pardon,” said Mr. Wolfshiem, “I had a wrong man.”

A succulent hash arrived, and Mr. Wolfshiem, forgetting the more sentimental atmosphere of the old Metropole, began to eat with ferocious delicacy. His eyes, meanwhile, roved very slowly all around the room—he completed the arc by turning to inspect the people directly behind. I think that, except for my presence, he would have taken one short glance beneath our own table.

“Look here, old sport,” said Gatsby, leaning toward me, “I’m afraid I made you a little angry this morning in the car.”

There was the smile again, but this time I held out against it.

“I don’t like mysteries,” I answered, “and I don’t understand why you won’t come out frankly and tell me what you want. Why has it all got to come through Miss Baker?”

“Oh, it’s nothing underhand,” he assured me. “Miss Baker’s a great sportswoman, you know, and she’d never do anything that wasn’t all right.”

Suddenly he looked at his watch, jumped up, and hurried from the room, leaving me with Mr. Wolfshiem at the table.

“He has to telephone,” said Mr. Wolfshiem, following him with his eyes. “Fine fellow, isn’t he? Handsome to look at and a perfect gentleman.”

“Yes.”

“He’s an Oggsford man.”

“Oh!”

“He went to Oggsford College in England. You know Oggsford College?”

“I’ve heard of it.”

“It’s one of the most famous colleges in the world.”

“Have you known Gatsby for a long time?” I inquired.

“Several years,” he answered in a gratified way. “I made the pleasure of his acquaintance just after the war. But I knew I had discovered a man of fine breeding after I talked with him an hour. I said to myself: ‘There’s the kind of man you’d like to take home and introduce to your mother and sister.’ ” He paused. “I see you’re looking at my cuff buttons.”

I hadn’t been looking at them, but I did now. They were composed of oddly familiar pieces of ivory.

“Finest specimens of human molars,” he informed me.

“Well!” I inspected them. “That’s a very interesting idea.”

“Yeah.” He flipped his sleeves up under his coat. “Yeah, Gatsby’s very careful about women. He would never so much as look at a friend’s wife.”

When the subject of this instinctive trust returned to the table and sat down Mr. Wolfshiem drank his coffee with a jerk and got to his feet.

“I have enjoyed my lunch,” he said, “and I’m going to run off from you two young men before I outstay my welcome.”

“Don’t hurry Meyer,” said Gatsby, without enthusiasm. Mr. Wolfshiem raised his hand in a sort of benediction.

“You’re very polite, but I belong to another generation,” he announced solemnly. “You sit here and discuss your sports and your young ladies and your—” He supplied an imaginary noun with another wave of his hand. “As for me, I am fifty years old, and I won’t impose myself on you any longer.”

As he shook hands and turned away his tragic nose was trembling. I wondered if I had said anything to offend him.

“He becomes very sentimental sometimes,” explained Gatsby. “This is one of his sentimental days. He’s quite a character around New York—a denizen of Broadway.”

“Who is he, anyhow, an actor?”

“No.”

“A dentist?”

“Meyer Wolfshiem? No, he’s a gambler.” Gatsby hesitated, then added, coolly: “He’s the man who fixed the World’s Series back in 1919.”

“Fixed the World’s Series?” I repeated.

The idea staggered me. I remembered, of course, that the World’s Series had been fixed in 1919, but if I had thought of it at all I would have thought of it as a thing that merely happened, the end of some inevitable chain. It never occurred to me that one man could start to play with the faith of fifty million people—with the single-mindedness of a burglar blowing a safe.

“How did he happen to do that?” I asked after a minute.

“He just saw the opportunity.”

“Why isn’t he in jail?”

“They can’t get him, old sport. He’s a smart man.”

I insisted on paying the check. As the waiter brought my change I caught sight of Tom Buchanan across the crowded room.

“Come along with me for a minute,” I said; “I’ve got to say hello to someone.”

When he saw us Tom jumped up and took half a dozen steps in our direction.

“Where’ve you been?” he demanded eagerly. “Daisy’s furious because you haven’t called up.”

“This is Mr. Gatsby, Mr. Buchanan.”

They shook hands briefly, and a strained, unfamiliar look of embarrassment came over Gatsby’s face.

“How’ve you been, anyhow?” demanded Tom of me. “How’d you happen to come up this far to eat?”

“I’ve been having lunch with Mr. Gatsby.”

I turned toward Mr. Gatsby, but he was no longer there.

————————————————————————————————————

One October day in nineteen-seventeen—

(said Jordan Baker that afternoon, sitting up very straight on a straight chair in the tea-garden at the Plaza Hotel)

—I was walking along from one place to another, half on the sidewalks and half on the lawns. I was happier on the lawns because I had on shoes from England with rubber knobs on the soles that bit into the soft ground. I had on a new plaid skirt also that blew a little in the wind, and whenever this happened the red, white, and blue banners in front of all the houses stretched out stiff and said tut-tut-tut-tut, in a disapproving way.

The largest of the banners and the largest of the lawns belonged to Daisy Fay’s house. She was just eighteen, two years older than me, and by far the most popular of all the young girls in Louisville. She dressed in white, and had a little white roadster, and all day long the telephone rang in her house and excited young officers from Camp Taylor demanded the privilege of monopolizing her that night. “Anyways, for an hour!”

When I came opposite her house that morning her white roadster was beside the kerb, and she was sitting in it with a lieutenant I had never seen before. They were so engrossed in each other that she didn’t see me until I was five feet away.

“Hello, Jordan,” she called unexpectedly. “Please come here.”

I was flattered that she wanted to speak to me, because of all the older girls I admired her most. She asked me if I was going to the Red Cross to make bandages. I was. Well, then, would I tell them that she couldn’t come that day? The officer looked at Daisy while she was speaking, in a way that every young girl wants to be looked at sometime, and because it seemed romantic to me I have remembered the incident ever since. His name was Jay Gatsby, and I didn’t lay eyes on him again for over four years—even after I’d met him on Long Island I didn’t realize it was the same man.

That was nineteen-seventeen. By the next year I had a few beaux myself, and I began to play in tournaments, so I didn’t see Daisy very often. She went with a slightly older crowd—when she went with anyone at all. Wild rumours were circulating about her—how her mother had found her packing her bag one winter night to go to New York and say goodbye to a soldier who was going overseas. She was effectually prevented, but she wasn’t on speaking terms with her family for several weeks. After that she didn’t play around with the soldiers any more, but only with a few flat-footed, shortsighted young men in town, who couldn’t get into the army at all.

By the next autumn she was gay again, gay as ever. She had a début after the armistice, and in February she was presumably engaged to a man from New Orleans. In June she married Tom Buchanan of Chicago, with more pomp and circumstance than Louisville ever knew before. He came down with a hundred people in four private cars, and hired a whole floor of the Muhlbach Hotel, and the day before the wedding he gave her a string of pearls valued at three hundred and fifty thousand dollars.

I was a bridesmaid. I came into her room half an hour before the bridal dinner, and found her lying on her bed as lovely as the June night in her flowered dress—and as drunk as a monkey. She had a bottle of Sauterne in one hand and a letter in the other.

“ ’Gratulate me,” she muttered. “Never had a drink before, but oh how I do enjoy it.”

“What’s the matter, Daisy?”

I was scared, I can tell you; I’d never seen a girl like that before.

“Here, dearies.” She groped around in a wastebasket she had with her on the bed and pulled out the string of pearls. “Take ’em downstairs and give ’em back to whoever they belong to. Tell ’em all Daisy’s change’ her mine. Say: ‘Daisy’s change’ her mine!’ ”

She began to cry—she cried and cried. I rushed out and found her mother’s maid, and we locked the door and got her into a cold bath. She wouldn’t let go of the letter. She took it into the tub with her and squeezed it up in a wet ball, and only let me leave it in the soap-dish when she saw that it was coming to pieces like snow.

But she didn’t say another word. We gave her spirits of ammonia and put ice on her forehead and hooked her back into her dress, and half an hour later, when we walked out of the room, the pearls were around her neck and the incident was over. Next day at five o’clock she married Tom Buchanan without so much as a shiver, and started off on a three months’ trip to the South Seas.

I saw them in Santa Barbara when they came back, and I thought I’d never seen a girl so mad about her husband. If he left the room for a minute she’d look around uneasily, and say: “Where’s Tom gone?” and wear the most abstracted expression until she saw him coming in the door. She used to sit on the sand with his head in her lap by the hour, rubbing her fingers over his eyes and looking at him with unfathomable delight. It was touching to see them together—it made you laugh in a hushed, fascinated way. That was in August. A week after I left Santa Barbara Tom ran into a wagon on the Ventura road one night, and ripped a front wheel off his car. The girl who was with him got into the papers, too, because her arm was broken—she was one of the chambermaids in the Santa Barbara Hotel.

The next April Daisy had her little girl, and they went to France for a year. I saw them one spring in Cannes, and later in Deauville, and then they came back to Chicago to settle down. Daisy was popular in Chicago, as you know. They moved with a fast crowd, all of them young and rich and wild, but she came out with an absolutely perfect reputation. Perhaps because she doesn’t drink. It’s a great advantage not to drink among hard-drinking people. You can hold your tongue and, moreover, you can time any little irregularity of your own so that everybody else is so blind that they don’t see or care. Perhaps Daisy never went in for amour at all—and yet there’s something in that voice of hers …

Well, about six weeks ago, she heard the name Gatsby for the first time in years. It was when I asked you—do you remember?—if you knew Gatsby in West Egg. After you had gone home she came into my room and woke me up, and said: “What Gatsby?” and when I described him—I was half asleep—she said in the strangest voice that it must be the man she used to know. It wasn’t until then that I connected this Gatsby with the officer in her white car.

————————————————————————————————————

When Jordan Baker had finished telling all this we had left the Plaza for half an hour and were driving in a victoria through Central Park. The sun had gone down behind the tall apartments of the movie stars in the West Fifties, and the clear voices of children, already gathered like crickets on the grass, rose through the hot twilight:

“I’m the Sheik of Araby. Your love belongs to me. At night when you’re asleep Into your tent I’ll creep—”

“It was a strange coincidence,” I said.

“But it wasn’t a coincidence at all.”

“Why not?”

“Gatsby bought that house so that Daisy would be just across the bay.”

Then it had not been merely the stars to which he had aspired on that June night. He came alive to me, delivered suddenly from the womb of his purposeless splendour.

“He wants to know,” continued Jordan, “if you’ll invite Daisy to your house some afternoon and then let him come over.”

The modesty of the demand shook me. He had waited five years and bought a mansion where he dispensed starlight to casual moths—so that he could “come over” some afternoon to a stranger’s garden.

“Did I have to know all this before he could ask such a little thing?”

“He’s afraid, he’s waited so long. He thought you might be offended. You see, he’s regular tough underneath it all.”

Something worried me.

“Why didn’t he ask you to arrange a meeting?”

“He wants her to see his house,” she explained. “And your house is right next door.”

“Oh!”

“I think he half expected her to wander into one of his parties, some night,” went on Jordan, “but she never did. Then he began asking people casually if they knew her, and I was the first one he found. It was that night he sent for me at his dance, and you should have heard the elaborate way he worked up to it. Of course, I immediately suggested a luncheon in New York—and I thought he’d go mad:

“ ‘I don’t want to do anything out of the way!’ he kept saying. ‘I want to see her right next door.’

“When I said you were a particular friend of Tom’s, he started to abandon the whole idea. He doesn’t know very much about Tom, though he says he’s read a Chicago paper for years just on the chance of catching a glimpse of Daisy’s name.”

It was dark now, and as we dipped under a little bridge I put my arm around Jordan’s golden shoulder and drew her toward me and asked her to dinner. Suddenly I wasn’t thinking of Daisy and Gatsby any more, but of this clean, hard, limited person, who dealt in universal scepticism, and who leaned back jauntily just within the circle of my arm. A phrase began to beat in my ears with a sort of heady excitement: “There are only the pursued, the pursuing, the busy, and the tired.”

“And Daisy ought to have something in her life,” murmured Jordan to me.

“Does she want to see Gatsby?”

“She’s not to know about it. Gatsby doesn’t want her to know. You’re just supposed to invite her to tea.”

We passed a barrier of dark trees, and then the façade of Fifty-Ninth Street, a block of delicate pale light, beamed down into the park. Unlike Gatsby and Tom Buchanan, I had no girl whose disembodied face floated along the dark cornices and blinding signs, and so I drew up the girl beside me, tightening my arms. Her wan, scornful mouth smiled, and so I drew her up again closer, this time to my face.$kitap$, 2182) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 4, $kitap$Chapter V$kitap$, $kitap$When I came home to West Egg that night I was afraid for a moment that my house was on fire. Two o’clock and the whole corner of the peninsula was blazing with light, which fell unreal on the shrubbery and made thin elongating glints upon the roadside wires. Turning a corner, I saw that it was Gatsby’s house, lit from tower to cellar.

At first I thought it was another party, a wild rout that had resolved itself into “hide-and-go-seek” or “sardines-in-the-box” with all the house thrown open to the game. But there wasn’t a sound. Only wind in the trees, which blew the wires and made the lights go off and on again as if the house had winked into the darkness. As my taxi groaned away I saw Gatsby walking toward me across his lawn.

“Your place looks like the World’s Fair,” I said.

“Does it?” He turned his eyes toward it absently. “I have been glancing into some of the rooms. Let’s go to Coney Island, old sport. In my car.”

“It’s too late.”

“Well, suppose we take a plunge in the swimming pool? I haven’t made use of it all summer.”

“I’ve got to go to bed.”

“All right.”

He waited, looking at me with suppressed eagerness.

“I talked with Miss Baker,” I said after a moment. “I’m going to call up Daisy tomorrow and invite her over here to tea.”

“Oh, that’s all right,” he said carelessly. “I don’t want to put you to any trouble.”

“What day would suit you?”

“What day would suit you?” he corrected me quickly. “I don’t want to put you to any trouble, you see.”

“How about the day after tomorrow?”

He considered for a moment. Then, with reluctance: “I want to get the grass cut,” he said.

We both looked down at the grass—there was a sharp line where my ragged lawn ended and the darker, well-kept expanse of his began. I suspected that he meant my grass.

“There’s another little thing,” he said uncertainly, and hesitated.

“Would you rather put it off for a few days?” I asked.

“Oh, it isn’t about that. At least—” He fumbled with a series of beginnings. “Why, I thought—why, look here, old sport, you don’t make much money, do you?”

“Not very much.”

This seemed to reassure him and he continued more confidently.

“I thought you didn’t, if you’ll pardon my—you see, I carry on a little business on the side, a sort of side line, you understand. And I thought that if you don’t make very much—You’re selling bonds, aren’t you, old sport?”

“Trying to.”

“Well, this would interest you. It wouldn’t take up much of your time and you might pick up a nice bit of money. It happens to be a rather confidential sort of thing.”

I realize now that under different circumstances that conversation might have been one of the crises of my life. But, because the offer was obviously and tactlessly for a service to be rendered, I had no choice except to cut him off there.

“I’ve got my hands full,” I said. “I’m much obliged but I couldn’t take on any more work.”

“You wouldn’t have to do any business with Wolfshiem.” Evidently he thought that I was shying away from the “gonnegtion” mentioned at lunch, but I assured him he was wrong. He waited a moment longer, hoping I’d begin a conversation, but I was too absorbed to be responsive, so he went unwillingly home.

The evening had made me lightheaded and happy; I think I walked into a deep sleep as I entered my front door. So I don’t know whether or not Gatsby went to Coney Island, or for how many hours he “glanced into rooms” while his house blazed gaudily on. I called up Daisy from the office next morning, and invited her to come to tea.

“Don’t bring Tom,” I warned her.

“What?”

“Don’t bring Tom.”

“Who is ‘Tom’?” she asked innocently.

The day agreed upon was pouring rain. At eleven o’clock a man in a raincoat, dragging a lawn-mower, tapped at my front door and said that Mr. Gatsby had sent him over to cut my grass. This reminded me that I had forgotten to tell my Finn to come back, so I drove into West Egg Village to search for her among soggy whitewashed alleys and to buy some cups and lemons and flowers.

The flowers were unnecessary, for at two o’clock a greenhouse arrived from Gatsby’s, with innumerable receptacles to contain it. An hour later the front door opened nervously, and Gatsby in a white flannel suit, silver shirt, and gold-coloured tie, hurried in. He was pale, and there were dark signs of sleeplessness beneath his eyes.

“Is everything all right?” he asked immediately.

“The grass looks fine, if that’s what you mean.”

“What grass?” he inquired blankly. “Oh, the grass in the yard.” He looked out the window at it, but, judging from his expression, I don’t believe he saw a thing.

“Looks very good,” he remarked vaguely. “One of the papers said they thought the rain would stop about four. I think it was The Journal. Have you got everything you need in the shape of—of tea?”

I took him into the pantry, where he looked a little reproachfully at the Finn. Together we scrutinized the twelve lemon cakes from the delicatessen shop.

“Will they do?” I asked.

“Of course, of course! They’re fine!” and he added hollowly, “… old sport.”

The rain cooled about half-past three to a damp mist, through which occasional thin drops swam like dew. Gatsby looked with vacant eyes through a copy of Clay’s Economics, starting at the Finnish tread that shook the kitchen floor, and peering towards the bleared windows from time to time as if a series of invisible but alarming happenings were taking place outside. Finally he got up and informed me, in an uncertain voice, that he was going home.

“Why’s that?”

“Nobody’s coming to tea. It’s too late!” He looked at his watch as if there was some pressing demand on his time elsewhere. “I can’t wait all day.”

“Don’t be silly; it’s just two minutes to four.”

He sat down miserably, as if I had pushed him, and simultaneously there was the sound of a motor turning into my lane. We both jumped up, and, a little harrowed myself, I went out into the yard.

Under the dripping bare lilac-trees a large open car was coming up the drive. It stopped. Daisy’s face, tipped sideways beneath a three-cornered lavender hat, looked out at me with a bright ecstatic smile.

“Is this absolutely where you live, my dearest one?”

The exhilarating ripple of her voice was a wild tonic in the rain. I had to follow the sound of it for a moment, up and down, with my ear alone, before any words came through. A damp streak of hair lay like a dash of blue paint across her cheek, and her hand was wet with glistening drops as I took it to help her from the car.

“Are you in love with me,” she said low in my ear, “or why did I have to come alone?”

“That’s the secret of Castle Rackrent. Tell your chauffeur to go far away and spend an hour.”

“Come back in an hour, Ferdie.” Then in a grave murmur: “His name is Ferdie.”

“Does the gasoline affect his nose?”

“I don’t think so,” she said innocently. “Why?”

We went in. To my overwhelming surprise the living-room was deserted.

“Well, that’s funny,” I exclaimed.

“What’s funny?”

She turned her head as there was a light dignified knocking at the front door. I went out and opened it. Gatsby, pale as death, with his hands plunged like weights in his coat pockets, was standing in a puddle of water glaring tragically into my eyes.

With his hands still in his coat pockets he stalked by me into the hall, turned sharply as if he were on a wire, and disappeared into the living-room. It wasn’t a bit funny. Aware of the loud beating of my own heart I pulled the door to against the increasing rain.

For half a minute there wasn’t a sound. Then from the living-room I heard a sort of choking murmur and part of a laugh, followed by Daisy’s voice on a clear artificial note:

“I certainly am awfully glad to see you again.”

A pause; it endured horribly. I had nothing to do in the hall, so I went into the room.

Gatsby, his hands still in his pockets, was reclining against the mantelpiece in a strained counterfeit of perfect ease, even of boredom. His head leaned back so far that it rested against the face of a defunct mantelpiece clock, and from this position his distraught eyes stared down at Daisy, who was sitting, frightened but graceful, on the edge of a stiff chair.

“We’ve met before,” muttered Gatsby. His eyes glanced momentarily at me, and his lips parted with an abortive attempt at a laugh. Luckily the clock took this moment to tilt dangerously at the pressure of his head, whereupon he turned and caught it with trembling fingers, and set it back in place. Then he sat down, rigidly, his elbow on the arm of the sofa and his chin in his hand.

“I’m sorry about the clock,” he said.

My own face had now assumed a deep tropical burn. I couldn’t muster up a single commonplace out of the thousand in my head.

“It’s an old clock,” I told them idiotically.

I think we all believed for a moment that it had smashed in pieces on the floor.

“We haven’t met for many years,” said Daisy, her voice as matter-of-fact as it could ever be.

“Five years next November.”

The automatic quality of Gatsby’s answer set us all back at least another minute. I had them both on their feet with the desperate suggestion that they help me make tea in the kitchen when the demoniac Finn brought it in on a tray.

Amid the welcome confusion of cups and cakes a certain physical decency established itself. Gatsby got himself into a shadow and, while Daisy and I talked, looked conscientiously from one to the other of us with tense, unhappy eyes. However, as calmness wasn’t an end in itself, I made an excuse at the first possible moment, and got to my feet.

“Where are you going?” demanded Gatsby in immediate alarm.

“I’ll be back.”

“I’ve got to speak to you about something before you go.”

He followed me wildly into the kitchen, closed the door, and whispered: “Oh, God!” in a miserable way.

“What’s the matter?”

“This is a terrible mistake,” he said, shaking his head from side to side, “a terrible, terrible mistake.”

“You’re just embarrassed, that’s all,” and luckily I added: “Daisy’s embarrassed too.”

“She’s embarrassed?” he repeated incredulously.

“Just as much as you are.”

“Don’t talk so loud.”

“You’re acting like a little boy,” I broke out impatiently. “Not only that, but you’re rude. Daisy’s sitting in there all alone.”

He raised his hand to stop my words, looked at me with unforgettable reproach, and, opening the door cautiously, went back into the other room.

I walked out the back way—just as Gatsby had when he had made his nervous circuit of the house half an hour before—and ran for a huge black knotted tree, whose massed leaves made a fabric against the rain. Once more it was pouring, and my irregular lawn, well-shaved by Gatsby’s gardener, abounded in small muddy swamps and prehistoric marshes. There was nothing to look at from under the tree except Gatsby’s enormous house, so I stared at it, like Kant at his church steeple, for half an hour. A brewer had built it early in the “period” craze, a decade before, and there was a story that he’d agreed to pay five years’ taxes on all the neighbouring cottages if the owners would have their roofs thatched with straw. Perhaps their refusal took the heart out of his plan to Found a Family—he went into an immediate decline. His children sold his house with the black wreath still on the door. Americans, while willing, even eager, to be serfs, have always been obstinate about being peasantry.

After half an hour, the sun shone again, and the grocer’s automobile rounded Gatsby’s drive with the raw material for his servants’ dinner—I felt sure he wouldn’t eat a spoonful. A maid began opening the upper windows of his house, appeared momentarily in each, and, leaning from the large central bay, spat meditatively into the garden. It was time I went back. While the rain continued it had seemed like the murmur of their voices, rising and swelling a little now and then with gusts of emotion. But in the new silence I felt that silence had fallen within the house too.

I went in—after making every possible noise in the kitchen, short of pushing over the stove—but I don’t believe they heard a sound. They were sitting at either end of the couch, looking at each other as if some question had been asked, or was in the air, and every vestige of embarrassment was gone. Daisy’s face was smeared with tears, and when I came in she jumped up and began wiping at it with her handkerchief before a mirror. But there was a change in Gatsby that was simply confounding. He literally glowed; without a word or a gesture of exultation a new well-being radiated from him and filled the little room.

“Oh, hello, old sport,” he said, as if he hadn’t seen me for years. I thought for a moment he was going to shake hands.

“It’s stopped raining.”

“Has it?” When he realized what I was talking about, that there were twinkle-bells of sunshine in the room, he smiled like a weather man, like an ecstatic patron of recurrent light, and repeated the news to Daisy. “What do you think of that? It’s stopped raining.”

“I’m glad, Jay.” Her throat, full of aching, grieving beauty, told only of her unexpected joy.

“I want you and Daisy to come over to my house,” he said, “I’d like to show her around.”

“You’re sure you want me to come?”

“Absolutely, old sport.”

Daisy went upstairs to wash her face—too late I thought with humiliation of my towels—while Gatsby and I waited on the lawn.

“My house looks well, doesn’t it?” he demanded. “See how the whole front of it catches the light.”

I agreed that it was splendid.

“Yes.” His eyes went over it, every arched door and square tower. “It took me just three years to earn the money that bought it.”

“I thought you inherited your money.”

“I did, old sport,” he said automatically, “but I lost most of it in the big panic—the panic of the war.”

I think he hardly knew what he was saying, for when I asked him what business he was in he answered: “That’s my affair,” before he realized that it wasn’t an appropriate reply.

“Oh, I’ve been in several things,” he corrected himself. “I was in the drug business and then I was in the oil business. But I’m not in either one now.” He looked at me with more attention. “Do you mean you’ve been thinking over what I proposed the other night?”

Before I could answer, Daisy came out of the house and two rows of brass buttons on her dress gleamed in the sunlight.

“That huge place there?” she cried pointing.

“Do you like it?”

“I love it, but I don’t see how you live there all alone.”

“I keep it always full of interesting people, night and day. People who do interesting things. Celebrated people.”

Instead of taking the shortcut along the Sound we went down to the road and entered by the big postern. With enchanting murmurs Daisy admired this aspect or that of the feudal silhouette against the sky, admired the gardens, the sparkling odour of jonquils and the frothy odour of hawthorn and plum blossoms and the pale gold odour of kiss-me-at-the-gate. It was strange to reach the marble steps and find no stir of bright dresses in and out the door, and hear no sound but bird voices in the trees.

And inside, as we wandered through Marie Antoinette music-rooms and Restoration Salons, I felt that there were guests concealed behind every couch and table, under orders to be breathlessly silent until we had passed through. As Gatsby closed the door of “the Merton College Library” I could have sworn I heard the owl-eyed man break into ghostly laughter.

We went upstairs, through period bedrooms swathed in rose and lavender silk and vivid with new flowers, through dressing-rooms and poolrooms, and bathrooms with sunken baths—intruding into one chamber where a dishevelled man in pyjamas was doing liver exercises on the floor. It was Mr. Klipspringer, the “boarder.” I had seen him wandering hungrily about the beach that morning. Finally we came to Gatsby’s own apartment, a bedroom and a bath, and an Adam’s study, where we sat down and drank a glass of some Chartreuse he took from a cupboard in the wall.

He hadn’t once ceased looking at Daisy, and I think he revalued everything in his house according to the measure of response it drew from her well-loved eyes. Sometimes too, he stared around at his possessions in a dazed way, as though in her actual and astounding presence none of it was any longer real. Once he nearly toppled down a flight of stairs.

His bedroom was the simplest room of all—except where the dresser was garnished with a toilet set of pure dull gold. Daisy took the brush with delight, and smoothed her hair, whereupon Gatsby sat down and shaded his eyes and began to laugh.

“It’s the funniest thing, old sport,” he said hilariously. “I can’t—When I try to—”

He had passed visibly through two states and was entering upon a third. After his embarrassment and his unreasoning joy he was consumed with wonder at her presence. He had been full of the idea so long, dreamed it right through to the end, waited with his teeth set, so to speak, at an inconceivable pitch of intensity. Now, in the reaction, he was running down like an over-wound clock.

Recovering himself in a minute he opened for us two hulking patent cabinets which held his massed suits and dressing-gowns and ties, and his shirts, piled like bricks in stacks a dozen high.

“I’ve got a man in England who buys me clothes. He sends over a selection of things at the beginning of each season, spring and fall.”

He took out a pile of shirts and began throwing them, one by one, before us, shirts of sheer linen and thick silk and fine flannel, which lost their folds as they fell and covered the table in many-coloured disarray. While we admired he brought more and the soft rich heap mounted higher—shirts with stripes and scrolls and plaids in coral and apple-green and lavender and faint orange, with monograms of indian blue. Suddenly, with a strained sound, Daisy bent her head into the shirts and began to cry stormily.

“They’re such beautiful shirts,” she sobbed, her voice muffled in the thick folds. “It makes me sad because I’ve never seen such—such beautiful shirts before.”

————————————————————————————————————

After the house, we were to see the grounds and the swimming pool, and the hydroplane, and the midsummer flowers—but outside Gatsby’s window it began to rain again, so we stood in a row looking at the corrugated surface of the Sound.

“If it wasn’t for the mist we could see your home across the bay,” said Gatsby. “You always have a green light that burns all night at the end of your dock.”

Daisy put her arm through his abruptly, but he seemed absorbed in what he had just said. Possibly it had occurred to him that the colossal significance of that light had now vanished forever. Compared to the great distance that had separated him from Daisy it had seemed very near to her, almost touching her. It had seemed as close as a star to the moon. Now it was again a green light on a dock. His count of enchanted objects had diminished by one.

I began to walk about the room, examining various indefinite objects in the half darkness. A large photograph of an elderly man in yachting costume attracted me, hung on the wall over his desk.

“Who’s this?”

“That? That’s Mr. Dan Cody, old sport.”

The name sounded faintly familiar.

“He’s dead now. He used to be my best friend years ago.”

There was a small picture of Gatsby, also in yachting costume, on the bureau—Gatsby with his head thrown back defiantly—taken apparently when he was about eighteen.

“I adore it,” exclaimed Daisy. “The pompadour! You never told me you had a pompadour—or a yacht.”

“Look at this,” said Gatsby quickly. “Here’s a lot of clippings—about you.”

They stood side by side examining it. I was going to ask to see the rubies when the phone rang, and Gatsby took up the receiver.

“Yes … Well, I can’t talk now … I can’t talk now, old sport … I said a small town … He must know what a small town is … Well, he’s no use to us if Detroit is his idea of a small town …”

He rang off.

“Come here quick!” cried Daisy at the window.

The rain was still falling, but the darkness had parted in the west, and there was a pink and golden billow of foamy clouds above the sea.

“Look at that,” she whispered, and then after a moment: “I’d like to just get one of those pink clouds and put you in it and push you around.”

I tried to go then, but they wouldn’t hear of it; perhaps my presence made them feel more satisfactorily alone.

“I know what we’ll do,” said Gatsby, “we’ll have Klipspringer play the piano.”

He went out of the room calling “Ewing!” and returned in a few minutes accompanied by an embarrassed, slightly worn young man, with shell-rimmed glasses and scanty blond hair. He was now decently clothed in a “sport shirt,” open at the neck, sneakers, and duck trousers of a nebulous hue.

“Did we interrupt your exercise?” inquired Daisy politely.

“I was asleep,” cried Mr. Klipspringer, in a spasm of embarrassment. “That is, I’d been asleep. Then I got up …”

“Klipspringer plays the piano,” said Gatsby, cutting him off. “Don’t you, Ewing, old sport?”

“I don’t play well. I don’t—hardly play at all. I’m all out of prac—”

“We’ll go downstairs,” interrupted Gatsby. He flipped a switch. The grey windows disappeared as the house glowed full of light.

In the music-room Gatsby turned on a solitary lamp beside the piano. He lit Daisy’s cigarette from a trembling match, and sat down with her on a couch far across the room, where there was no light save what the gleaming floor bounced in from the hall.

When Klipspringer had played “The Love Nest” he turned around on the bench and searched unhappily for Gatsby in the gloom.

“I’m all out of practice, you see. I told you I couldn’t play. I’m all out of prac—”

“Don’t talk so much, old sport,” commanded Gatsby. “Play!”

“In the morning, In the evening, Ain’t we got fun—”

Outside the wind was loud and there was a faint flow of thunder along the Sound. All the lights were going on in West Egg now; the electric trains, men-carrying, were plunging home through the rain from New York. It was the hour of a profound human change, and excitement was generating on the air.

“One thing’s sure and nothing’s surer The rich get richer and the poor get—children. In the meantime, In between time—”

As I went over to say goodbye I saw that the expression of bewilderment had come back into Gatsby’s face, as though a faint doubt had occurred to him as to the quality of his present happiness. Almost five years! There must have been moments even that afternoon when Daisy tumbled short of his dreams—not through her own fault, but because of the colossal vitality of his illusion. It had gone beyond her, beyond everything. He had thrown himself into it with a creative passion, adding to it all the time, decking it out with every bright feather that drifted his way. No amount of fire or freshness can challenge what a man can store up in his ghostly heart.

As I watched him he adjusted himself a little, visibly. His hand took hold of hers, and as she said something low in his ear he turned toward her with a rush of emotion. I think that voice held him most, with its fluctuating, feverish warmth, because it couldn’t be over-dreamed—that voice was a deathless song.

They had forgotten me, but Daisy glanced up and held out her hand; Gatsby didn’t know me now at all. I looked once more at them and they looked back at me, remotely, possessed by intense life. Then I went out of the room and down the marble steps into the rain, leaving them there together.$kitap$, 1693) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 5, $kitap$Chapter VI$kitap$, $kitap$About this time an ambitious young reporter from New York arrived one morning at Gatsby’s door and asked him if he had anything to say.

“Anything to say about what?” inquired Gatsby politely.

“Why—any statement to give out.”

It transpired after a confused five minutes that the man had heard Gatsby’s name around his office in a connection which he either wouldn’t reveal or didn’t fully understand. This was his day off and with laudable initiative he had hurried out “to see.”

It was a random shot, and yet the reporter’s instinct was right. Gatsby’s notoriety, spread about by the hundreds who had accepted his hospitality and so become authorities upon his past, had increased all summer until he fell just short of being news. Contemporary legends such as the “underground pipeline to Canada” attached themselves to him, and there was one persistent story that he didn’t live in a house at all, but in a boat that looked like a house and was moved secretly up and down the Long Island shore. Just why these inventions were a source of satisfaction to James Gatz of North Dakota, isn’t easy to say.

James Gatz—that was really, or at least legally, his name. He had changed it at the age of seventeen and at the specific moment that witnessed the beginning of his career—when he saw Dan Cody’s yacht drop anchor over the most insidious flat on Lake Superior. It was James Gatz who had been loafing along the beach that afternoon in a torn green jersey and a pair of canvas pants, but it was already Jay Gatsby who borrowed a rowboat, pulled out to the Tuolomee, and informed Cody that a wind might catch him and break him up in half an hour.

I suppose he’d had the name ready for a long time, even then. His parents were shiftless and unsuccessful farm people—his imagination had never really accepted them as his parents at all. The truth was that Jay Gatsby of West Egg, Long Island, sprang from his Platonic conception of himself. He was a son of God—a phrase which, if it means anything, means just that—and he must be about His Father’s business, the service of a vast, vulgar, and meretricious beauty. So he invented just the sort of Jay Gatsby that a seventeen-year-old boy would be likely to invent, and to this conception he was faithful to the end.

For over a year he had been beating his way along the south shore of Lake Superior as a clam-digger and a salmon-fisher or in any other capacity that brought him food and bed. His brown, hardening body lived naturally through the half-fierce, half-lazy work of the bracing days. He knew women early, and since they spoiled him he became contemptuous of them, of young virgins because they were ignorant, of the others because they were hysterical about things which in his overwhelming self-absorption he took for granted.

But his heart was in a constant, turbulent riot. The most grotesque and fantastic conceits haunted him in his bed at night. A universe of ineffable gaudiness spun itself out in his brain while the clock ticked on the washstand and the moon soaked with wet light his tangled clothes upon the floor. Each night he added to the pattern of his fancies until drowsiness closed down upon some vivid scene with an oblivious embrace. For a while these reveries provided an outlet for his imagination; they were a satisfactory hint of the unreality of reality, a promise that the rock of the world was founded securely on a fairy’s wing.

An instinct toward his future glory had led him, some months before, to the small Lutheran College of St. Olaf’s in southern Minnesota. He stayed there two weeks, dismayed at its ferocious indifference to the drums of his destiny, to destiny itself, and despising the janitor’s work with which he was to pay his way through. Then he drifted back to Lake Superior, and he was still searching for something to do on the day that Dan Cody’s yacht dropped anchor in the shallows alongshore.

Cody was fifty years old then, a product of the Nevada silver fields, of the Yukon, of every rush for metal since seventy-five. The transactions in Montana copper that made him many times a millionaire found him physically robust but on the verge of soft-mindedness, and, suspecting this, an infinite number of women tried to separate him from his money. The none too savoury ramifications by which Ella Kaye, the newspaper woman, played Madame de Maintenon to his weakness and sent him to sea in a yacht, were common property of the turgid journalism in 1902. He had been coasting along all too hospitable shores for five years when he turned up as James Gatz’s destiny in Little Girl Bay.

To young Gatz, resting on his oars and looking up at the railed deck, that yacht represented all the beauty and glamour in the world. I suppose he smiled at Cody—he had probably discovered that people liked him when he smiled. At any rate Cody asked him a few questions (one of them elicited the brand new name) and found that he was quick and extravagantly ambitious. A few days later he took him to Duluth and bought him a blue coat, six pairs of white duck trousers, and a yachting cap. And when the Tuolomee left for the West Indies and the Barbary Coast, Gatsby left too.

He was employed in a vague personal capacity—while he remained with Cody he was in turn steward, mate, skipper, secretary, and even jailor, for Dan Cody sober knew what lavish doings Dan Cody drunk might soon be about, and he provided for such contingencies by reposing more and more trust in Gatsby. The arrangement lasted five years, during which the boat went three times around the Continent. It might have lasted indefinitely except for the fact that Ella Kaye came on board one night in Boston and a week later Dan Cody inhospitably died.

I remember the portrait of him up in Gatsby’s bedroom, a grey, florid man with a hard, empty face—the pioneer debauchee, who during one phase of American life brought back to the Eastern seaboard the savage violence of the frontier brothel and saloon. It was indirectly due to Cody that Gatsby drank so little. Sometimes in the course of gay parties women used to rub champagne into his hair; for himself he formed the habit of letting liquor alone.

And it was from Cody that he inherited money—a legacy of twenty-five thousand dollars. He didn’t get it. He never understood the legal device that was used against him, but what remained of the millions went intact to Ella Kaye. He was left with his singularly appropriate education; the vague contour of Jay Gatsby had filled out to the substantiality of a man.

————————————————————————————————————

He told me all this very much later, but I’ve put it down here with the idea of exploding those first wild rumours about his antecedents, which weren’t even faintly true. Moreover he told it to me at a time of confusion, when I had reached the point of believing everything and nothing about him. So I take advantage of this short halt, while Gatsby, so to speak, caught his breath, to clear this set of misconceptions away.

It was a halt, too, in my association with his affairs. For several weeks I didn’t see him or hear his voice on the phone—mostly I was in New York, trotting around with Jordan and trying to ingratiate myself with her senile aunt—but finally I went over to his house one Sunday afternoon. I hadn’t been there two minutes when somebody brought Tom Buchanan in for a drink. I was startled, naturally, but the really surprising thing was that it hadn’t happened before.

They were a party of three on horseback—Tom and a man named Sloane and a pretty woman in a brown riding-habit, who had been there previously.

“I’m delighted to see you,” said Gatsby, standing on his porch. “I’m delighted that you dropped in.”

As though they cared!

“Sit right down. Have a cigarette or a cigar.” He walked around the room quickly, ringing bells. “I’ll have something to drink for you in just a minute.”

He was profoundly affected by the fact that Tom was there. But he would be uneasy anyhow until he had given them something, realizing in a vague way that that was all they came for. Mr. Sloane wanted nothing. A lemonade? No, thanks. A little champagne? Nothing at all, thanks … I’m sorry—

“Did you have a nice ride?”

“Very good roads around here.”

“I suppose the automobiles—”

“Yeah.”

Moved by an irresistible impulse, Gatsby turned to Tom, who had accepted the introduction as a stranger.

“I believe we’ve met somewhere before, Mr. Buchanan.”

“Oh, yes,” said Tom, gruffly polite, but obviously not remembering. “So we did. I remember very well.”

“About two weeks ago.”

“That’s right. You were with Nick here.”

“I know your wife,” continued Gatsby, almost aggressively.

“That so?”

Tom turned to me.

“You live near here, Nick?”

“Next door.”

“That so?”

Mr. Sloane didn’t enter into the conversation, but lounged back haughtily in his chair; the woman said nothing either—until unexpectedly, after two highballs, she became cordial.

“We’ll all come over to your next party, Mr. Gatsby,” she suggested. “What do you say?”

“Certainly; I’d be delighted to have you.”

“Be ver’ nice,” said Mr. Sloane, without gratitude. “Well—think ought to be starting home.”

“Please don’t hurry,” Gatsby urged them. He had control of himself now, and he wanted to see more of Tom. “Why don’t you—why don’t you stay for supper? I wouldn’t be surprised if some other people dropped in from New York.”

“You come to supper with me,” said the lady enthusiastically. “Both of you.”

This included me. Mr. Sloane got to his feet.

“Come along,” he said—but to her only.

“I mean it,” she insisted. “I’d love to have you. Lots of room.”

Gatsby looked at me questioningly. He wanted to go and he didn’t see that Mr. Sloane had determined he shouldn’t.

“I’m afraid I won’t be able to,” I said.

“Well, you come,” she urged, concentrating on Gatsby.

Mr. Sloane murmured something close to her ear.

“We won’t be late if we start now,” she insisted aloud.

“I haven’t got a horse,” said Gatsby. “I used to ride in the army, but I’ve never bought a horse. I’ll have to follow you in my car. Excuse me for just a minute.”

The rest of us walked out on the porch, where Sloane and the lady began an impassioned conversation aside.

“My God, I believe the man’s coming,” said Tom. “Doesn’t he know she doesn’t want him?”

“She says she does want him.”

“She has a big dinner party and he won’t know a soul there.” He frowned. “I wonder where in the devil he met Daisy. By God, I may be old-fashioned in my ideas, but women run around too much these days to suit me. They meet all kinds of crazy fish.”

Suddenly Mr. Sloane and the lady walked down the steps and mounted their horses.

“Come on,” said Mr. Sloane to Tom, “we’re late. We’ve got to go.” And then to me: “Tell him we couldn’t wait, will you?”

Tom and I shook hands, the rest of us exchanged a cool nod, and they trotted quickly down the drive, disappearing under the August foliage just as Gatsby, with hat and light overcoat in hand, came out the front door.

Tom was evidently perturbed at Daisy’s running around alone, for on the following Saturday night he came with her to Gatsby’s party. Perhaps his presence gave the evening its peculiar quality of oppressiveness—it stands out in my memory from Gatsby’s other parties that summer. There were the same people, or at least the same sort of people, the same profusion of champagne, the same many-coloured, many-keyed commotion, but I felt an unpleasantness in the air, a pervading harshness that hadn’t been there before. Or perhaps I had merely grown used to it, grown to accept West Egg as a world complete in itself, with its own standards and its own great figures, second to nothing because it had no consciousness of being so, and now I was looking at it again, through Daisy’s eyes. It is invariably saddening to look through new eyes at things upon which you have expended your own powers of adjustment.

They arrived at twilight, and, as we strolled out among the sparkling hundreds, Daisy’s voice was playing murmurous tricks in her throat.

“These things excite me so,” she whispered. “If you want to kiss me any time during the evening, Nick, just let me know and I’ll be glad to arrange it for you. Just mention my name. Or present a green card. I’m giving out green—”

“Look around,” suggested Gatsby.

“I’m looking around. I’m having a marvellous—”

“You must see the faces of many people you’ve heard about.”

Tom’s arrogant eyes roamed the crowd.

“We don’t go around very much,” he said; “in fact, I was just thinking I don’t know a soul here.”

“Perhaps you know that lady.” Gatsby indicated a gorgeous, scarcely human orchid of a woman who sat in state under a white-plum tree. Tom and Daisy stared, with that peculiarly unreal feeling that accompanies the recognition of a hitherto ghostly celebrity of the movies.

“She’s lovely,” said Daisy.

“The man bending over her is her director.”

He took them ceremoniously from group to group:

“Mrs. Buchanan … and Mr. Buchanan—” After an instant’s hesitation he added: “the polo player.”

“Oh no,” objected Tom quickly, “not me.”

But evidently the sound of it pleased Gatsby for Tom remained “the polo player” for the rest of the evening.

“I’ve never met so many celebrities,” Daisy exclaimed. “I liked that man—what was his name?—with the sort of blue nose.”

Gatsby identified him, adding that he was a small producer.

“Well, I liked him anyhow.”

“I’d a little rather not be the polo player,” said Tom pleasantly, “I’d rather look at all these famous people in—in oblivion.”

Daisy and Gatsby danced. I remember being surprised by his graceful, conservative foxtrot—I had never seen him dance before. Then they sauntered over to my house and sat on the steps for half an hour, while at her request I remained watchfully in the garden. “In case there’s a fire or a flood,” she explained, “or any act of God.”

Tom appeared from his oblivion as we were sitting down to supper together. “Do you mind if I eat with some people over here?” he said. “A fellow’s getting off some funny stuff.”

“Go ahead,” answered Daisy genially, “and if you want to take down any addresses here’s my little gold pencil.” … She looked around after a moment and told me the girl was “common but pretty,” and I knew that except for the half-hour she’d been alone with Gatsby she wasn’t having a good time.

We were at a particularly tipsy table. That was my fault—Gatsby had been called to the phone, and I’d enjoyed these same people only two weeks before. But what had amused me then turned septic on the air now.

“How do you feel, Miss Baedeker?”

The girl addressed was trying, unsuccessfully, to slump against my shoulder. At this inquiry she sat up and opened her eyes.

“Wha’?”

A massive and lethargic woman, who had been urging Daisy to play golf with her at the local club tomorrow, spoke in Miss Baedeker’s defence:

“Oh, she’s all right now. When she’s had five or six cocktails she always starts screaming like that. I tell her she ought to leave it alone.”

“I do leave it alone,” affirmed the accused hollowly.

“We heard you yelling, so I said to Doc Civet here: ‘There’s somebody that needs your help, Doc.’ ”

“She’s much obliged, I’m sure,” said another friend, without gratitude, “but you got her dress all wet when you stuck her head in the pool.”

“Anything I hate is to get my head stuck in a pool,” mumbled Miss Baedeker. “They almost drowned me once over in New Jersey.”

“Then you ought to leave it alone,” countered Doctor Civet.

“Speak for yourself!” cried Miss Baedeker violently. “Your hand shakes. I wouldn’t let you operate on me!”

It was like that. Almost the last thing I remember was standing with Daisy and watching the moving-picture director and his Star. They were still under the white-plum tree and their faces were touching except for a pale, thin ray of moonlight between. It occurred to me that he had been very slowly bending toward her all evening to attain this proximity, and even while I watched I saw him stoop one ultimate degree and kiss at her cheek.

“I like her,” said Daisy, “I think she’s lovely.”

But the rest offended her—and inarguably because it wasn’t a gesture but an emotion. She was appalled by West Egg, this unprecedented “place” that Broadway had begotten upon a Long Island fishing village—appalled by its raw vigour that chafed under the old euphemisms and by the too obtrusive fate that herded its inhabitants along a shortcut from nothing to nothing. She saw something awful in the very simplicity she failed to understand.

I sat on the front steps with them while they waited for their car. It was dark here in front; only the bright door sent ten square feet of light volleying out into the soft black morning. Sometimes a shadow moved against a dressing-room blind above, gave way to another shadow, an indefinite procession of shadows, who rouged and powdered in an invisible glass.

“Who is this Gatsby anyhow?” demanded Tom suddenly. “Some big bootlegger?”

“Where’d you hear that?” I inquired.

“I didn’t hear it. I imagined it. A lot of these newly rich people are just big bootleggers, you know.”

“Not Gatsby,” I said shortly.

He was silent for a moment. The pebbles of the drive crunched under his feet.

“Well, he certainly must have strained himself to get this menagerie together.”

A breeze stirred the grey haze of Daisy’s fur collar.

“At least they are more interesting than the people we know,” she said with an effort.

“You didn’t look so interested.”

“Well, I was.”

Tom laughed and turned to me.

“Did you notice Daisy’s face when that girl asked her to put her under a cold shower?”

Daisy began to sing with the music in a husky, rhythmic whisper, bringing out a meaning in each word that it had never had before and would never have again. When the melody rose her voice broke up sweetly, following it, in a way contralto voices have, and each change tipped out a little of her warm human magic upon the air.

“Lots of people come who haven’t been invited,” she said suddenly. “That girl hadn’t been invited. They simply force their way in and he’s too polite to object.”

“I’d like to know who he is and what he does,” insisted Tom. “And I think I’ll make a point of finding out.”

“I can tell you right now,” she answered. “He owned some drugstores, a lot of drugstores. He built them up himself.”

The dilatory limousine came rolling up the drive.

“Good night, Nick,” said Daisy.

Her glance left me and sought the lighted top of the steps, where “Three O’Clock in the Morning,” a neat, sad little waltz of that year, was drifting out the open door. After all, in the very casualness of Gatsby’s party there were romantic possibilities totally absent from her world. What was it up there in the song that seemed to be calling her back inside? What would happen now in the dim, incalculable hours? Perhaps some unbelievable guest would arrive, a person infinitely rare and to be marvelled at, some authentically radiant young girl who with one fresh glance at Gatsby, one moment of magical encounter, would blot out those five years of unwavering devotion.

I stayed late that night. Gatsby asked me to wait until he was free, and I lingered in the garden until the inevitable swimming party had run up, chilled and exalted, from the black beach, until the lights were extinguished in the guestrooms overhead. When he came down the steps at last the tanned skin was drawn unusually tight on his face, and his eyes were bright and tired.

“She didn’t like it,” he said immediately.

“Of course she did.”

“She didn’t like it,” he insisted. “She didn’t have a good time.”

He was silent, and I guessed at his unutterable depression.

“I feel far away from her,” he said. “It’s hard to make her understand.”

“You mean about the dance?”

“The dance?” He dismissed all the dances he had given with a snap of his fingers. “Old sport, the dance is unimportant.”

He wanted nothing less of Daisy than that she should go to Tom and say: “I never loved you.” After she had obliterated four years with that sentence they could decide upon the more practical measures to be taken. One of them was that, after she was free, they were to go back to Louisville and be married from her house—just as if it were five years ago.

“And she doesn’t understand,” he said. “She used to be able to understand. We’d sit for hours—”

He broke off and began to walk up and down a desolate path of fruit rinds and discarded favours and crushed flowers.

“I wouldn’t ask too much of her,” I ventured. “You can’t repeat the past.”

“Can’t repeat the past?” he cried incredulously. “Why of course you can!”

He looked around him wildly, as if the past were lurking here in the shadow of his house, just out of reach of his hand.

“I’m going to fix everything just the way it was before,” he said, nodding determinedly. “She’ll see.”

He talked a lot about the past, and I gathered that he wanted to recover something, some idea of himself perhaps, that had gone into loving Daisy. His life had been confused and disordered since then, but if he could once return to a certain starting place and go over it all slowly, he could find out what that thing was …

… One autumn night, five years before, they had been walking down the street when the leaves were falling, and they came to a place where there were no trees and the sidewalk was white with moonlight. They stopped here and turned toward each other. Now it was a cool night with that mysterious excitement in it which comes at the two changes of the year. The quiet lights in the houses were humming out into the darkness and there was a stir and bustle among the stars. Out of the corner of his eye Gatsby saw that the blocks of the sidewalks really formed a ladder and mounted to a secret place above the trees—he could climb to it, if he climbed alone, and once there he could suck on the pap of life, gulp down the incomparable milk of wonder.

His heart beat faster as Daisy’s white face came up to his own. He knew that when he kissed this girl, and forever wed his unutterable visions to her perishable breath, his mind would never romp again like the mind of God. So he waited, listening for a moment longer to the tuning-fork that had been struck upon a star. Then he kissed her. At his lips’ touch she blossomed for him like a flower and the incarnation was complete.

Through all he said, even through his appalling sentimentality, I was reminded of something—an elusive rhythm, a fragment of lost words, that I had heard somewhere a long time ago. For a moment a phrase tried to take shape in my mouth and my lips parted like a dumb man’s, as though there was more struggling upon them than a wisp of startled air. But they made no sound, and what I had almost remembered was uncommunicable forever.$kitap$, 1614) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 6, $kitap$Chapter VII$kitap$, $kitap$It was when curiosity about Gatsby was at its highest that the lights in his house failed to go on one Saturday night—and, as obscurely as it had begun, his career as Trimalchio was over. Only gradually did I become aware that the automobiles which turned expectantly into his drive stayed for just a minute and then drove sulkily away. Wondering if he were sick I went over to find out—an unfamiliar butler with a villainous face squinted at me suspiciously from the door.

“Is Mr. Gatsby sick?”

“Nope.” After a pause he added “sir” in a dilatory, grudging way.

“I hadn’t seen him around, and I was rather worried. Tell him Mr. Carraway came over.”

“Who?” he demanded rudely.

“Carraway.”

“Carraway. All right, I’ll tell him.”

Abruptly he slammed the door.

My Finn informed me that Gatsby had dismissed every servant in his house a week ago and replaced them with half a dozen others, who never went into West Egg village to be bribed by the tradesmen, but ordered moderate supplies over the telephone. The grocery boy reported that the kitchen looked like a pigsty, and the general opinion in the village was that the new people weren’t servants at all.

Next day Gatsby called me on the phone.

“Going away?” I inquired.

“No, old sport.”

“I hear you fired all your servants.”

“I wanted somebody who wouldn’t gossip. Daisy comes over quite often—in the afternoons.”

So the whole caravansary had fallen in like a card house at the disapproval in her eyes.

“They’re some people Wolfshiem wanted to do something for. They’re all brothers and sisters. They used to run a small hotel.”

“I see.”

He was calling up at Daisy’s request—would I come to lunch at her house tomorrow? Miss Baker would be there. Half an hour later Daisy herself telephoned and seemed relieved to find that I was coming. Something was up. And yet I couldn’t believe that they would choose this occasion for a scene—especially for the rather harrowing scene that Gatsby had outlined in the garden.

The next day was broiling, almost the last, certainly the warmest, of the summer. As my train emerged from the tunnel into sunlight, only the hot whistles of the National Biscuit Company broke the simmering hush at noon. The straw seats of the car hovered on the edge of combustion; the woman next to me perspired delicately for a while into her white shirtwaist, and then, as her newspaper dampened under her fingers, lapsed despairingly into deep heat with a desolate cry. Her pocketbook slapped to the floor.

“Oh, my!” she gasped.

I picked it up with a weary bend and handed it back to her, holding it at arm’s length and by the extreme tip of the corners to indicate that I had no designs upon it—but everyone near by, including the woman, suspected me just the same.

“Hot!” said the conductor to familiar faces. “Some weather! … Hot! … Hot! … Hot! … Is it hot enough for you? Is it hot? Is it … ?”

My commutation ticket came back to me with a dark stain from his hand. That anyone should care in this heat whose flushed lips he kissed, whose head made damp the pyjama pocket over his heart!

… Through the hall of the Buchanans’ house blew a faint wind, carrying the sound of the telephone bell out to Gatsby and me as we waited at the door.

“The master’s body?” roared the butler into the mouthpiece. “I’m sorry, madame, but we can’t furnish it—it’s far too hot to touch this noon!”

What he really said was: “Yes … Yes … I’ll see.”

He set down the receiver and came toward us, glistening slightly, to take our stiff straw hats.

“Madame expects you in the salon!” he cried, needlessly indicating the direction. In this heat every extra gesture was an affront to the common store of life.

The room, shadowed well with awnings, was dark and cool. Daisy and Jordan lay upon an enormous couch, like silver idols weighing down their own white dresses against the singing breeze of the fans.

“We can’t move,” they said together.

Jordan’s fingers, powdered white over their tan, rested for a moment in mine.

“And Mr. Thomas Buchanan, the athlete?” I inquired.

Simultaneously I heard his voice, gruff, muffled, husky, at the hall telephone.

Gatsby stood in the centre of the crimson carpet and gazed around with fascinated eyes. Daisy watched him and laughed, her sweet, exciting laugh; a tiny gust of powder rose from her bosom into the air.

“The rumour is,” whispered Jordan, “that that’s Tom’s girl on the telephone.”

We were silent. The voice in the hall rose high with annoyance: “Very well, then, I won’t sell you the car at all … I’m under no obligations to you at all … and as for your bothering me about it at lunch time, I won’t stand that at all!”

“Holding down the receiver,” said Daisy cynically.

“No, he’s not,” I assured her. “It’s a bona-fide deal. I happen to know about it.”

Tom flung open the door, blocked out its space for a moment with his thick body, and hurried into the room.

“Mr. Gatsby!” He put out his broad, flat hand with well-concealed dislike. “I’m glad to see you, sir … Nick …”

“Make us a cold drink,” cried Daisy.

As he left the room again she got up and went over to Gatsby and pulled his face down, kissing him on the mouth.

“You know I love you,” she murmured.

“You forget there’s a lady present,” said Jordan.

Daisy looked around doubtfully.

“You kiss Nick too.”

“What a low, vulgar girl!”

“I don’t care!” cried Daisy, and began to clog on the brick fireplace. Then she remembered the heat and sat down guiltily on the couch just as a freshly laundered nurse leading a little girl came into the room.

“Bles-sed pre-cious,” she crooned, holding out her arms. “Come to your own mother that loves you.”

The child, relinquished by the nurse, rushed across the room and rooted shyly into her mother’s dress.

“The bles-sed pre-cious! Did mother get powder on your old yellowy hair? Stand up now, and say—How-de-do.”

Gatsby and I in turn leaned down and took the small reluctant hand. Afterward he kept looking at the child with surprise. I don’t think he had ever really believed in its existence before.

“I got dressed before luncheon,” said the child, turning eagerly to Daisy.

“That’s because your mother wanted to show you off.” Her face bent into the single wrinkle of the small white neck. “You dream, you. You absolute little dream.”

“Yes,” admitted the child calmly. “Aunt Jordan’s got on a white dress too.”

“How do you like mother’s friends?” Daisy turned her around so that she faced Gatsby. “Do you think they’re pretty?”

“Where’s Daddy?”

“She doesn’t look like her father,” explained Daisy. “She looks like me. She’s got my hair and shape of the face.”

Daisy sat back upon the couch. The nurse took a step forward and held out her hand.

“Come, Pammy.”

“Goodbye, sweetheart!”

With a reluctant backward glance the well-disciplined child held to her nurse’s hand and was pulled out the door, just as Tom came back, preceding four gin rickeys that clicked full of ice.

Gatsby took up his drink.

“They certainly look cool,” he said, with visible tension.

We drank in long, greedy swallows.

“I read somewhere that the sun’s getting hotter every year,” said Tom genially. “It seems that pretty soon the earth’s going to fall into the sun—or wait a minute—it’s just the opposite—the sun’s getting colder every year.

“Come outside,” he suggested to Gatsby, “I’d like you to have a look at the place.”

I went with them out to the veranda. On the green Sound, stagnant in the heat, one small sail crawled slowly toward the fresher sea. Gatsby’s eyes followed it momentarily; he raised his hand and pointed across the bay.

“I’m right across from you.”

“So you are.”

Our eyes lifted over the rose-beds and the hot lawn and the weedy refuse of the dog-days alongshore. Slowly the white wings of the boat moved against the blue cool limit of the sky. Ahead lay the scalloped ocean and the abounding blessed isles.

“There’s sport for you,” said Tom, nodding. “I’d like to be out there with him for about an hour.”

We had luncheon in the dining-room, darkened too against the heat, and drank down nervous gaiety with the cold ale.

“What’ll we do with ourselves this afternoon?” cried Daisy, “and the day after that, and the next thirty years?”

“Don’t be morbid,” Jordan said. “Life starts all over again when it gets crisp in the fall.”

“But it’s so hot,” insisted Daisy, on the verge of tears, “and everything’s so confused. Let’s all go to town!”

Her voice struggled on through the heat, beating against it, moulding its senselessness into forms.

“I’ve heard of making a garage out of a stable,” Tom was saying to Gatsby, “but I’m the first man who ever made a stable out of a garage.”

“Who wants to go to town?” demanded Daisy insistently. Gatsby’s eyes floated toward her. “Ah,” she cried, “you look so cool.”

Their eyes met, and they stared together at each other, alone in space. With an effort she glanced down at the table.

“You always look so cool,” she repeated.

She had told him that she loved him, and Tom Buchanan saw. He was astounded. His mouth opened a little, and he looked at Gatsby, and then back at Daisy as if he had just recognized her as someone he knew a long time ago.

“You resemble the advertisement of the man,” she went on innocently. “You know the advertisement of the man—”

“All right,” broke in Tom quickly, “I’m perfectly willing to go to town. Come on—we’re all going to town.”

He got up, his eyes still flashing between Gatsby and his wife. No one moved.

“Come on!” His temper cracked a little. “What’s the matter, anyhow? If we’re going to town, let’s start.”

His hand, trembling with his effort at self-control, bore to his lips the last of his glass of ale. Daisy’s voice got us to our feet and out on to the blazing gravel drive.

“Are we just going to go?” she objected. “Like this? Aren’t we going to let anyone smoke a cigarette first?”

“Everybody smoked all through lunch.”

“Oh, let’s have fun,” she begged him. “It’s too hot to fuss.”

He didn’t answer.

“Have it your own way,” she said. “Come on, Jordan.”

They went upstairs to get ready while we three men stood there shuffling the hot pebbles with our feet. A silver curve of the moon hovered already in the western sky. Gatsby started to speak, changed his mind, but not before Tom wheeled and faced him expectantly.

“Have you got your stables here?” asked Gatsby with an effort.

“About a quarter of a mile down the road.”

“Oh.”

A pause.

“I don’t see the idea of going to town,” broke out Tom savagely. “Women get these notions in their heads—”

“Shall we take anything to drink?” called Daisy from an upper window.

“I’ll get some whisky,” answered Tom. He went inside.

Gatsby turned to me rigidly:

“I can’t say anything in his house, old sport.”

“She’s got an indiscreet voice,” I remarked. “It’s full of—” I hesitated.

“Her voice is full of money,” he said suddenly.

That was it. I’d never understood before. It was full of money—that was the inexhaustible charm that rose and fell in it, the jingle of it, the cymbals’ song of it … High in a white palace the king’s daughter, the golden girl …

Tom came out of the house wrapping a quart bottle in a towel, followed by Daisy and Jordan wearing small tight hats of metallic cloth and carrying light capes over their arms.

“Shall we all go in my car?” suggested Gatsby. He felt the hot, green leather of the seat. “I ought to have left it in the shade.”

“Is it standard shift?” demanded Tom.

“Yes.”

“Well, you take my coupé and let me drive your car to town.”

The suggestion was distasteful to Gatsby.

“I don’t think there’s much gas,” he objected.

“Plenty of gas,” said Tom boisterously. He looked at the gauge. “And if it runs out I can stop at a drugstore. You can buy anything at a drugstore nowadays.”

A pause followed this apparently pointless remark. Daisy looked at Tom frowning, and an indefinable expression, at once definitely unfamiliar and vaguely recognizable, as if I had only heard it described in words, passed over Gatsby’s face.

“Come on, Daisy,” said Tom, pressing her with his hand toward Gatsby’s car. “I’ll take you in this circus wagon.”

He opened the door, but she moved out from the circle of his arm.

“You take Nick and Jordan. We’ll follow you in the coupé.”

She walked close to Gatsby, touching his coat with her hand. Jordan and Tom and I got into the front seat of Gatsby’s car, Tom pushed the unfamiliar gears tentatively, and we shot off into the oppressive heat, leaving them out of sight behind.

“Did you see that?” demanded Tom.

“See what?”

He looked at me keenly, realizing that Jordan and I must have known all along.

“You think I’m pretty dumb, don’t you?” he suggested. “Perhaps I am, but I have a—almost a second sight, sometimes, that tells me what to do. Maybe you don’t believe that, but science—”

He paused. The immediate contingency overtook him, pulled him back from the edge of theoretical abyss.

“I’ve made a small investigation of this fellow,” he continued. “I could have gone deeper if I’d known—”

“Do you mean you’ve been to a medium?” inquired Jordan humorously.

“What?” Confused, he stared at us as we laughed. “A medium?”

“About Gatsby.”

“About Gatsby! No, I haven’t. I said I’d been making a small investigation of his past.”

“And you found he was an Oxford man,” said Jordan helpfully.

“An Oxford man!” He was incredulous. “Like hell he is! He wears a pink suit.”

“Nevertheless he’s an Oxford man.”

“Oxford, New Mexico,” snorted Tom contemptuously, “or something like that.”

“Listen, Tom. If you’re such a snob, why did you invite him to lunch?” demanded Jordan crossly.

“Daisy invited him; she knew him before we were married—God knows where!”

We were all irritable now with the fading ale, and aware of it we drove for a while in silence. Then as Doctor T. J. Eckleburg’s faded eyes came into sight down the road, I remembered Gatsby’s caution about gasoline.

“We’ve got enough to get us to town,” said Tom.

“But there’s a garage right here,” objected Jordan. “I don’t want to get stalled in this baking heat.”

Tom threw on both brakes impatiently, and we slid to an abrupt dusty stop under Wilson’s sign. After a moment the proprietor emerged from the interior of his establishment and gazed hollow-eyed at the car.

“Let’s have some gas!” cried Tom roughly. “What do you think we stopped for—to admire the view?”

“I’m sick,” said Wilson without moving. “Been sick all day.”

“What’s the matter?”

“I’m all run down.”

“Well, shall I help myself?” Tom demanded. “You sounded well enough on the phone.”

With an effort Wilson left the shade and support of the doorway and, breathing hard, unscrewed the cap of the tank. In the sunlight his face was green.

“I didn’t mean to interrupt your lunch,” he said. “But I need money pretty bad, and I was wondering what you were going to do with your old car.”

“How do you like this one?” inquired Tom. “I bought it last week.”

“It’s a nice yellow one,” said Wilson, as he strained at the handle.

“Like to buy it?”

“Big chance,” Wilson smiled faintly. “No, but I could make some money on the other.”

“What do you want money for, all of a sudden?”

“I’ve been here too long. I want to get away. My wife and I want to go West.”

“Your wife does,” exclaimed Tom, startled.

“She’s been talking about it for ten years.” He rested for a moment against the pump, shading his eyes. “And now she’s going whether she wants to or not. I’m going to get her away.”

The coupé flashed by us with a flurry of dust and the flash of a waving hand.

“What do I owe you?” demanded Tom harshly.

“I just got wised up to something funny the last two days,” remarked Wilson. “That’s why I want to get away. That’s why I been bothering you about the car.”

“What do I owe you?”

“Dollar twenty.”

The relentless beating heat was beginning to confuse me and I had a bad moment there before I realized that so far his suspicions hadn’t alighted on Tom. He had discovered that Myrtle had some sort of life apart from him in another world, and the shock had made him physically sick. I stared at him and then at Tom, who had made a parallel discovery less than an hour before—and it occurred to me that there was no difference between men, in intelligence or race, so profound as the difference between the sick and the well. Wilson was so sick that he looked guilty, unforgivably guilty—as if he had just got some poor girl with child.

“I’ll let you have that car,” said Tom. “I’ll send it over tomorrow afternoon.”

That locality was always vaguely disquieting, even in the broad glare of afternoon, and now I turned my head as though I had been warned of something behind. Over the ash-heaps the giant eyes of Doctor T. J. Eckleburg kept their vigil, but I perceived, after a moment, that other eyes were regarding us with peculiar intensity from less than twenty feet away.

In one of the windows over the garage the curtains had been moved aside a little, and Myrtle Wilson was peering down at the car. So engrossed was she that she had no consciousness of being observed, and one emotion after another crept into her face like objects into a slowly developing picture. Her expression was curiously familiar—it was an expression I had often seen on women’s faces, but on Myrtle Wilson’s face it seemed purposeless and inexplicable until I realized that her eyes, wide with jealous terror, were fixed not on Tom, but on Jordan Baker, whom she took to be his wife.

————————————————————————————————————

There is no confusion like the confusion of a simple mind, and as we drove away Tom was feeling the hot whips of panic. His wife and his mistress, until an hour ago secure and inviolate, were slipping precipitately from his control. Instinct made him step on the accelerator with the double purpose of overtaking Daisy and leaving Wilson behind, and we sped along toward Astoria at fifty miles an hour, until, among the spidery girders of the elevated, we came in sight of the easygoing blue coupé.

“Those big movies around Fiftieth Street are cool,” suggested Jordan. “I love New York on summer afternoons when everyone’s away. There’s something very sensuous about it—overripe, as if all sorts of funny fruits were going to fall into your hands.”

The word “sensuous” had the effect of further disquieting Tom, but before he could invent a protest the coupé came to a stop, and Daisy signalled us to draw up alongside.

“Where are we going?” she cried.

“How about the movies?”

“It’s so hot,” she complained. “You go. We’ll ride around and meet you after.” With an effort her wit rose faintly. “We’ll meet you on some corner. I’ll be the man smoking two cigarettes.”

“We can’t argue about it here,” Tom said impatiently, as a truck gave out a cursing whistle behind us. “You follow me to the south side of Central Park, in front of the Plaza.”

Several times he turned his head and looked back for their car, and if the traffic delayed them he slowed up until they came into sight. I think he was afraid they would dart down a side-street and out of his life forever.

But they didn’t. And we all took the less explicable step of engaging the parlour of a suite in the Plaza Hotel.

The prolonged and tumultuous argument that ended by herding us into that room eludes me, though I have a sharp physical memory that, in the course of it, my underwear kept climbing like a damp snake around my legs and intermittent beads of sweat raced cool across my back. The notion originated with Daisy’s suggestion that we hire five bathrooms and take cold baths, and then assumed more tangible form as “a place to have a mint julep.” Each of us said over and over that it was a “crazy idea”—we all talked at once to a baffled clerk and thought, or pretended to think, that we were being very funny …

The room was large and stifling, and, though it was already four o’clock, opening the windows admitted only a gust of hot shrubbery from the Park. Daisy went to the mirror and stood with her back to us, fixing her hair.

“It’s a swell suite,” whispered Jordan respectfully, and everyone laughed.

“Open another window,” commanded Daisy, without turning around.

“There aren’t any more.”

“Well, we’d better telephone for an axe—”

“The thing to do is to forget about the heat,” said Tom impatiently. “You make it ten times worse by crabbing about it.”

He unrolled the bottle of whisky from the towel and put it on the table.

“Why not let her alone, old sport?” remarked Gatsby. “You’re the one that wanted to come to town.”

There was a moment of silence. The telephone book slipped from its nail and splashed to the floor, whereupon Jordan whispered, “Excuse me”—but this time no one laughed.

“I’ll pick it up,” I offered.

“I’ve got it.” Gatsby examined the parted string, muttered “Hum!” in an interested way, and tossed the book on a chair.

“That’s a great expression of yours, isn’t it?” said Tom sharply.

“What is?”

“All this ‘old sport’ business. Where’d you pick that up?”

“Now see here, Tom,” said Daisy, turning around from the mirror, “if you’re going to make personal remarks I won’t stay here a minute. Call up and order some ice for the mint julep.”

As Tom took up the receiver the compressed heat exploded into sound and we were listening to the portentous chords of Mendelssohn’s Wedding March from the ballroom below.

“Imagine marrying anybody in this heat!” cried Jordan dismally.

“Still—I was married in the middle of June,” Daisy remembered. “Louisville in June! Somebody fainted. Who was it fainted, Tom?”

“Biloxi,” he answered shortly.

“A man named Biloxi. ‘Blocks’ Biloxi, and he made boxes—that’s a fact—and he was from Biloxi, Tennessee.”

“They carried him into my house,” appended Jordan, “because we lived just two doors from the church. And he stayed three weeks, until Daddy told him he had to get out. The day after he left Daddy died.” After a moment she added as if she might have sounded irreverent, “There wasn’t any connection.”

“I used to know a Bill Biloxi from Memphis,” I remarked.

“That was his cousin. I knew his whole family history before he left. He gave me an aluminium putter that I use today.”

The music had died down as the ceremony began and now a long cheer floated in at the window, followed by intermittent cries of “Yea—ea—ea!” and finally by a burst of jazz as the dancing began.

“We’re getting old,” said Daisy. “If we were young we’d rise and dance.”

“Remember Biloxi,” Jordan warned her. “Where’d you know him, Tom?”

“Biloxi?” He concentrated with an effort. “I didn’t know him. He was a friend of Daisy’s.”

“He was not,” she denied. “I’d never seen him before. He came down in the private car.”

“Well, he said he knew you. He said he was raised in Louisville. Asa Bird brought him around at the last minute and asked if we had room for him.”

Jordan smiled.

“He was probably bumming his way home. He told me he was president of your class at Yale.”

Tom and I looked at each other blankly.

“Biloxi?”

“First place, we didn’t have any president—”

Gatsby’s foot beat a short, restless tattoo and Tom eyed him suddenly.

“By the way, Mr. Gatsby, I understand you’re an Oxford man.”

“Not exactly.”

“Oh, yes, I understand you went to Oxford.”

“Yes—I went there.”

A pause. Then Tom’s voice, incredulous and insulting:

“You must have gone there about the time Biloxi went to New Haven.”

Another pause. A waiter knocked and came in with crushed mint and ice but the silence was unbroken by his “thank you” and the soft closing of the door. This tremendous detail was to be cleared up at last.

“I told you I went there,” said Gatsby.

“I heard you, but I’d like to know when.”

“It was in nineteen-nineteen, I only stayed five months. That’s why I can’t really call myself an Oxford man.”

Tom glanced around to see if we mirrored his unbelief. But we were all looking at Gatsby.

“It was an opportunity they gave to some of the officers after the armistice,” he continued. “We could go to any of the universities in England or France.”

I wanted to get up and slap him on the back. I had one of those renewals of complete faith in him that I’d experienced before.

Daisy rose, smiling faintly, and went to the table.

“Open the whisky, Tom,” she ordered, “and I’ll make you a mint julep. Then you won’t seem so stupid to yourself … Look at the mint!”

“Wait a minute,” snapped Tom, “I want to ask Mr. Gatsby one more question.”

“Go on,” Gatsby said politely.

“What kind of a row are you trying to cause in my house anyhow?”

They were out in the open at last and Gatsby was content.

“He isn’t causing a row,” Daisy looked desperately from one to the other. “You’re causing a row. Please have a little self-control.”

“Self-control!” repeated Tom incredulously. “I suppose the latest thing is to sit back and let Mr. Nobody from Nowhere make love to your wife. Well, if that’s the idea you can count me out … Nowadays people begin by sneering at family life and family institutions, and next they’ll throw everything overboard and have intermarriage between black and white.”

Flushed with his impassioned gibberish, he saw himself standing alone on the last barrier of civilization.

“We’re all white here,” murmured Jordan.

“I know I’m not very popular. I don’t give big parties. I suppose you’ve got to make your house into a pigsty in order to have any friends—in the modern world.”

Angry as I was, as we all were, I was tempted to laugh whenever he opened his mouth. The transition from libertine to prig was so complete.

“I’ve got something to tell you, old sport—” began Gatsby. But Daisy guessed at his intention.

“Please don’t!” she interrupted helplessly. “Please let’s all go home. Why don’t we all go home?”

“That’s a good idea,” I got up. “Come on, Tom. Nobody wants a drink.”

“I want to know what Mr. Gatsby has to tell me.”

“Your wife doesn’t love you,” said Gatsby. “She’s never loved you. She loves me.”

“You must be crazy!” exclaimed Tom automatically.

Gatsby sprang to his feet, vivid with excitement.

“She never loved you, do you hear?” he cried. “She only married you because I was poor and she was tired of waiting for me. It was a terrible mistake, but in her heart she never loved anyone except me!”

At this point Jordan and I tried to go, but Tom and Gatsby insisted with competitive firmness that we remain—as though neither of them had anything to conceal and it would be a privilege to partake vicariously of their emotions.

“Sit down, Daisy,” Tom’s voice groped unsuccessfully for the paternal note. “What’s been going on? I want to hear all about it.”

“I told you what’s been going on,” said Gatsby. “Going on for five years—and you didn’t know.”

Tom turned to Daisy sharply.

“You’ve been seeing this fellow for five years?”

“Not seeing,” said Gatsby. “No, we couldn’t meet. But both of us loved each other all that time, old sport, and you didn’t know. I used to laugh sometimes”—but there was no laughter in his eyes—“to think that you didn’t know.”

“Oh—that’s all.” Tom tapped his thick fingers together like a clergyman and leaned back in his chair.

“You’re crazy!” he exploded. “I can’t speak about what happened five years ago, because I didn’t know Daisy then—and I’ll be damned if I see how you got within a mile of her unless you brought the groceries to the back door. But all the rest of that’s a God damned lie. Daisy loved me when she married me and she loves me now.”

“No,” said Gatsby, shaking his head.

“She does, though. The trouble is that sometimes she gets foolish ideas in her head and doesn’t know what she’s doing.” He nodded sagely. “And what’s more, I love Daisy too. Once in a while I go off on a spree and make a fool of myself, but I always come back, and in my heart I love her all the time.”

“You’re revolting,” said Daisy. She turned to me, and her voice, dropping an octave lower, filled the room with thrilling scorn: “Do you know why we left Chicago? I’m surprised that they didn’t treat you to the story of that little spree.”

Gatsby walked over and stood beside her.

“Daisy, that’s all over now,” he said earnestly. “It doesn’t matter any more. Just tell him the truth—that you never loved him—and it’s all wiped out forever.”

She looked at him blindly. “Why—how could I love him—possibly?”

“You never loved him.”

She hesitated. Her eyes fell on Jordan and me with a sort of appeal, as though she realized at last what she was doing—and as though she had never, all along, intended doing anything at all. But it was done now. It was too late.

“I never loved him,” she said, with perceptible reluctance.

“Not at Kapiolani?” demanded Tom suddenly.

“No.”

From the ballroom beneath, muffled and suffocating chords were drifting up on hot waves of air.

“Not that day I carried you down from the Punch Bowl to keep your shoes dry?” There was a husky tenderness in his tone … “Daisy?”

“Please don’t.” Her voice was cold, but the rancour was gone from it. She looked at Gatsby. “There, Jay,” she said—but her hand as she tried to light a cigarette was trembling. Suddenly she threw the cigarette and the burning match on the carpet.

“Oh, you want too much!” she cried to Gatsby. “I love you now—isn’t that enough? I can’t help what’s past.” She began to sob helplessly. “I did love him once—but I loved you too.”

Gatsby’s eyes opened and closed.

“You loved me too?” he repeated.

“Even that’s a lie,” said Tom savagely. “She didn’t know you were alive. Why—there’s things between Daisy and me that you’ll never know, things that neither of us can ever forget.”

The words seemed to bite physically into Gatsby.

“I want to speak to Daisy alone,” he insisted. “She’s all excited now—”

“Even alone I can’t say I never loved Tom,” she admitted in a pitiful voice. “It wouldn’t be true.”

“Of course it wouldn’t,” agreed Tom.

She turned to her husband.

“As if it mattered to you,” she said.

“Of course it matters. I’m going to take better care of you from now on.”

“You don’t understand,” said Gatsby, with a touch of panic. “You’re not going to take care of her any more.”

“I’m not?” Tom opened his eyes wide and laughed. He could afford to control himself now. “Why’s that?”

“Daisy’s leaving you.”

“Nonsense.”

“I am, though,” she said with a visible effort.

“She’s not leaving me!” Tom’s words suddenly leaned down over Gatsby. “Certainly not for a common swindler who’d have to steal the ring he put on her finger.”

“I won’t stand this!” cried Daisy. “Oh, please let’s get out.”

“Who are you, anyhow?” broke out Tom. “You’re one of that bunch that hangs around with Meyer Wolfshiem—that much I happen to know. I’ve made a little investigation into your affairs—and I’ll carry it further tomorrow.”

“You can suit yourself about that, old sport,” said Gatsby steadily.

“I found out what your ‘drugstores’ were.” He turned to us and spoke rapidly. “He and this Wolfshiem bought up a lot of side-street drugstores here and in Chicago and sold grain alcohol over the counter. That’s one of his little stunts. I picked him for a bootlegger the first time I saw him, and I wasn’t far wrong.”

“What about it?” said Gatsby politely. “I guess your friend Walter Chase wasn’t too proud to come in on it.”

“And you left him in the lurch, didn’t you? You let him go to jail for a month over in New Jersey. God! You ought to hear Walter on the subject of you.”

“He came to us dead broke. He was very glad to pick up some money, old sport.”

“Don’t you call me ‘old sport’!” cried Tom. Gatsby said nothing. “Walter could have you up on the betting laws too, but Wolfshiem scared him into shutting his mouth.”

That unfamiliar yet recognizable look was back again in Gatsby’s face.

“That drugstore business was just small change,” continued Tom slowly, “but you’ve got something on now that Walter’s afraid to tell me about.”

I glanced at Daisy, who was staring terrified between Gatsby and her husband, and at Jordan, who had begun to balance an invisible but absorbing object on the tip of her chin. Then I turned back to Gatsby—and was startled at his expression. He looked—and this is said in all contempt for the babbled slander of his garden—as if he had “killed a man.” For a moment the set of his face could be described in just that fantastic way.

It passed, and he began to talk excitedly to Daisy, denying everything, defending his name against accusations that had not been made. But with every word she was drawing further and further into herself, so he gave that up, and only the dead dream fought on as the afternoon slipped away, trying to touch what was no longer tangible, struggling unhappily, undespairingly, toward that lost voice across the room.

The voice begged again to go.

“Please, Tom! I can’t stand this any more.”

Her frightened eyes told that whatever intentions, whatever courage she had had, were definitely gone.

“You two start on home, Daisy,” said Tom. “In Mr. Gatsby’s car.”

She looked at Tom, alarmed now, but he insisted with magnanimous scorn.

“Go on. He won’t annoy you. I think he realizes that his presumptuous little flirtation is over.”

They were gone, without a word, snapped out, made accidental, isolated, like ghosts, even from our pity.

After a moment Tom got up and began wrapping the unopened bottle of whisky in the towel.

“Want any of this stuff? Jordan? … Nick?”

I didn’t answer.

“Nick?” He asked again.

“What?”

“Want any?”

“No … I just remembered that today’s my birthday.”

I was thirty. Before me stretched the portentous, menacing road of a new decade.

It was seven o’clock when we got into the coupé with him and started for Long Island. Tom talked incessantly, exulting and laughing, but his voice was as remote from Jordan and me as the foreign clamour on the sidewalk or the tumult of the elevated overhead. Human sympathy has its limits, and we were content to let all their tragic arguments fade with the city lights behind. Thirty—the promise of a decade of loneliness, a thinning list of single men to know, a thinning briefcase of enthusiasm, thinning hair. But there was Jordan beside me, who, unlike Daisy, was too wise ever to carry well-forgotten dreams from age to age. As we passed over the dark bridge her wan face fell lazily against my coat’s shoulder and the formidable stroke of thirty died away with the reassuring pressure of her hand.

So we drove on toward death through the cooling twilight.

————————————————————————————————————

The young Greek, Michaelis, who ran the coffee joint beside the ash-heaps was the principal witness at the inquest. He had slept through the heat until after five, when he strolled over to the garage, and found George Wilson sick in his office—really sick, pale as his own pale hair and shaking all over. Michaelis advised him to go to bed, but Wilson refused, saying that he’d miss a lot of business if he did. While his neighbour was trying to persuade him a violent racket broke out overhead.

“I’ve got my wife locked in up there,” explained Wilson calmly. “She’s going to stay there till the day after tomorrow, and then we’re going to move away.”

Michaelis was astonished; they had been neighbours for four years, and Wilson had never seemed faintly capable of such a statement. Generally he was one of these worn-out men: when he wasn’t working, he sat on a chair in the doorway and stared at the people and the cars that passed along the road. When anyone spoke to him he invariably laughed in an agreeable, colourless way. He was his wife’s man and not his own.

So naturally Michaelis tried to find out what had happened, but Wilson wouldn’t say a word—instead he began to throw curious, suspicious glances at his visitor and ask him what he’d been doing at certain times on certain days. Just as the latter was getting uneasy, some workmen came past the door bound for his restaurant, and Michaelis took the opportunity to get away, intending to come back later. But he didn’t. He supposed he forgot to, that’s all. When he came outside again, a little after seven, he was reminded of the conversation because he heard Mrs. Wilson’s voice, loud and scolding, downstairs in the garage.

“Beat me!” he heard her cry. “Throw me down and beat me, you dirty little coward!”

A moment later she rushed out into the dusk, waving her hands and shouting—before he could move from his door the business was over.

The “death car” as the newspapers called it, didn’t stop; it came out of the gathering darkness, wavered tragically for a moment, and then disappeared around the next bend. Mavro Michaelis wasn’t even sure of its colour—he told the first policeman that it was light green. The other car, the one going toward New York, came to rest a hundred yards beyond, and its driver hurried back to where Myrtle Wilson, her life violently extinguished, knelt in the road and mingled her thick dark blood with the dust.

Michaelis and this man reached her first, but when they had torn open her shirtwaist, still damp with perspiration, they saw that her left breast was swinging loose like a flap, and there was no need to listen for the heart beneath. The mouth was wide open and ripped a little at the corners, as though she had choked a little in giving up the tremendous vitality she had stored so long.

————————————————————————————————————

We saw the three or four automobiles and the crowd when we were still some distance away.

“Wreck!” said Tom. “That’s good. Wilson’ll have a little business at last.”

He slowed down, but still without any intention of stopping, until, as we came nearer, the hushed, intent faces of the people at the garage door made him automatically put on the brakes.

“We’ll take a look,” he said doubtfully, “just a look.”

I became aware now of a hollow, wailing sound which issued incessantly from the garage, a sound which as we got out of the coupé and walked toward the door resolved itself into the words “Oh, my God!” uttered over and over in a gasping moan.

“There’s some bad trouble here,” said Tom excitedly.

He reached up on tiptoes and peered over a circle of heads into the garage, which was lit only by a yellow light in a swinging metal basket overhead. Then he made a harsh sound in his throat, and with a violent thrusting movement of his powerful arms pushed his way through.

The circle closed up again with a running murmur of expostulation; it was a minute before I could see anything at all. Then new arrivals deranged the line, and Jordan and I were pushed suddenly inside.

Myrtle Wilson’s body, wrapped in a blanket, and then in another blanket, as though she suffered from a chill in the hot night, lay on a worktable by the wall, and Tom, with his back to us, was bending over it, motionless. Next to him stood a motorcycle policeman taking down names with much sweat and correction in a little book. At first I couldn’t find the source of the high, groaning words that echoed clamorously through the bare garage—then I saw Wilson standing on the raised threshold of his office, swaying back and forth and holding to the doorposts with both hands. Some man was talking to him in a low voice and attempting, from time to time, to lay a hand on his shoulder, but Wilson neither heard nor saw. His eyes would drop slowly from the swinging light to the laden table by the wall, and then jerk back to the light again, and he gave out incessantly his high, horrible call:

“Oh, my Ga-od! Oh, my Ga-od! Oh, Ga-od! Oh, my Ga-od!”

Presently Tom lifted his head with a jerk and, after staring around the garage with glazed eyes, addressed a mumbled incoherent remark to the policeman.

“M-a-v—” the policeman was saying, “—o—”

“No, r—” corrected the man, “M-a-v-r-o—”

“Listen to me!” muttered Tom fiercely.

“r—” said the policeman, “o—”

“g—”

“g—” He looked up as Tom’s broad hand fell sharply on his shoulder. “What you want, fella?”

“What happened?—that’s what I want to know.”

“Auto hit her. Ins’antly killed.”

“Instantly killed,” repeated Tom, staring.

“She ran out ina road. Son-of-a-bitch didn’t even stopus car.”

“There was two cars,” said Michaelis, “one comin’, one goin’, see?”

“Going where?” asked the policeman keenly.

“One goin’ each way. Well, she”—his hand rose toward the blankets but stopped halfway and fell to his side—“she ran out there an’ the one comin’ from N’York knock right into her, goin’ thirty or forty miles an hour.”

“What’s the name of this place here?” demanded the officer.

“Hasn’t got any name.”

A pale well-dressed negro stepped near.

“It was a yellow car,” he said, “big yellow car. New.”

“See the accident?” asked the policeman.

“No, but the car passed me down the road, going faster’n forty. Going fifty, sixty.”

“Come here and let’s have your name. Look out now. I want to get his name.”

Some words of this conversation must have reached Wilson, swaying in the office door, for suddenly a new theme found voice among his grasping cries:

“You don’t have to tell me what kind of car it was! I know what kind of car it was!”

Watching Tom, I saw the wad of muscle back of his shoulder tighten under his coat. He walked quickly over to Wilson and, standing in front of him, seized him firmly by the upper arms.

“You’ve got to pull yourself together,” he said with soothing gruffness.

Wilson’s eyes fell upon Tom; he started up on his tiptoes and then would have collapsed to his knees had not Tom held him upright.

“Listen,” said Tom, shaking him a little. “I just got here a minute ago, from New York. I was bringing you that coupé we’ve been talking about. That yellow car I was driving this afternoon wasn’t mine—do you hear? I haven’t seen it all afternoon.”

Only the negro and I were near enough to hear what he said, but the policeman caught something in the tone and looked over with truculent eyes.

“What’s all that?” he demanded.

“I’m a friend of his.” Tom turned his head but kept his hands firm on Wilson’s body. “He says he knows the car that did it … It was a yellow car.”

Some dim impulse moved the policeman to look suspiciously at Tom.

“And what colour’s your car?”

“It’s a blue car, a coupé.”

“We’ve come straight from New York,” I said.

Someone who had been driving a little behind us confirmed this, and the policeman turned away.

“Now, if you’ll let me have that name again correct—”

Picking up Wilson like a doll, Tom carried him into the office, set him down in a chair, and came back.

“If somebody’ll come here and sit with him,” he snapped authoritatively. He watched while the two men standing closest glanced at each other and went unwillingly into the room. Then Tom shut the door on them and came down the single step, his eyes avoiding the table. As he passed close to me he whispered: “Let’s get out.”

Self-consciously, with his authoritative arms breaking the way, we pushed through the still gathering crowd, passing a hurried doctor, case in hand, who had been sent for in wild hope half an hour ago.

Tom drove slowly until we were beyond the bend—then his foot came down hard, and the coupé raced along through the night. In a little while I heard a low husky sob, and saw that the tears were overflowing down his face.

“The God damned coward!” he whimpered. “He didn’t even stop his car.”

————————————————————————————————————

The Buchanans’ house floated suddenly toward us through the dark rustling trees. Tom stopped beside the porch and looked up at the second floor, where two windows bloomed with light among the vines.

“Daisy’s home,” he said. As we got out of the car he glanced at me and frowned slightly.

“I ought to have dropped you in West Egg, Nick. There’s nothing we can do tonight.”

A change had come over him, and he spoke gravely, and with decision. As we walked across the moonlight gravel to the porch he disposed of the situation in a few brisk phrases.

“I’ll telephone for a taxi to take you home, and while you’re waiting you and Jordan better go in the kitchen and have them get you some supper—if you want any.” He opened the door. “Come in.”

“No, thanks. But I’d be glad if you’d order me the taxi. I’ll wait outside.”

Jordan put her hand on my arm.

“Won’t you come in, Nick?”

“No, thanks.”

I was feeling a little sick and I wanted to be alone. But Jordan lingered for a moment more.

“It’s only half-past nine,” she said.

I’d be damned if I’d go in; I’d had enough of all of them for one day, and suddenly that included Jordan too. She must have seen something of this in my expression, for she turned abruptly away and ran up the porch steps into the house. I sat down for a few minutes with my head in my hands, until I heard the phone taken up inside and the butler’s voice calling a taxi. Then I walked slowly down the drive away from the house, intending to wait by the gate.

I hadn’t gone twenty yards when I heard my name and Gatsby stepped from between two bushes into the path. I must have felt pretty weird by that time, because I could think of nothing except the luminosity of his pink suit under the moon.

“What are you doing?” I inquired.

“Just standing here, old sport.”

Somehow, that seemed a despicable occupation. For all I knew he was going to rob the house in a moment; I wouldn’t have been surprised to see sinister faces, the faces of “Wolfshiem’s people,” behind him in the dark shrubbery.

“Did you see any trouble on the road?” he asked after a minute.

“Yes.”

He hesitated.

“Was she killed?”

“Yes.”

“I thought so; I told Daisy I thought so. It’s better that the shock should all come at once. She stood it pretty well.”

He spoke as if Daisy’s reaction was the only thing that mattered.

“I got to West Egg by a side road,” he went on, “and left the car in my garage. I don’t think anybody saw us, but of course I can’t be sure.”

I disliked him so much by this time that I didn’t find it necessary to tell him he was wrong.

“Who was the woman?” he inquired.

“Her name was Wilson. Her husband owns the garage. How the devil did it happen?”

“Well, I tried to swing the wheel—” He broke off, and suddenly I guessed at the truth.

“Was Daisy driving?”

“Yes,” he said after a moment, “but of course I’ll say I was. You see, when we left New York she was very nervous and she thought it would steady her to drive—and this woman rushed out at us just as we were passing a car coming the other way. It all happened in a minute, but it seemed to me that she wanted to speak to us, thought we were somebody she knew. Well, first Daisy turned away from the woman toward the other car, and then she lost her nerve and turned back. The second my hand reached the wheel I felt the shock—it must have killed her instantly.”

“It ripped her open—”

“Don’t tell me, old sport.” He winced. “Anyhow—Daisy stepped on it. I tried to make her stop, but she couldn’t, so I pulled on the emergency brake. Then she fell over into my lap and I drove on.

“She’ll be all right tomorrow,” he said presently. “I’m just going to wait here and see if he tries to bother her about that unpleasantness this afternoon. She’s locked herself into her room, and if he tries any brutality she’s going to turn the light out and on again.”

“He won’t touch her,” I said. “He’s not thinking about her.”

“I don’t trust him, old sport.”

“How long are you going to wait?”

“All night, if necessary. Anyhow, till they all go to bed.”

A new point of view occurred to me. Suppose Tom found out that Daisy had been driving. He might think he saw a connection in it—he might think anything. I looked at the house; there were two or three bright windows downstairs and the pink glow from Daisy’s room on the ground floor.

“You wait here,” I said. “I’ll see if there’s any sign of a commotion.”

I walked back along the border of the lawn, traversed the gravel softly, and tiptoed up the veranda steps. The drawing-room curtains were open, and I saw that the room was empty. Crossing the porch where we had dined that June night three months before, I came to a small rectangle of light which I guessed was the pantry window. The blind was drawn, but I found a rift at the sill.

Daisy and Tom were sitting opposite each other at the kitchen table, with a plate of cold fried chicken between them, and two bottles of ale. He was talking intently across the table at her, and in his earnestness his hand had fallen upon and covered her own. Once in a while she looked up at him and nodded in agreement.

They weren’t happy, and neither of them had touched the chicken or the ale—and yet they weren’t unhappy either. There was an unmistakable air of natural intimacy about the picture, and anybody would have said that they were conspiring together.

As I tiptoed from the porch I heard my taxi feeling its way along the dark road toward the house. Gatsby was waiting where I had left him in the drive.

“Is it all quiet up there?” he asked anxiously.

“Yes, it’s all quiet.” I hesitated. “You’d better come home and get some sleep.”

He shook his head.

“I want to wait here till Daisy goes to bed. Good night, old sport.”

He put his hands in his coat pockets and turned back eagerly to his scrutiny of the house, as though my presence marred the sacredness of the vigil. So I walked away and left him standing there in the moonlight—watching over nothing.$kitap$, 3506) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 7, $kitap$Chapter VIII$kitap$, $kitap$I couldn’t sleep all night; a foghorn was groaning incessantly on the Sound, and I tossed half-sick between grotesque reality and savage, frightening dreams. Toward dawn I heard a taxi go up Gatsby’s drive, and immediately I jumped out of bed and began to dress—I felt that I had something to tell him, something to warn him about, and morning would be too late.

Crossing his lawn, I saw that his front door was still open and he was leaning against a table in the hall, heavy with dejection or sleep.

“Nothing happened,” he said wanly. “I waited, and about four o’clock she came to the window and stood there for a minute and then turned out the light.”

His house had never seemed so enormous to me as it did that night when we hunted through the great rooms for cigarettes. We pushed aside curtains that were like pavilions, and felt over innumerable feet of dark wall for electric light switches—once I tumbled with a sort of splash upon the keys of a ghostly piano. There was an inexplicable amount of dust everywhere, and the rooms were musty, as though they hadn’t been aired for many days. I found the humidor on an unfamiliar table, with two stale, dry cigarettes inside. Throwing open the French windows of the drawing-room, we sat smoking out into the darkness.

“You ought to go away,” I said. “It’s pretty certain they’ll trace your car.”

“Go away now, old sport?”

“Go to Atlantic City for a week, or up to Montreal.”

He wouldn’t consider it. He couldn’t possibly leave Daisy until he knew what she was going to do. He was clutching at some last hope and I couldn’t bear to shake him free.

It was this night that he told me the strange story of his youth with Dan Cody—told it to me because “Jay Gatsby” had broken up like glass against Tom’s hard malice, and the long secret extravaganza was played out. I think that he would have acknowledged anything now, without reserve, but he wanted to talk about Daisy.

She was the first “nice” girl he had ever known. In various unrevealed capacities he had come in contact with such people, but always with indiscernible barbed wire between. He found her excitingly desirable. He went to her house, at first with other officers from Camp Taylor, then alone. It amazed him—he had never been in such a beautiful house before. But what gave it an air of breathless intensity, was that Daisy lived there—it was as casual a thing to her as his tent out at camp was to him. There was a ripe mystery about it, a hint of bedrooms upstairs more beautiful and cool than other bedrooms, of gay and radiant activities taking place through its corridors, and of romances that were not musty and laid away already in lavender but fresh and breathing and redolent of this year’s shining motorcars and of dances whose flowers were scarcely withered. It excited him, too, that many men had already loved Daisy—it increased her value in his eyes. He felt their presence all about the house, pervading the air with the shades and echoes of still vibrant emotions.

But he knew that he was in Daisy’s house by a colossal accident. However glorious might be his future as Jay Gatsby, he was at present a penniless young man without a past, and at any moment the invisible cloak of his uniform might slip from his shoulders. So he made the most of his time. He took what he could get, ravenously and unscrupulously—eventually he took Daisy one still October night, took her because he had no real right to touch her hand.

He might have despised himself, for he had certainly taken her under false pretences. I don’t mean that he had traded on his phantom millions, but he had deliberately given Daisy a sense of security; he let her believe that he was a person from much the same strata as herself—that he was fully able to take care of her. As a matter of fact, he had no such facilities—he had no comfortable family standing behind him, and he was liable at the whim of an impersonal government to be blown anywhere about the world.

But he didn’t despise himself and it didn’t turn out as he had imagined. He had intended, probably, to take what he could and go—but now he found that he had committed himself to the following of a grail. He knew that Daisy was extraordinary, but he didn’t realize just how extraordinary a “nice” girl could be. She vanished into her rich house, into her rich, full life, leaving Gatsby—nothing. He felt married to her, that was all.

When they met again, two days later, it was Gatsby who was breathless, who was, somehow, betrayed. Her porch was bright with the bought luxury of star-shine; the wicker of the settee squeaked fashionably as she turned toward him and he kissed her curious and lovely mouth. She had caught a cold, and it made her voice huskier and more charming than ever, and Gatsby was overwhelmingly aware of the youth and mystery that wealth imprisons and preserves, of the freshness of many clothes, and of Daisy, gleaming like silver, safe and proud above the hot struggles of the poor.

————————————————————————————————————

“I can’t describe to you how surprised I was to find out I loved her, old sport. I even hoped for a while that she’d throw me over, but she didn’t, because she was in love with me too. She thought I knew a lot because I knew different things from her … Well, there I was, way off my ambitions, getting deeper in love every minute, and all of a sudden I didn’t care. What was the use of doing great things if I could have a better time telling her what I was going to do?”

On the last afternoon before he went abroad, he sat with Daisy in his arms for a long, silent time. It was a cold fall day, with fire in the room and her cheeks flushed. Now and then she moved and he changed his arm a little, and once he kissed her dark shining hair. The afternoon had made them tranquil for a while, as if to give them a deep memory for the long parting the next day promised. They had never been closer in their month of love, nor communicated more profoundly one with another, than when she brushed silent lips against his coat’s shoulder or when he touched the end of her fingers, gently, as though she were asleep.

————————————————————————————————————

He did extraordinarily well in the war. He was a captain before he went to the front, and following the Argonne battles he got his majority and the command of the divisional machine-guns. After the armistice he tried frantically to get home, but some complication or misunderstanding sent him to Oxford instead. He was worried now—there was a quality of nervous despair in Daisy’s letters. She didn’t see why he couldn’t come. She was feeling the pressure of the world outside, and she wanted to see him and feel his presence beside her and be reassured that she was doing the right thing after all.

For Daisy was young and her artificial world was redolent of orchids and pleasant, cheerful snobbery and orchestras which set the rhythm of the year, summing up the sadness and suggestiveness of life in new tunes. All night the saxophones wailed the hopeless comment of the “Beale Street Blues” while a hundred pairs of golden and silver slippers shuffled the shining dust. At the grey tea hour there were always rooms that throbbed incessantly with this low, sweet fever, while fresh faces drifted here and there like rose petals blown by the sad horns around the floor.

Through this twilight universe Daisy began to move again with the season; suddenly she was again keeping half a dozen dates a day with half a dozen men, and drowsing asleep at dawn with the beads and chiffon of an evening-dress tangled among dying orchids on the floor beside her bed. And all the time something within her was crying for a decision. She wanted her life shaped now, immediately—and the decision must be made by some force—of love, of money, of unquestionable practicality—that was close at hand.

That force took shape in the middle of spring with the arrival of Tom Buchanan. There was a wholesome bulkiness about his person and his position, and Daisy was flattered. Doubtless there was a certain struggle and a certain relief. The letter reached Gatsby while he was still at Oxford.

————————————————————————————————————

It was dawn now on Long Island and we went about opening the rest of the windows downstairs, filling the house with grey-turning, gold-turning light. The shadow of a tree fell abruptly across the dew and ghostly birds began to sing among the blue leaves. There was a slow, pleasant movement in the air, scarcely a wind, promising a cool, lovely day.

“I don’t think she ever loved him.” Gatsby turned around from a window and looked at me challengingly. “You must remember, old sport, she was very excited this afternoon. He told her those things in a way that frightened her—that made it look as if I was some kind of cheap sharper. And the result was she hardly knew what she was saying.”

He sat down gloomily.

“Of course she might have loved him just for a minute, when they were first married—and loved me more even then, do you see?”

Suddenly he came out with a curious remark.

“In any case,” he said, “it was just personal.”

What could you make of that, except to suspect some intensity in his conception of the affair that couldn’t be measured?

He came back from France when Tom and Daisy were still on their wedding trip, and made a miserable but irresistible journey to Louisville on the last of his army pay. He stayed there a week, walking the streets where their footsteps had clicked together through the November night and revisiting the out-of-the-way places to which they had driven in her white car. Just as Daisy’s house had always seemed to him more mysterious and gay than other houses, so his idea of the city itself, even though she was gone from it, was pervaded with a melancholy beauty.

He left feeling that if he had searched harder, he might have found her—that he was leaving her behind. The day-coach—he was penniless now—was hot. He went out to the open vestibule and sat down on a folding-chair, and the station slid away and the backs of unfamiliar buildings moved by. Then out into the spring fields, where a yellow trolley raced them for a minute with people in it who might once have seen the pale magic of her face along the casual street.

The track curved and now it was going away from the sun, which, as it sank lower, seemed to spread itself in benediction over the vanishing city where she had drawn her breath. He stretched out his hand desperately as if to snatch only a wisp of air, to save a fragment of the spot that she had made lovely for him. But it was all going by too fast now for his blurred eyes and he knew that he had lost that part of it, the freshest and the best, forever.

It was nine o’clock when we finished breakfast and went out on the porch. The night had made a sharp difference in the weather and there was an autumn flavour in the air. The gardener, the last one of Gatsby’s former servants, came to the foot of the steps.

“I’m going to drain the pool today, Mr. Gatsby. Leaves’ll start falling pretty soon, and then there’s always trouble with the pipes.”

“Don’t do it today,” Gatsby answered. He turned to me apologetically. “You know, old sport, I’ve never used that pool all summer?”

I looked at my watch and stood up.

“Twelve minutes to my train.”

I didn’t want to go to the city. I wasn’t worth a decent stroke of work, but it was more than that—I didn’t want to leave Gatsby. I missed that train, and then another, before I could get myself away.

“I’ll call you up,” I said finally.

“Do, old sport.”

“I’ll call you about noon.”

We walked slowly down the steps.

“I suppose Daisy’ll call too.” He looked at me anxiously, as if he hoped I’d corroborate this.

“I suppose so.”

“Well, goodbye.”

We shook hands and I started away. Just before I reached the hedge I remembered something and turned around.

“They’re a rotten crowd,” I shouted across the lawn. “You’re worth the whole damn bunch put together.”

I’ve always been glad I said that. It was the only compliment I ever gave him, because I disapproved of him from beginning to end. First he nodded politely, and then his face broke into that radiant and understanding smile, as if we’d been in ecstatic cahoots on that fact all the time. His gorgeous pink rag of a suit made a bright spot of colour against the white steps, and I thought of the night when I first came to his ancestral home, three months before. The lawn and drive had been crowded with the faces of those who guessed at his corruption—and he had stood on those steps, concealing his incorruptible dream, as he waved them goodbye.

I thanked him for his hospitality. We were always thanking him for that—I and the others.

“Goodbye,” I called. “I enjoyed breakfast, Gatsby.”

————————————————————————————————————

Up in the city, I tried for a while to list the quotations on an interminable amount of stock, then I fell asleep in my swivel-chair. Just before noon the phone woke me, and I started up with sweat breaking out on my forehead. It was Jordan Baker; she often called me up at this hour because the uncertainty of her own movements between hotels and clubs and private houses made her hard to find in any other way. Usually her voice came over the wire as something fresh and cool, as if a divot from a green golf-links had come sailing in at the office window, but this morning it seemed harsh and dry.

“I’ve left Daisy’s house,” she said. “I’m at Hempstead, and I’m going down to Southampton this afternoon.”

Probably it had been tactful to leave Daisy’s house, but the act annoyed me, and her next remark made me rigid.

“You weren’t so nice to me last night.”

“How could it have mattered then?”

Silence for a moment. Then:

“However—I want to see you.”

“I want to see you, too.”

“Suppose I don’t go to Southampton, and come into town this afternoon?”

“No—I don’t think this afternoon.”

“Very well.”

“It’s impossible this afternoon. Various—”

We talked like that for a while, and then abruptly we weren’t talking any longer. I don’t know which of us hung up with a sharp click, but I know I didn’t care. I couldn’t have talked to her across a tea-table that day if I never talked to her again in this world.

I called Gatsby’s house a few minutes later, but the line was busy. I tried four times; finally an exasperated central told me the wire was being kept open for long distance from Detroit. Taking out my timetable, I drew a small circle around the three-fifty train. Then I leaned back in my chair and tried to think. It was just noon.

————————————————————————————————————

When I passed the ash-heaps on the train that morning I had crossed deliberately to the other side of the car. I supposed there’d be a curious crowd around there all day with little boys searching for dark spots in the dust, and some garrulous man telling over and over what had happened, until it became less and less real even to him and he could tell it no longer, and Myrtle Wilson’s tragic achievement was forgotten. Now I want to go back a little and tell what happened at the garage after we left there the night before.

They had difficulty in locating the sister, Catherine. She must have broken her rule against drinking that night, for when she arrived she was stupid with liquor and unable to understand that the ambulance had already gone to Flushing. When they convinced her of this, she immediately fainted, as if that was the intolerable part of the affair. Someone, kind or curious, took her in his car and drove her in the wake of her sister’s body.

Until long after midnight a changing crowd lapped up against the front of the garage, while George Wilson rocked himself back and forth on the couch inside. For a while the door of the office was open, and everyone who came into the garage glanced irresistibly through it. Finally someone said it was a shame, and closed the door. Michaelis and several other men were with him; first, four or five men, later two or three men. Still later Michaelis had to ask the last stranger to wait there fifteen minutes longer, while he went back to his own place and made a pot of coffee. After that, he stayed there alone with Wilson until dawn.

About three o’clock the quality of Wilson’s incoherent muttering changed—he grew quieter and began to talk about the yellow car. He announced that he had a way of finding out whom the yellow car belonged to, and then he blurted out that a couple of months ago his wife had come from the city with her face bruised and her nose swollen.

But when he heard himself say this, he flinched and began to cry “Oh, my God!” again in his groaning voice. Michaelis made a clumsy attempt to distract him.

“How long have you been married, George? Come on there, try and sit still a minute, and answer my question. How long have you been married?”

“Twelve years.”

“Ever had any children? Come on, George, sit still—I asked you a question. Did you ever have any children?”

The hard brown beetles kept thudding against the dull light, and whenever Michaelis heard a car go tearing along the road outside it sounded to him like the car that hadn’t stopped a few hours before. He didn’t like to go into the garage, because the work bench was stained where the body had been lying, so he moved uncomfortably around the office—he knew every object in it before morning—and from time to time sat down beside Wilson trying to keep him more quiet.

“Have you got a church you go to sometimes, George? Maybe even if you haven’t been there for a long time? Maybe I could call up the church and get a priest to come over and he could talk to you, see?”

“Don’t belong to any.”

“You ought to have a church, George, for times like this. You must have gone to church once. Didn’t you get married in a church? Listen, George, listen to me. Didn’t you get married in a church?”

“That was a long time ago.”

The effort of answering broke the rhythm of his rocking—for a moment he was silent. Then the same half-knowing, half-bewildered look came back into his faded eyes.

“Look in the drawer there,” he said, pointing at the desk.

“Which drawer?”

“That drawer—that one.”

Michaelis opened the drawer nearest his hand. There was nothing in it but a small, expensive dog-leash, made of leather and braided silver. It was apparently new.

“This?” he inquired, holding it up.

Wilson stared and nodded.

“I found it yesterday afternoon. She tried to tell me about it, but I knew it was something funny.”

“You mean your wife bought it?”

“She had it wrapped in tissue paper on her bureau.”

Michaelis didn’t see anything odd in that, and he gave Wilson a dozen reasons why his wife might have bought the dog-leash. But conceivably Wilson had heard some of these same explanations before, from Myrtle, because he began saying “Oh, my God!” again in a whisper—his comforter left several explanations in the air.

“Then he killed her,” said Wilson. His mouth dropped open suddenly.

“Who did?”

“I have a way of finding out.”

“You’re morbid, George,” said his friend. “This has been a strain to you and you don’t know what you’re saying. You’d better try and sit quiet till morning.”

“He murdered her.”

“It was an accident, George.”

Wilson shook his head. His eyes narrowed and his mouth widened slightly with the ghost of a superior “Hm!”

“I know,” he said definitely. “I’m one of these trusting fellas and I don’t think any harm to nobody, but when I get to know a thing I know it. It was the man in that car. She ran out to speak to him and he wouldn’t stop.”

Michaelis had seen this too, but it hadn’t occurred to him that there was any special significance in it. He believed that Mrs. Wilson had been running away from her husband, rather than trying to stop any particular car.

“How could she of been like that?”

“She’s a deep one,” said Wilson, as if that answered the question. “Ah-h-h—”

He began to rock again, and Michaelis stood twisting the leash in his hand.

“Maybe you got some friend that I could telephone for, George?”

This was a forlorn hope—he was almost sure that Wilson had no friend: there was not enough of him for his wife. He was glad a little later when he noticed a change in the room, a blue quickening by the window, and realized that dawn wasn’t far off. About five o’clock it was blue enough outside to snap off the light.

Wilson’s glazed eyes turned out to the ash-heaps, where small grey clouds took on fantastic shapes and scurried here and there in the faint dawn wind.

“I spoke to her,” he muttered, after a long silence. “I told her she might fool me but she couldn’t fool God. I took her to the window”—with an effort he got up and walked to the rear window and leaned with his face pressed against it—“and I said ‘God knows what you’ve been doing, everything you’ve been doing. You may fool me, but you can’t fool God!’ ”

Standing behind him, Michaelis saw with a shock that he was looking at the eyes of Doctor T. J. Eckleburg, which had just emerged, pale and enormous, from the dissolving night.

“God sees everything,” repeated Wilson.

“That’s an advertisement,” Michaelis assured him. Something made him turn away from the window and look back into the room. But Wilson stood there a long time, his face close to the window pane, nodding into the twilight.

————————————————————————————————————

By six o’clock Michaelis was worn out, and grateful for the sound of a car stopping outside. It was one of the watchers of the night before who had promised to come back, so he cooked breakfast for three, which he and the other man ate together. Wilson was quieter now, and Michaelis went home to sleep; when he awoke four hours later and hurried back to the garage, Wilson was gone.

His movements—he was on foot all the time—were afterward traced to Port Roosevelt and then to Gad’s Hill, where he bought a sandwich that he didn’t eat, and a cup of coffee. He must have been tired and walking slowly, for he didn’t reach Gad’s Hill until noon. Thus far there was no difficulty in accounting for his time—there were boys who had seen a man “acting sort of crazy,” and motorists at whom he stared oddly from the side of the road. Then for three hours he disappeared from view. The police, on the strength of what he said to Michaelis, that he “had a way of finding out,” supposed that he spent that time going from garage to garage thereabout, inquiring for a yellow car. On the other hand, no garage man who had seen him ever came forward, and perhaps he had an easier, surer way of finding out what he wanted to know. By half-past two he was in West Egg, where he asked someone the way to Gatsby’s house. So by that time he knew Gatsby’s name.

————————————————————————————————————

At two o’clock Gatsby put on his bathing-suit and left word with the butler that if anyone phoned word was to be brought to him at the pool. He stopped at the garage for a pneumatic mattress that had amused his guests during the summer, and the chauffeur helped him to pump it up. Then he gave instructions that the open car wasn’t to be taken out under any circumstances—and this was strange, because the front right fender needed repair.

Gatsby shouldered the mattress and started for the pool. Once he stopped and shifted it a little, and the chauffeur asked him if he needed help, but he shook his head and in a moment disappeared among the yellowing trees.

No telephone message arrived, but the butler went without his sleep and waited for it until four o’clock—until long after there was anyone to give it to if it came. I have an idea that Gatsby himself didn’t believe it would come, and perhaps he no longer cared. If that was true he must have felt that he had lost the old warm world, paid a high price for living too long with a single dream. He must have looked up at an unfamiliar sky through frightening leaves and shivered as he found what a grotesque thing a rose is and how raw the sunlight was upon the scarcely created grass. A new world, material without being real, where poor ghosts, breathing dreams like air, drifted fortuitously about … like that ashen, fantastic figure gliding toward him through the amorphous trees.

The chauffeur—he was one of Wolfshiem’s protégés—heard the shots—afterwards he could only say that he hadn’t thought anything much about them. I drove from the station directly to Gatsby’s house and my rushing anxiously up the front steps was the first thing that alarmed anyone. But they knew then, I firmly believe. With scarcely a word said, four of us, the chauffeur, butler, gardener, and I hurried down to the pool.

There was a faint, barely perceptible movement of the water as the fresh flow from one end urged its way toward the drain at the other. With little ripples that were hardly the shadows of waves, the laden mattress moved irregularly down the pool. A small gust of wind that scarcely corrugated the surface was enough to disturb its accidental course with its accidental burden. The touch of a cluster of leaves revolved it slowly, tracing, like the leg of transit, a thin red circle in the water.

It was after we started with Gatsby toward the house that the gardener saw Wilson’s body a little way off in the grass, and the holocaust was complete.$kitap$, 1812) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('gatsby', 'en', 8, $kitap$Chapter IX$kitap$, $kitap$After two years I remember the rest of that day, and that night and the next day, only as an endless drill of police and photographers and newspaper men in and out of Gatsby’s front door. A rope stretched across the main gate and a policeman by it kept out the curious, but little boys soon discovered that they could enter through my yard, and there were always a few of them clustered open-mouthed about the pool. Someone with a positive manner, perhaps a detective, used the expression “madman” as he bent over Wilson’s body that afternoon, and the adventitious authority of his voice set the key for the newspaper reports next morning.

Most of those reports were a nightmare—grotesque, circumstantial, eager, and untrue. When Michaelis’s testimony at the inquest brought to light Wilson’s suspicions of his wife I thought the whole tale would shortly be served up in racy pasquinade—but Catherine, who might have said anything, didn’t say a word. She showed a surprising amount of character about it too—looked at the coroner with determined eyes under that corrected brow of hers, and swore that her sister had never seen Gatsby, that her sister was completely happy with her husband, that her sister had been into no mischief whatever. She convinced herself of it, and cried into her handkerchief, as if the very suggestion was more than she could endure. So Wilson was reduced to a man “deranged by grief” in order that the case might remain in its simplest form. And it rested there.

But all this part of it seemed remote and unessential. I found myself on Gatsby’s side, and alone. From the moment I telephoned news of the catastrophe to West Egg village, every surmise about him, and every practical question, was referred to me. At first I was surprised and confused; then, as he lay in his house and didn’t move or breathe or speak, hour upon hour, it grew upon me that I was responsible, because no one else was interested—interested, I mean, with that intense personal interest to which everyone has some vague right at the end.

I called up Daisy half an hour after we found him, called her instinctively and without hesitation. But she and Tom had gone away early that afternoon, and taken baggage with them.

“Left no address?”

“No.”

“Say when they’d be back?”

“No.”

“Any idea where they are? How I could reach them?”

“I don’t know. Can’t say.”

I wanted to get somebody for him. I wanted to go into the room where he lay and reassure him: “I’ll get somebody for you, Gatsby. Don’t worry. Just trust me and I’ll get somebody for you—”

Meyer Wolfshiem’s name wasn’t in the phone book. The butler gave me his office address on Broadway, and I called Information, but by the time I had the number it was long after five, and no one answered the phone.

“Will you ring again?”

“I’ve rung three times.”

“It’s very important.”

“Sorry. I’m afraid no one’s there.”

I went back to the drawing-room and thought for an instant that they were chance visitors, all these official people who suddenly filled it. But, though they drew back the sheet and looked at Gatsby with shocked eyes, his protest continued in my brain:

“Look here, old sport, you’ve got to get somebody for me. You’ve got to try hard. I can’t go through this alone.”

Someone started to ask me questions, but I broke away and going upstairs looked hastily through the unlocked parts of his desk—he’d never told me definitely that his parents were dead. But there was nothing—only the picture of Dan Cody, a token of forgotten violence, staring down from the wall.

Next morning I sent the butler to New York with a letter to Wolfshiem, which asked for information and urged him to come out on the next train. That request seemed superfluous when I wrote it. I was sure he’d start when he saw the newspapers, just as I was sure there’d be a wire from Daisy before noon—but neither a wire nor Mr. Wolfshiem arrived; no one arrived except more police and photographers and newspaper men. When the butler brought back Wolfshiem’s answer I began to have a feeling of defiance, of scornful solidarity between Gatsby and me against them all.

Dear Mr. Carraway. This has been one of the most terrible shocks of my life to me I hardly can believe it that it is true at all. Such a mad act as that man did should make us all think. I cannot come down now as I am tied up in some very important business and cannot get mixed up in this thing now. If there is anything I can do a little later let me know in a letter by Edgar. I hardly know where I am when I hear about a thing like this and am completely knocked down and out.

Yours truly

Meyer Wolfshiem

and then hasty addenda beneath:

Let me know about the funeral etc do not know his family at all.

When the phone rang that afternoon and Long Distance said Chicago was calling I thought this would be Daisy at last. But the connection came through as a man’s voice, very thin and far away.

“This is Slagle speaking …”

“Yes?” The name was unfamiliar.

“Hell of a note, isn’t it? Get my wire?”

“There haven’t been any wires.”

“Young Parke’s in trouble,” he said rapidly. “They picked him up when he handed the bonds over the counter. They got a circular from New York giving ’em the numbers just five minutes before. What d’you know about that, hey? You never can tell in these hick towns—”

“Hello!” I interrupted breathlessly. “Look here—this isn’t Mr. Gatsby. Mr. Gatsby’s dead.”

There was a long silence on the other end of the wire, followed by an exclamation … then a quick squawk as the connection was broken.

————————————————————————————————————

I think it was on the third day that a telegram signed Henry C. Gatz arrived from a town in Minnesota. It said only that the sender was leaving immediately and to postpone the funeral until he came.

It was Gatsby’s father, a solemn old man, very helpless and dismayed, bundled up in a long cheap ulster against the warm September day. His eyes leaked continuously with excitement, and when I took the bag and umbrella from his hands he began to pull so incessantly at his sparse grey beard that I had difficulty in getting off his coat. He was on the point of collapse, so I took him into the music-room and made him sit down while I sent for something to eat. But he wouldn’t eat, and the glass of milk spilled from his trembling hand.

“I saw it in the Chicago newspaper,” he said. “It was all in the Chicago newspaper. I started right away.”

“I didn’t know how to reach you.”

His eyes, seeing nothing, moved ceaselessly about the room.

“It was a madman,” he said. “He must have been mad.”

“Wouldn’t you like some coffee?” I urged him.

“I don’t want anything. I’m all right now, Mr.—”

“Carraway.”

“Well, I’m all right now. Where have they got Jimmy?”

I took him into the drawing-room, where his son lay, and left him there. Some little boys had come up on the steps and were looking into the hall; when I told them who had arrived, they went reluctantly away.

After a little while Mr. Gatz opened the door and came out, his mouth ajar, his face flushed slightly, his eyes leaking isolated and unpunctual tears. He had reached an age where death no longer has the quality of ghastly surprise, and when he looked around him now for the first time and saw the height and splendour of the hall and the great rooms opening out from it into other rooms, his grief began to be mixed with an awed pride. I helped him to a bedroom upstairs; while he took off his coat and vest I told him that all arrangements had been deferred until he came.

“I didn’t know what you’d want, Mr. Gatsby—”

“Gatz is my name.”

“—Mr. Gatz. I thought you might want to take the body West.”

He shook his head.

“Jimmy always liked it better down East. He rose up to his position in the East. Were you a friend of my boy’s, Mr.—?”

“We were close friends.”

“He had a big future before him, you know. He was only a young man, but he had a lot of brain power here.”

He touched his head impressively, and I nodded.

“If he’d of lived, he’d of been a great man. A man like James J. Hill. He’d of helped build up the country.”

“That’s true,” I said, uncomfortably.

He fumbled at the embroidered coverlet, trying to take it from the bed, and lay down stiffly—was instantly asleep.

That night an obviously frightened person called up, and demanded to know who I was before he would give his name.

“This is Mr. Carraway,” I said.

“Oh!” He sounded relieved. “This is Klipspringer.”

I was relieved too, for that seemed to promise another friend at Gatsby’s grave. I didn’t want it to be in the papers and draw a sightseeing crowd, so I’d been calling up a few people myself. They were hard to find.

“The funeral’s tomorrow,” I said. “Three o’clock, here at the house. I wish you’d tell anybody who’d be interested.”

“Oh, I will,” he broke out hastily. “Of course I’m not likely to see anybody, but if I do.”

His tone made me suspicious.

“Of course you’ll be there yourself.”

“Well, I’ll certainly try. What I called up about is—”

“Wait a minute,” I interrupted. “How about saying you’ll come?”

“Well, the fact is—the truth of the matter is that I’m staying with some people up here in Greenwich, and they rather expect me to be with them tomorrow. In fact, there’s a sort of picnic or something. Of course I’ll do my best to get away.”

I ejaculated an unrestrained “Huh!” and he must have heard me, for he went on nervously:

“What I called up about was a pair of shoes I left there. I wonder if it’d be too much trouble to have the butler send them on. You see, they’re tennis shoes, and I’m sort of helpless without them. My address is care of B. F.—”

I didn’t hear the rest of the name, because I hung up the receiver.

After that I felt a certain shame for Gatsby—one gentleman to whom I telephoned implied that he had got what he deserved. However, that was my fault, for he was one of those who used to sneer most bitterly at Gatsby on the courage of Gatsby’s liquor, and I should have known better than to call him.

The morning of the funeral I went up to New York to see Meyer Wolfshiem; I couldn’t seem to reach him any other way. The door that I pushed open, on the advice of an elevator boy, was marked “The Swastika Holding Company,” and at first there didn’t seem to be anyone inside. But when I’d shouted “hello” several times in vain, an argument broke out behind a partition, and presently a lovely Jewess appeared at an interior door and scrutinized me with black hostile eyes.

“Nobody’s in,” she said. “Mr. Wolfshiem’s gone to Chicago.”

The first part of this was obviously untrue, for someone had begun to whistle “The Rosary,” tunelessly, inside.

“Please say that Mr. Carraway wants to see him.”

“I can’t get him back from Chicago, can I?”

At this moment a voice, unmistakably Wolfshiem’s, called “Stella!” from the other side of the door.

“Leave your name on the desk,” she said quickly. “I’ll give it to him when he gets back.”

“But I know he’s there.”

She took a step toward me and began to slide her hands indignantly up and down her hips.

“You young men think you can force your way in here any time,” she scolded. “We’re getting sickantired of it. When I say he’s in Chicago, he’s in Chicago.”

I mentioned Gatsby.

“Oh-h!” She looked at me over again. “Will you just—What was your name?”

She vanished. In a moment Meyer Wolfshiem stood solemnly in the doorway, holding out both hands. He drew me into his office, remarking in a reverent voice that it was a sad time for all of us, and offered me a cigar.

“My memory goes back to when first I met him,” he said. “A young major just out of the army and covered over with medals he got in the war. He was so hard up he had to keep on wearing his uniform because he couldn’t buy some regular clothes. First time I saw him was when he came into Winebrenner’s poolroom at Forty-third Street and asked for a job. He hadn’t eat anything for a couple of days. ‘Come on have some lunch with me,’ I said. He ate more than four dollars’ worth of food in half an hour.”

“Did you start him in business?” I inquired.

“Start him! I made him.”

“Oh.”

“I raised him up out of nothing, right out of the gutter. I saw right away he was a fine-appearing, gentlemanly young man, and when he told me he was at Oggsford I knew I could use him good. I got him to join the American Legion and he used to stand high there. Right off he did some work for a client of mine up to Albany. We were so thick like that in everything”—he held up two bulbous fingers—“always together.”

I wondered if this partnership had included the World’s Series transaction in 1919.

“Now he’s dead,” I said after a moment. “You were his closest friend, so I know you’ll want to come to his funeral this afternoon.”

“I’d like to come.”

“Well, come then.”

The hair in his nostrils quivered slightly, and as he shook his head his eyes filled with tears.

“I can’t do it—I can’t get mixed up in it,” he said.

“There’s nothing to get mixed up in. It’s all over now.”

“When a man gets killed I never like to get mixed up in it in any way. I keep out. When I was a young man it was different—if a friend of mine died, no matter how, I stuck with them to the end. You may think that’s sentimental, but I mean it—to the bitter end.”

I saw that for some reason of his own he was determined not to come, so I stood up.

“Are you a college man?” he inquired suddenly.

For a moment I thought he was going to suggest a “gonnegtion,” but he only nodded and shook my hand.

“Let us learn to show our friendship for a man when he is alive and not after he is dead,” he suggested. “After that my own rule is to let everything alone.”

When I left his office the sky had turned dark and I got back to West Egg in a drizzle. After changing my clothes I went next door and found Mr. Gatz walking up and down excitedly in the hall. His pride in his son and in his son’s possessions was continually increasing and now he had something to show me.

“Jimmy sent me this picture.” He took out his wallet with trembling fingers. “Look there.”

It was a photograph of the house, cracked in the corners and dirty with many hands. He pointed out every detail to me eagerly. “Look there!” and then sought admiration from my eyes. He had shown it so often that I think it was more real to him now than the house itself.

“Jimmy sent it to me. I think it’s a very pretty picture. It shows up well.”

“Very well. Had you seen him lately?”

“He come out to see me two years ago and bought me the house I live in now. Of course we was broke up when he run off from home, but I see now there was a reason for it. He knew he had a big future in front of him. And ever since he made a success he was very generous with me.”

He seemed reluctant to put away the picture, held it for another minute, lingeringly, before my eyes. Then he returned the wallet and pulled from his pocket a ragged old copy of a book called Hopalong Cassidy.

“Look here, this is a book he had when he was a boy. It just shows you.”

He opened it at the back cover and turned it around for me to see. On the last flyleaf was printed the word schedule, and the date September 12, 1906. And underneath:

Rise from bed                                  6:00      a.m.
Dumbell exercise and wall-scaling              6:15-6:30 ”
Study electricity, etc.                        7:15-8:15 ”
Work                                           8:30-4:30 p.m.
Baseball and sports                            4:30-5:00 ”
Practise elocution, poise and how to attain it 5:00-6:00 ”
Study needed inventions                        7:00-9:00 ”

General Resolves

* No wasting time at Shafters or [a name, indecipherable]

* No more smokeing or chewing.

* Bath every other day

* Read one improving book or magazine per week

* Save $5.00 [crossed out] $3.00 per week

* Be better to parents

“I came across this book by accident,” said the old man. “It just shows you, don’t it?”

“It just shows you.”

“Jimmy was bound to get ahead. He always had some resolves like this or something. Do you notice what he’s got about improving his mind? He was always great for that. He told me I et like a hog once, and I beat him for it.”

He was reluctant to close the book, reading each item aloud and then looking eagerly at me. I think he rather expected me to copy down the list for my own use.

A little before three the Lutheran minister arrived from Flushing, and I began to look involuntarily out the windows for other cars. So did Gatsby’s father. And as the time passed and the servants came in and stood waiting in the hall, his eyes began to blink anxiously, and he spoke of the rain in a worried, uncertain way. The minister glanced several times at his watch, so I took him aside and asked him to wait for half an hour. But it wasn’t any use. Nobody came.

————————————————————————————————————

About five o’clock our procession of three cars reached the cemetery and stopped in a thick drizzle beside the gate—first a motor hearse, horribly black and wet, then Mr. Gatz and the minister and me in the limousine, and a little later four or five servants and the postman from West Egg, in Gatsby’s station wagon, all wet to the skin. As we started through the gate into the cemetery I heard a car stop and then the sound of someone splashing after us over the soggy ground. I looked around. It was the man with owl-eyed glasses whom I had found marvelling over Gatsby’s books in the library one night three months before.

I’d never seen him since then. I don’t know how he knew about the funeral, or even his name. The rain poured down his thick glasses, and he took them off and wiped them to see the protecting canvas unrolled from Gatsby’s grave.

I tried to think about Gatsby then for a moment, but he was already too far away, and I could only remember, without resentment, that Daisy hadn’t sent a message or a flower. Dimly I heard someone murmur “Blessed are the dead that the rain falls on,” and then the owl-eyed man said “Amen to that,” in a brave voice.

We straggled down quickly through the rain to the cars. Owl-eyes spoke to me by the gate.

“I couldn’t get to the house,” he remarked.

“Neither could anybody else.”

“Go on!” He started. “Why, my God! they used to go there by the hundreds.”

He took off his glasses and wiped them again, outside and in.

“The poor son-of-a-bitch,” he said.

————————————————————————————————————

One of my most vivid memories is of coming back West from prep school and later from college at Christmas time. Those who went farther than Chicago would gather in the old dim Union Station at six o’clock of a December evening, with a few Chicago friends, already caught up into their own holiday gaieties, to bid them a hasty goodbye. I remember the fur coats of the girls returning from Miss This-or-That’s and the chatter of frozen breath and the hands waving overhead as we caught sight of old acquaintances, and the matchings of invitations: “Are you going to the Ordways’? the Herseys’? the Schultzes’?” and the long green tickets clasped tight in our gloved hands. And last the murky yellow cars of the Chicago, Milwaukee and St. Paul railroad looking cheerful as Christmas itself on the tracks beside the gate.

When we pulled out into the winter night and the real snow, our snow, began to stretch out beside us and twinkle against the windows, and the dim lights of small Wisconsin stations moved by, a sharp wild brace came suddenly into the air. We drew in deep breaths of it as we walked back from dinner through the cold vestibules, unutterably aware of our identity with this country for one strange hour, before we melted indistinguishably into it again.

That’s my Middle West—not the wheat or the prairies or the lost Swede towns, but the thrilling returning trains of my youth, and the street lamps and sleigh bells in the frosty dark and the shadows of holly wreaths thrown by lighted windows on the snow. I am part of that, a little solemn with the feel of those long winters, a little complacent from growing up in the Carraway house in a city where dwellings are still called through decades by a family’s name. I see now that this has been a story of the West, after all—Tom and Gatsby, Daisy and Jordan and I, were all Westerners, and perhaps we possessed some deficiency in common which made us subtly unadaptable to Eastern life.

Even when the East excited me most, even when I was most keenly aware of its superiority to the bored, sprawling, swollen towns beyond the Ohio, with their interminable inquisitions which spared only the children and the very old—even then it had always for me a quality of distortion. West Egg, especially, still figures in my more fantastic dreams. I see it as a night scene by El Greco: a hundred houses, at once conventional and grotesque, crouching under a sullen, overhanging sky and a lustreless moon. In the foreground four solemn men in dress suits are walking along the sidewalk with a stretcher on which lies a drunken woman in a white evening dress. Her hand, which dangles over the side, sparkles cold with jewels. Gravely the men turn in at a house—the wrong house. But no one knows the woman’s name, and no one cares.

After Gatsby’s death the East was haunted for me like that, distorted beyond my eyes’ power of correction. So when the blue smoke of brittle leaves was in the air and the wind blew the wet laundry stiff on the line I decided to come back home.

There was one thing to be done before I left, an awkward, unpleasant thing that perhaps had better have been let alone. But I wanted to leave things in order and not just trust that obliging and indifferent sea to sweep my refuse away. I saw Jordan Baker and talked over and around what had happened to us together, and what had happened afterward to me, and she lay perfectly still, listening, in a big chair.

She was dressed to play golf, and I remember thinking she looked like a good illustration, her chin raised a little jauntily, her hair the colour of an autumn leaf, her face the same brown tint as the fingerless glove on her knee. When I had finished she told me without comment that she was engaged to another man. I doubted that, though there were several she could have married at a nod of her head, but I pretended to be surprised. For just a minute I wondered if I wasn’t making a mistake, then I thought it all over again quickly and got up to say goodbye.

“Nevertheless you did throw me over,” said Jordan suddenly. “You threw me over on the telephone. I don’t give a damn about you now, but it was a new experience for me, and I felt a little dizzy for a while.”

We shook hands.

“Oh, and do you remember”—she added—“a conversation we had once about driving a car?”

“Why—not exactly.”

“You said a bad driver was only safe until she met another bad driver? Well, I met another bad driver, didn’t I? I mean it was careless of me to make such a wrong guess. I thought you were rather an honest, straightforward person. I thought it was your secret pride.”

“I’m thirty,” I said. “I’m five years too old to lie to myself and call it honour.”

She didn’t answer. Angry, and half in love with her, and tremendously sorry, I turned away.

————————————————————————————————————

One afternoon late in October I saw Tom Buchanan. He was walking ahead of me along Fifth Avenue in his alert, aggressive way, his hands out a little from his body as if to fight off interference, his head moving sharply here and there, adapting itself to his restless eyes. Just as I slowed up to avoid overtaking him he stopped and began frowning into the windows of a jewellery store. Suddenly he saw me and walked back, holding out his hand.

“What’s the matter, Nick? Do you object to shaking hands with me?”

“Yes. You know what I think of you.”

“You’re crazy, Nick,” he said quickly. “Crazy as hell. I don’t know what’s the matter with you.”

“Tom,” I inquired, “what did you say to Wilson that afternoon?”

He stared at me without a word, and I knew I had guessed right about those missing hours. I started to turn away, but he took a step after me and grabbed my arm.

“I told him the truth,” he said. “He came to the door while we were getting ready to leave, and when I sent down word that we weren’t in he tried to force his way upstairs. He was crazy enough to kill me if I hadn’t told him who owned the car. His hand was on a revolver in his pocket every minute he was in the house—” He broke off defiantly. “What if I did tell him? That fellow had it coming to him. He threw dust into your eyes just like he did in Daisy’s, but he was a tough one. He ran over Myrtle like you’d run over a dog and never even stopped his car.”

There was nothing I could say, except the one unutterable fact that it wasn’t true.

“And if you think I didn’t have my share of suffering—look here, when I went to give up that flat and saw that damn box of dog biscuits sitting there on the sideboard, I sat down and cried like a baby. By God it was awful—”

I couldn’t forgive him or like him, but I saw that what he had done was, to him, entirely justified. It was all very careless and confused. They were careless people, Tom and Daisy—they smashed up things and creatures and then retreated back into their money or their vast carelessness, or whatever it was that kept them together, and let other people clean up the mess they had made …

I shook hands with him; it seemed silly not to, for I felt suddenly as though I were talking to a child. Then he went into the jewellery store to buy a pearl necklace—or perhaps only a pair of cuff buttons—rid of my provincial squeamishness forever.

————————————————————————————————————

Gatsby’s house was still empty when I left—the grass on his lawn had grown as long as mine. One of the taxi drivers in the village never took a fare past the entrance gate without stopping for a minute and pointing inside; perhaps it was he who drove Daisy and Gatsby over to East Egg the night of the accident, and perhaps he had made a story about it all his own. I didn’t want to hear it and I avoided him when I got off the train.

I spent my Saturday nights in New York because those gleaming, dazzling parties of his were with me so vividly that I could still hear the music and the laughter, faint and incessant, from his garden, and the cars going up and down his drive. One night I did hear a material car there, and saw its lights stop at his front steps. But I didn’t investigate. Probably it was some final guest who had been away at the ends of the earth and didn’t know that the party was over.

On the last night, with my trunk packed and my car sold to the grocer, I went over and looked at that huge incoherent failure of a house once more. On the white steps an obscene word, scrawled by some boy with a piece of brick, stood out clearly in the moonlight, and I erased it, drawing my shoe raspingly along the stone. Then I wandered down to the beach and sprawled out on the sand.

Most of the big shore places were closed now and there were hardly any lights except the shadowy, moving glow of a ferryboat across the Sound. And as the moon rose higher the inessential houses began to melt away until gradually I became aware of the old island here that flowered once for Dutch sailors’ eyes—a fresh, green breast of the new world. Its vanished trees, the trees that had made way for Gatsby’s house, had once pandered in whispers to the last and greatest of all human dreams; for a transitory enchanted moment man must have held his breath in the presence of this continent, compelled into an aesthetic contemplation he neither understood nor desired, face to face for the last time in history with something commensurate to his capacity for wonder.

And as I sat there brooding on the old, unknown world, I thought of Gatsby’s wonder when he first picked out the green light at the end of Daisy’s dock. He had come a long way to this blue lawn, and his dream must have seemed so close that he could hardly fail to grasp it. He did not know that it was already behind him, somewhere back in that vast obscurity beyond the city, where the dark fields of the republic rolled on under the night.

Gatsby believed in the green light, the orgiastic future that year by year recedes before us. It eluded us then, but that’s no matter—tomorrow we will run faster, stretch out our arms further … And one fine morning—

So we beat on, boats against the current, borne back ceaselessly into the past.$kitap$, 2090) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- dorian-gray (20 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('dorian-gray', $kitap$Oscar Wilde$kitap$, array['roman', 'klasik', 'fantastik']::text[], '#3E2A4A', '#F1E4F2', null, $kitap${"tr": "Genç ve yakışıklı Dorian Gray'in portresi yaşlanır, kendisi hiç yaşlanmaz. Wilde'ın güzellik, ahlak ve ruhun bedeli üzerine tek romanı.", "en": "Young, beautiful Dorian Gray stays unchanged while his portrait ages in his place. Wilde's only novel, on beauty, morality and the price of a soul.", "uz": "Yosh va go‘zal Dorian Greyning o‘rniga uning portreti qariydi. Uayldning go‘zallik, axloq va ruh bahosi haqidagi yagona romani."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('dorian-gray', 'en', $kitap$The Picture of Dorian Gray$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'dorian-gray' and lang = 'en' and idx >= 20;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 0, $kitap$Chapter I$kitap$, $kitap$THE PREFACE

The artist is the creator of beautiful things. To reveal art and conceal the artist is art’s aim. The critic is he who can translate into another manner or a new material his impression of beautiful things.

The highest as the lowest form of criticism is a mode of autobiography. Those who find ugly meanings in beautiful things are corrupt without being charming. This is a fault.

Those who find beautiful meanings in beautiful things are the cultivated. For these there is hope. They are the elect to whom beautiful things mean only beauty.

There is no such thing as a moral or an immoral book. Books are well written, or badly written. That is all.

The nineteenth century dislike of realism is the rage of Caliban seeing his own face in a glass.

The nineteenth century dislike of romanticism is the rage of Caliban not seeing his own face in a glass. The moral life of man forms part of the subject-matter of the artist, but the morality of art consists in the perfect use of an imperfect medium. No artist desires to prove anything. Even things that are true can be proved. No artist has ethical sympathies. An ethical sympathy in an artist is an unpardonable mannerism of style. No artist is ever morbid. The artist can express everything. Thought and language are to the artist instruments of an art. Vice and virtue are to the artist materials for an art. From the point of view of form, the type of all the arts is the art of the musician. From the point of view of feeling, the actor’s craft is the type. All art is at once surface and symbol. Those who go beneath the surface do so at their peril. Those who read the symbol do so at their peril. It is the spectator, and not life, that art really mirrors. Diversity of opinion about a work of art shows that the work is new, complex, and vital. When critics disagree, the artist is in accord with himself. We can forgive a man for making a useful thing as long as he does not admire it. The only excuse for making a useless thing is that one admires it intensely.

All art is quite useless.

OSCAR WILDE

* * *

The studio was filled with the rich odour of roses, and when the light summer wind stirred amidst the trees of the garden, there came through the open door the heavy scent of the lilac, or the more delicate perfume of the pink-flowering thorn.

From the corner of the divan of Persian saddle-bags on which he was lying, smoking, as was his custom, innumerable cigarettes, Lord Henry Wotton could just catch the gleam of the honey-sweet and honey-coloured blossoms of a laburnum, whose tremulous branches seemed hardly able to bear the burden of a beauty so flamelike as theirs; and now and then the fantastic shadows of birds in flight flitted across the long tussore-silk curtains that were stretched in front of the huge window, producing a kind of momentary Japanese effect, and making him think of those pallid, jade-faced painters of Tokyo who, through the medium of an art that is necessarily immobile, seek to convey the sense of swiftness and motion. The sullen murmur of the bees shouldering their way through the long unmown grass, or circling with monotonous insistence round the dusty gilt horns of the straggling woodbine, seemed to make the stillness more oppressive. The dim roar of London was like the bourdon note of a distant organ.

In the centre of the room, clamped to an upright easel, stood the full-length portrait of a young man of extraordinary personal beauty, and in front of it, some little distance away, was sitting the artist himself, Basil Hallward, whose sudden disappearance some years ago caused, at the time, such public excitement and gave rise to so many strange conjectures.

As the painter looked at the gracious and comely form he had so skilfully mirrored in his art, a smile of pleasure passed across his face, and seemed about to linger there. But he suddenly started up, and closing his eyes, placed his fingers upon the lids, as though he sought to imprison within his brain some curious dream from which he feared he might awake.

“It is your best work, Basil, the best thing you have ever done,” said Lord Henry languidly. “You must certainly send it next year to the Grosvenor. The Academy is too large and too vulgar. Whenever I have gone there, there have been either so many people that I have not been able to see the pictures, which was dreadful, or so many pictures that I have not been able to see the people, which was worse. The Grosvenor is really the only place.”

“I don’t think I shall send it anywhere,” he answered, tossing his head back in that odd way that used to make his friends laugh at him at Oxford. “No, I won’t send it anywhere.”

Lord Henry elevated his eyebrows and looked at him in amazement through the thin blue wreaths of smoke that curled up in such fanciful whorls from his heavy, opium-tainted cigarette. “Not send it anywhere? My dear fellow, why? Have you any reason? What odd chaps you painters are! You do anything in the world to gain a reputation. As soon as you have one, you seem to want to throw it away. It is silly of you, for there is only one thing in the world worse than being talked about, and that is not being talked about. A portrait like this would set you far above all the young men in England, and make the old men quite jealous, if old men are ever capable of any emotion.”

“I know you will laugh at me,” he replied, “but I really can’t exhibit it. I have put too much of myself into it.”

Lord Henry stretched himself out on the divan and laughed.

“Yes, I knew you would; but it is quite true, all the same.”

“Too much of yourself in it! Upon my word, Basil, I didn’t know you were so vain; and I really can’t see any resemblance between you, with your rugged strong face and your coal-black hair, and this young Adonis, who looks as if he was made out of ivory and rose-leaves. Why, my dear Basil, he is a Narcissus, and you—well, of course you have an intellectual expression and all that. But beauty, real beauty, ends where an intellectual expression begins. Intellect is in itself a mode of exaggeration, and destroys the harmony of any face. The moment one sits down to think, one becomes all nose, or all forehead, or something horrid. Look at the successful men in any of the learned professions. How perfectly hideous they are! Except, of course, in the Church. But then in the Church they don’t think. A bishop keeps on saying at the age of eighty what he was told to say when he was a boy of eighteen, and as a natural consequence he always looks absolutely delightful. Your mysterious young friend, whose name you have never told me, but whose picture really fascinates me, never thinks. I feel quite sure of that. He is some brainless beautiful creature who should be always here in winter when we have no flowers to look at, and always here in summer when we want something to chill our intelligence. Don’t flatter yourself, Basil: you are not in the least like him.”

“You don’t understand me, Harry,” answered the artist. “Of course I am not like him. I know that perfectly well. Indeed, I should be sorry to look like him. You shrug your shoulders? I am telling you the truth. There is a fatality about all physical and intellectual distinction, the sort of fatality that seems to dog through history the faltering steps of kings. It is better not to be different from one’s fellows. The ugly and the stupid have the best of it in this world. They can sit at their ease and gape at the play. If they know nothing of victory, they are at least spared the knowledge of defeat. They live as we all should live—undisturbed, indifferent, and without disquiet. They neither bring ruin upon others, nor ever receive it from alien hands. Your rank and wealth, Harry; my brains, such as they are—my art, whatever it may be worth; Dorian Gray’s good looks—we shall all suffer for what the gods have given us, suffer terribly.”

“Dorian Gray? Is that his name?” asked Lord Henry, walking across the studio towards Basil Hallward.

“Yes, that is his name. I didn’t intend to tell it to you.”

“But why not?”

“Oh, I can’t explain. When I like people immensely, I never tell their names to any one. It is like surrendering a part of them. I have grown to love secrecy. It seems to be the one thing that can make modern life mysterious or marvellous to us. The commonest thing is delightful if one only hides it. When I leave town now I never tell my people where I am going. If I did, I would lose all my pleasure. It is a silly habit, I dare say, but somehow it seems to bring a great deal of romance into one’s life. I suppose you think me awfully foolish about it?”

“Not at all,” answered Lord Henry, “not at all, my dear Basil. You seem to forget that I am married, and the one charm of marriage is that it makes a life of deception absolutely necessary for both parties. I never know where my wife is, and my wife never knows what I am doing. When we meet—we do meet occasionally, when we dine out together, or go down to the Duke’s—we tell each other the most absurd stories with the most serious faces. My wife is very good at it—much better, in fact, than I am. She never gets confused over her dates, and I always do. But when she does find me out, she makes no row at all. I sometimes wish she would; but she merely laughs at me.”

“I hate the way you talk about your married life, Harry,” said Basil Hallward, strolling towards the door that led into the garden. “I believe that you are really a very good husband, but that you are thoroughly ashamed of your own virtues. You are an extraordinary fellow. You never say a moral thing, and you never do a wrong thing. Your cynicism is simply a pose.”

“Being natural is simply a pose, and the most irritating pose I know,” cried Lord Henry, laughing; and the two young men went out into the garden together and ensconced themselves on a long bamboo seat that stood in the shade of a tall laurel bush. The sunlight slipped over the polished leaves. In the grass, white daisies were tremulous.

After a pause, Lord Henry pulled out his watch. “I am afraid I must be going, Basil,” he murmured, “and before I go, I insist on your answering a question I put to you some time ago.”

“What is that?” said the painter, keeping his eyes fixed on the ground.

“You know quite well.”

“I do not, Harry.”

“Well, I will tell you what it is. I want you to explain to me why you won’t exhibit Dorian Gray’s picture. I want the real reason.”

“I told you the real reason.”

“No, you did not. You said it was because there was too much of yourself in it. Now, that is childish.”

“Harry,” said Basil Hallward, looking him straight in the face, “every portrait that is painted with feeling is a portrait of the artist, not of the sitter. The sitter is merely the accident, the occasion. It is not he who is revealed by the painter; it is rather the painter who, on the coloured canvas, reveals himself. The reason I will not exhibit this picture is that I am afraid that I have shown in it the secret of my own soul.”

Lord Henry laughed. “And what is that?” he asked.

“I will tell you,” said Hallward; but an expression of perplexity came over his face.

“I am all expectation, Basil,” continued his companion, glancing at him.

“Oh, there is really very little to tell, Harry,” answered the painter; “and I am afraid you will hardly understand it. Perhaps you will hardly believe it.”

Lord Henry smiled, and leaning down, plucked a pink-petalled daisy from the grass and examined it. “I am quite sure I shall understand it,” he replied, gazing intently at the little golden, white-feathered disk, “and as for believing things, I can believe anything, provided that it is quite incredible.”

The wind shook some blossoms from the trees, and the heavy lilac-blooms, with their clustering stars, moved to and fro in the languid air. A grasshopper began to chirrup by the wall, and like a blue thread a long thin dragon-fly floated past on its brown gauze wings. Lord Henry felt as if he could hear Basil Hallward’s heart beating, and wondered what was coming.

“The story is simply this,” said the painter after some time. “Two months ago I went to a crush at Lady Brandon’s. You know we poor artists have to show ourselves in society from time to time, just to remind the public that we are not savages. With an evening coat and a white tie, as you told me once, anybody, even a stock-broker, can gain a reputation for being civilized. Well, after I had been in the room about ten minutes, talking to huge overdressed dowagers and tedious academicians, I suddenly became conscious that some one was looking at me. I turned half-way round and saw Dorian Gray for the first time. When our eyes met, I felt that I was growing pale. A curious sensation of terror came over me. I knew that I had come face to face with some one whose mere personality was so fascinating that, if I allowed it to do so, it would absorb my whole nature, my whole soul, my very art itself. I did not want any external influence in my life. You know yourself, Harry, how independent I am by nature. I have always been my own master; had at least always been so, till I met Dorian Gray. Then—but I don’t know how to explain it to you. Something seemed to tell me that I was on the verge of a terrible crisis in my life. I had a strange feeling that fate had in store for me exquisite joys and exquisite sorrows. I grew afraid and turned to quit the room. It was not conscience that made me do so: it was a sort of cowardice. I take no credit to myself for trying to escape.”

“Conscience and cowardice are really the same things, Basil. Conscience is the trade-name of the firm. That is all.”

“I don’t believe that, Harry, and I don’t believe you do either. However, whatever was my motive—and it may have been pride, for I used to be very proud—I certainly struggled to the door. There, of course, I stumbled against Lady Brandon. ‘You are not going to run away so soon, Mr. Hallward?’ she screamed out. You know her curiously shrill voice?”

“Yes; she is a peacock in everything but beauty,” said Lord Henry, pulling the daisy to bits with his long nervous fingers.

“I could not get rid of her. She brought me up to royalties, and people with stars and garters, and elderly ladies with gigantic tiaras and parrot noses. She spoke of me as her dearest friend. I had only met her once before, but she took it into her head to lionize me. I believe some picture of mine had made a great success at the time, at least had been chattered about in the penny newspapers, which is the nineteenth-century standard of immortality. Suddenly I found myself face to face with the young man whose personality had so strangely stirred me. We were quite close, almost touching. Our eyes met again. It was reckless of me, but I asked Lady Brandon to introduce me to him. Perhaps it was not so reckless, after all. It was simply inevitable. We would have spoken to each other without any introduction. I am sure of that. Dorian told me so afterwards. He, too, felt that we were destined to know each other.”

“And how did Lady Brandon describe this wonderful young man?” asked his companion. “I know she goes in for giving a rapid précis of all her guests. I remember her bringing me up to a truculent and red-faced old gentleman covered all over with orders and ribbons, and hissing into my ear, in a tragic whisper which must have been perfectly audible to everybody in the room, the most astounding details. I simply fled. I like to find out people for myself. But Lady Brandon treats her guests exactly as an auctioneer treats his goods. She either explains them entirely away, or tells one everything about them except what one wants to know.”

“Poor Lady Brandon! You are hard on her, Harry!” said Hallward listlessly.

“My dear fellow, she tried to found a salon, and only succeeded in opening a restaurant. How could I admire her? But tell me, what did she say about Mr. Dorian Gray?”

“Oh, something like, ‘Charming boy—poor dear mother and I absolutely inseparable. Quite forget what he does—afraid he—doesn’t do anything—oh, yes, plays the piano—or is it the violin, dear Mr. Gray?’ Neither of us could help laughing, and we became friends at once.”

“Laughter is not at all a bad beginning for a friendship, and it is far the best ending for one,” said the young lord, plucking another daisy.

Hallward shook his head. “You don’t understand what friendship is, Harry,” he murmured—“or what enmity is, for that matter. You like every one; that is to say, you are indifferent to every one.”

“How horribly unjust of you!” cried Lord Henry, tilting his hat back and looking up at the little clouds that, like ravelled skeins of glossy white silk, were drifting across the hollowed turquoise of the summer sky. “Yes; horribly unjust of you. I make a great difference between people. I choose my friends for their good looks, my acquaintances for their good characters, and my enemies for their good intellects. A man cannot be too careful in the choice of his enemies. I have not got one who is a fool. They are all men of some intellectual power, and consequently they all appreciate me. Is that very vain of me? I think it is rather vain.”

“I should think it was, Harry. But according to your category I must be merely an acquaintance.”

“My dear old Basil, you are much more than an acquaintance.”

“And much less than a friend. A sort of brother, I suppose?”

“Oh, brothers! I don’t care for brothers. My elder brother won’t die, and my younger brothers seem never to do anything else.”

“Harry!” exclaimed Hallward, frowning.

“My dear fellow, I am not quite serious. But I can’t help detesting my relations. I suppose it comes from the fact that none of us can stand other people having the same faults as ourselves. I quite sympathize with the rage of the English democracy against what they call the vices of the upper orders. The masses feel that drunkenness, stupidity, and immorality should be their own special property, and that if any one of us makes an ass of himself, he is poaching on their preserves. When poor Southwark got into the divorce court, their indignation was quite magnificent. And yet I don’t suppose that ten per cent of the proletariat live correctly.”

“I don’t agree with a single word that you have said, and, what is more, Harry, I feel sure you don’t either.”

Lord Henry stroked his pointed brown beard and tapped the toe of his patent-leather boot with a tasselled ebony cane. “How English you are Basil! That is the second time you have made that observation. If one puts forward an idea to a true Englishman—always a rash thing to do—he never dreams of considering whether the idea is right or wrong. The only thing he considers of any importance is whether one believes it oneself. Now, the value of an idea has nothing whatsoever to do with the sincerity of the man who expresses it. Indeed, the probabilities are that the more insincere the man is, the more purely intellectual will the idea be, as in that case it will not be coloured by either his wants, his desires, or his prejudices. However, I don’t propose to discuss politics, sociology, or metaphysics with you. I like persons better than principles, and I like persons with no principles better than anything else in the world. Tell me more about Mr. Dorian Gray. How often do you see him?”

“Every day. I couldn’t be happy if I didn’t see him every day. He is absolutely necessary to me.”

“How extraordinary! I thought you would never care for anything but your art.”

“He is all my art to me now,” said the painter gravely. “I sometimes think, Harry, that there are only two eras of any importance in the world’s history. The first is the appearance of a new medium for art, and the second is the appearance of a new personality for art also. What the invention of oil-painting was to the Venetians, the face of Antinous was to late Greek sculpture, and the face of Dorian Gray will some day be to me. It is not merely that I paint from him, draw from him, sketch from him. Of course, I have done all that. But he is much more to me than a model or a sitter. I won’t tell you that I am dissatisfied with what I have done of him, or that his beauty is such that art cannot express it. There is nothing that art cannot express, and I know that the work I have done, since I met Dorian Gray, is good work, is the best work of my life. But in some curious way—I wonder will you understand me?—his personality has suggested to me an entirely new manner in art, an entirely new mode of style. I see things differently, I think of them differently. I can now recreate life in a way that was hidden from me before. ‘A dream of form in days of thought’—who is it who says that? I forget; but it is what Dorian Gray has been to me. The merely visible presence of this lad—for he seems to me little more than a lad, though he is really over twenty—his merely visible presence—ah! I wonder can you realize all that that means? Unconsciously he defines for me the lines of a fresh school, a school that is to have in it all the passion of the romantic spirit, all the perfection of the spirit that is Greek. The harmony of soul and body—how much that is! We in our madness have separated the two, and have invented a realism that is vulgar, an ideality that is void. Harry! if you only knew what Dorian Gray is to me! You remember that landscape of mine, for which Agnew offered me such a huge price but which I would not part with? It is one of the best things I have ever done. And why is it so? Because, while I was painting it, Dorian Gray sat beside me. Some subtle influence passed from him to me, and for the first time in my life I saw in the plain woodland the wonder I had always looked for and always missed.”

“Basil, this is extraordinary! I must see Dorian Gray.”

Hallward got up from the seat and walked up and down the garden. After some time he came back. “Harry,” he said, “Dorian Gray is to me simply a motive in art. You might see nothing in him. I see everything in him. He is never more present in my work than when no image of him is there. He is a suggestion, as I have said, of a new manner. I find him in the curves of certain lines, in the loveliness and subtleties of certain colours. That is all.”

“Then why won’t you exhibit his portrait?” asked Lord Henry.

“Because, without intending it, I have put into it some expression of all this curious artistic idolatry, of which, of course, I have never cared to speak to him. He knows nothing about it. He shall never know anything about it. But the world might guess it, and I will not bare my soul to their shallow prying eyes. My heart shall never be put under their microscope. There is too much of myself in the thing, Harry—too much of myself!”

“Poets are not so scrupulous as you are. They know how useful passion is for publication. Nowadays a broken heart will run to many editions.”

“I hate them for it,” cried Hallward. “An artist should create beautiful things, but should put nothing of his own life into them. We live in an age when men treat art as if it were meant to be a form of autobiography. We have lost the abstract sense of beauty. Some day I will show the world what it is; and for that reason the world shall never see my portrait of Dorian Gray.”

“I think you are wrong, Basil, but I won’t argue with you. It is only the intellectually lost who ever argue. Tell me, is Dorian Gray very fond of you?”

The painter considered for a few moments. “He likes me,” he answered after a pause; “I know he likes me. Of course I flatter him dreadfully. I find a strange pleasure in saying things to him that I know I shall be sorry for having said. As a rule, he is charming to me, and we sit in the studio and talk of a thousand things. Now and then, however, he is horribly thoughtless, and seems to take a real delight in giving me pain. Then I feel, Harry, that I have given away my whole soul to some one who treats it as if it were a flower to put in his coat, a bit of decoration to charm his vanity, an ornament for a summer’s day.”

“Days in summer, Basil, are apt to linger,” murmured Lord Henry. “Perhaps you will tire sooner than he will. It is a sad thing to think of, but there is no doubt that genius lasts longer than beauty. That accounts for the fact that we all take such pains to over-educate ourselves. In the wild struggle for existence, we want to have something that endures, and so we fill our minds with rubbish and facts, in the silly hope of keeping our place. The thoroughly well-informed man—that is the modern ideal. And the mind of the thoroughly well-informed man is a dreadful thing. It is like a bric-à-brac shop, all monsters and dust, with everything priced above its proper value. I think you will tire first, all the same. Some day you will look at your friend, and he will seem to you to be a little out of drawing, or you won’t like his tone of colour, or something. You will bitterly reproach him in your own heart, and seriously think that he has behaved very badly to you. The next time he calls, you will be perfectly cold and indifferent. It will be a great pity, for it will alter you. What you have told me is quite a romance, a romance of art one might call it, and the worst of having a romance of any kind is that it leaves one so unromantic.”

“Harry, don’t talk like that. As long as I live, the personality of Dorian Gray will dominate me. You can’t feel what I feel. You change too often.”

“Ah, my dear Basil, that is exactly why I can feel it. Those who are faithful know only the trivial side of love: it is the faithless who know love’s tragedies.” And Lord Henry struck a light on a dainty silver case and began to smoke a cigarette with a self-conscious and satisfied air, as if he had summed up the world in a phrase. There was a rustle of chirruping sparrows in the green lacquer leaves of the ivy, and the blue cloud-shadows chased themselves across the grass like swallows. How pleasant it was in the garden! And how delightful other people’s emotions were!—much more delightful than their ideas, it seemed to him. One’s own soul, and the passions of one’s friends—those were the fascinating things in life. He pictured to himself with silent amusement the tedious luncheon that he had missed by staying so long with Basil Hallward. Had he gone to his aunt’s, he would have been sure to have met Lord Goodbody there, and the whole conversation would have been about the feeding of the poor and the necessity for model lodging-houses. Each class would have preached the importance of those virtues, for whose exercise there was no necessity in their own lives. The rich would have spoken on the value of thrift, and the idle grown eloquent over the dignity of labour. It was charming to have escaped all that! As he thought of his aunt, an idea seemed to strike him. He turned to Hallward and said, “My dear fellow, I have just remembered.”

“Remembered what, Harry?”

“Where I heard the name of Dorian Gray.”

“Where was it?” asked Hallward, with a slight frown.

“Don’t look so angry, Basil. It was at my aunt, Lady Agatha’s. She told me she had discovered a wonderful young man who was going to help her in the East End, and that his name was Dorian Gray. I am bound to state that she never told me he was good-looking. Women have no appreciation of good looks; at least, good women have not. She said that he was very earnest and had a beautiful nature. I at once pictured to myself a creature with spectacles and lank hair, horribly freckled, and tramping about on huge feet. I wish I had known it was your friend.”

“I am very glad you didn’t, Harry.”

“Why?”

“I don’t want you to meet him.”

“You don’t want me to meet him?”

“No.”

“Mr. Dorian Gray is in the studio, sir,” said the butler, coming into the garden.

“You must introduce me now,” cried Lord Henry, laughing.

The painter turned to his servant, who stood blinking in the sunlight. “Ask Mr. Gray to wait, Parker: I shall be in in a few moments.” The man bowed and went up the walk.

Then he looked at Lord Henry. “Dorian Gray is my dearest friend,” he said. “He has a simple and a beautiful nature. Your aunt was quite right in what she said of him. Don’t spoil him. Don’t try to influence him. Your influence would be bad. The world is wide, and has many marvellous people in it. Don’t take away from me the one person who gives to my art whatever charm it possesses: my life as an artist depends on him. Mind, Harry, I trust you.” He spoke very slowly, and the words seemed wrung out of him almost against his will.

“What nonsense you talk!” said Lord Henry, smiling, and taking Hallward by the arm, he almost led him into the house.$kitap$, 2122) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 1, $kitap$Chapter II$kitap$, $kitap$As they entered they saw Dorian Gray. He was seated at the piano, with his back to them, turning over the pages of a volume of Schumann’s “Forest Scenes.” “You must lend me these, Basil,” he cried. “I want to learn them. They are perfectly charming.”

“That entirely depends on how you sit to-day, Dorian.”

“Oh, I am tired of sitting, and I don’t want a life-sized portrait of myself,” answered the lad, swinging round on the music-stool in a wilful, petulant manner. When he caught sight of Lord Henry, a faint blush coloured his cheeks for a moment, and he started up. “I beg your pardon, Basil, but I didn’t know you had any one with you.”

“This is Lord Henry Wotton, Dorian, an old Oxford friend of mine. I have just been telling him what a capital sitter you were, and now you have spoiled everything.”

“You have not spoiled my pleasure in meeting you, Mr. Gray,” said Lord Henry, stepping forward and extending his hand. “My aunt has often spoken to me about you. You are one of her favourites, and, I am afraid, one of her victims also.”

“I am in Lady Agatha’s black books at present,” answered Dorian with a funny look of penitence. “I promised to go to a club in Whitechapel with her last Tuesday, and I really forgot all about it. We were to have played a duet together—three duets, I believe. I don’t know what she will say to me. I am far too frightened to call.”

“Oh, I will make your peace with my aunt. She is quite devoted to you. And I don’t think it really matters about your not being there. The audience probably thought it was a duet. When Aunt Agatha sits down to the piano, she makes quite enough noise for two people.”

“That is very horrid to her, and not very nice to me,” answered Dorian, laughing.

Lord Henry looked at him. Yes, he was certainly wonderfully handsome, with his finely curved scarlet lips, his frank blue eyes, his crisp gold hair. There was something in his face that made one trust him at once. All the candour of youth was there, as well as all youth’s passionate purity. One felt that he had kept himself unspotted from the world. No wonder Basil Hallward worshipped him.

“You are too charming to go in for philanthropy, Mr. Gray—far too charming.” And Lord Henry flung himself down on the divan and opened his cigarette-case.

The painter had been busy mixing his colours and getting his brushes ready. He was looking worried, and when he heard Lord Henry’s last remark, he glanced at him, hesitated for a moment, and then said, “Harry, I want to finish this picture to-day. Would you think it awfully rude of me if I asked you to go away?”

Lord Henry smiled and looked at Dorian Gray. “Am I to go, Mr. Gray?” he asked.

“Oh, please don’t, Lord Henry. I see that Basil is in one of his sulky moods, and I can’t bear him when he sulks. Besides, I want you to tell me why I should not go in for philanthropy.”

“I don’t know that I shall tell you that, Mr. Gray. It is so tedious a subject that one would have to talk seriously about it. But I certainly shall not run away, now that you have asked me to stop. You don’t really mind, Basil, do you? You have often told me that you liked your sitters to have some one to chat to.”

Hallward bit his lip. “If Dorian wishes it, of course you must stay. Dorian’s whims are laws to everybody, except himself.”

Lord Henry took up his hat and gloves. “You are very pressing, Basil, but I am afraid I must go. I have promised to meet a man at the Orleans. Good-bye, Mr. Gray. Come and see me some afternoon in Curzon Street. I am nearly always at home at five o’clock. Write to me when you are coming. I should be sorry to miss you.”

“Basil,” cried Dorian Gray, “if Lord Henry Wotton goes, I shall go, too. You never open your lips while you are painting, and it is horribly dull standing on a platform and trying to look pleasant. Ask him to stay. I insist upon it.”

“Stay, Harry, to oblige Dorian, and to oblige me,” said Hallward, gazing intently at his picture. “It is quite true, I never talk when I am working, and never listen either, and it must be dreadfully tedious for my unfortunate sitters. I beg you to stay.”

“But what about my man at the Orleans?”

The painter laughed. “I don’t think there will be any difficulty about that. Sit down again, Harry. And now, Dorian, get up on the platform, and don’t move about too much, or pay any attention to what Lord Henry says. He has a very bad influence over all his friends, with the single exception of myself.”

Dorian Gray stepped up on the dais with the air of a young Greek martyr, and made a little moue of discontent to Lord Henry, to whom he had rather taken a fancy. He was so unlike Basil. They made a delightful contrast. And he had such a beautiful voice. After a few moments he said to him, “Have you really a very bad influence, Lord Henry? As bad as Basil says?”

“There is no such thing as a good influence, Mr. Gray. All influence is immoral—immoral from the scientific point of view.”

“Why?”

“Because to influence a person is to give him one’s own soul. He does not think his natural thoughts, or burn with his natural passions. His virtues are not real to him. His sins, if there are such things as sins, are borrowed. He becomes an echo of some one else’s music, an actor of a part that has not been written for him. The aim of life is self-development. To realize one’s nature perfectly—that is what each of us is here for. People are afraid of themselves, nowadays. They have forgotten the highest of all duties, the duty that one owes to one’s self. Of course, they are charitable. They feed the hungry and clothe the beggar. But their own souls starve, and are naked. Courage has gone out of our race. Perhaps we never really had it. The terror of society, which is the basis of morals, the terror of God, which is the secret of religion—these are the two things that govern us. And yet—”

“Just turn your head a little more to the right, Dorian, like a good boy,” said the painter, deep in his work and conscious only that a look had come into the lad’s face that he had never seen there before.

“And yet,” continued Lord Henry, in his low, musical voice, and with that graceful wave of the hand that was always so characteristic of him, and that he had even in his Eton days, “I believe that if one man were to live out his life fully and completely, were to give form to every feeling, expression to every thought, reality to every dream—I believe that the world would gain such a fresh impulse of joy that we would forget all the maladies of mediævalism, and return to the Hellenic ideal—to something finer, richer than the Hellenic ideal, it may be. But the bravest man amongst us is afraid of himself. The mutilation of the savage has its tragic survival in the self-denial that mars our lives. We are punished for our refusals. Every impulse that we strive to strangle broods in the mind and poisons us. The body sins once, and has done with its sin, for action is a mode of purification. Nothing remains then but the recollection of a pleasure, or the luxury of a regret. The only way to get rid of a temptation is to yield to it. Resist it, and your soul grows sick with longing for the things it has forbidden to itself, with desire for what its monstrous laws have made monstrous and unlawful. It has been said that the great events of the world take place in the brain. It is in the brain, and the brain only, that the great sins of the world take place also. You, Mr. Gray, you yourself, with your rose-red youth and your rose-white boyhood, you have had passions that have made you afraid, thoughts that have filled you with terror, day-dreams and sleeping dreams whose mere memory might stain your cheek with shame—”

“Stop!” faltered Dorian Gray, “stop! you bewilder me. I don’t know what to say. There is some answer to you, but I cannot find it. Don’t speak. Let me think. Or, rather, let me try not to think.”

For nearly ten minutes he stood there, motionless, with parted lips and eyes strangely bright. He was dimly conscious that entirely fresh influences were at work within him. Yet they seemed to him to have come really from himself. The few words that Basil’s friend had said to him—words spoken by chance, no doubt, and with wilful paradox in them—had touched some secret chord that had never been touched before, but that he felt was now vibrating and throbbing to curious pulses.

Music had stirred him like that. Music had troubled him many times. But music was not articulate. It was not a new world, but rather another chaos, that it created in us. Words! Mere words! How terrible they were! How clear, and vivid, and cruel! One could not escape from them. And yet what a subtle magic there was in them! They seemed to be able to give a plastic form to formless things, and to have a music of their own as sweet as that of viol or of lute. Mere words! Was there anything so real as words?

Yes; there had been things in his boyhood that he had not understood. He understood them now. Life suddenly became fiery-coloured to him. It seemed to him that he had been walking in fire. Why had he not known it?

With his subtle smile, Lord Henry watched him. He knew the precise psychological moment when to say nothing. He felt intensely interested. He was amazed at the sudden impression that his words had produced, and, remembering a book that he had read when he was sixteen, a book which had revealed to him much that he had not known before, he wondered whether Dorian Gray was passing through a similar experience. He had merely shot an arrow into the air. Had it hit the mark? How fascinating the lad was!

Hallward painted away with that marvellous bold touch of his, that had the true refinement and perfect delicacy that in art, at any rate comes only from strength. He was unconscious of the silence.

“Basil, I am tired of standing,” cried Dorian Gray suddenly. “I must go out and sit in the garden. The air is stifling here.”

“My dear fellow, I am so sorry. When I am painting, I can’t think of anything else. But you never sat better. You were perfectly still. And I have caught the effect I wanted—the half-parted lips and the bright look in the eyes. I don’t know what Harry has been saying to you, but he has certainly made you have the most wonderful expression. I suppose he has been paying you compliments. You mustn’t believe a word that he says.”

“He has certainly not been paying me compliments. Perhaps that is the reason that I don’t believe anything he has told me.”

“You know you believe it all,” said Lord Henry, looking at him with his dreamy languorous eyes. “I will go out to the garden with you. It is horribly hot in the studio. Basil, let us have something iced to drink, something with strawberries in it.”

“Certainly, Harry. Just touch the bell, and when Parker comes I will tell him what you want. I have got to work up this background, so I will join you later on. Don’t keep Dorian too long. I have never been in better form for painting than I am to-day. This is going to be my masterpiece. It is my masterpiece as it stands.”

Lord Henry went out to the garden and found Dorian Gray burying his face in the great cool lilac-blossoms, feverishly drinking in their perfume as if it had been wine. He came close to him and put his hand upon his shoulder. “You are quite right to do that,” he murmured. “Nothing can cure the soul but the senses, just as nothing can cure the senses but the soul.”

The lad started and drew back. He was bareheaded, and the leaves had tossed his rebellious curls and tangled all their gilded threads. There was a look of fear in his eyes, such as people have when they are suddenly awakened. His finely chiselled nostrils quivered, and some hidden nerve shook the scarlet of his lips and left them trembling.

“Yes,” continued Lord Henry, “that is one of the great secrets of life—to cure the soul by means of the senses, and the senses by means of the soul. You are a wonderful creation. You know more than you think you know, just as you know less than you want to know.”

Dorian Gray frowned and turned his head away. He could not help liking the tall, graceful young man who was standing by him. His romantic, olive-coloured face and worn expression interested him. There was something in his low languid voice that was absolutely fascinating. His cool, white, flowerlike hands, even, had a curious charm. They moved, as he spoke, like music, and seemed to have a language of their own. But he felt afraid of him, and ashamed of being afraid. Why had it been left for a stranger to reveal him to himself? He had known Basil Hallward for months, but the friendship between them had never altered him. Suddenly there had come some one across his life who seemed to have disclosed to him life’s mystery. And, yet, what was there to be afraid of? He was not a schoolboy or a girl. It was absurd to be frightened.

“Let us go and sit in the shade,” said Lord Henry. “Parker has brought out the drinks, and if you stay any longer in this glare, you will be quite spoiled, and Basil will never paint you again. You really must not allow yourself to become sunburnt. It would be unbecoming.”

“What can it matter?” cried Dorian Gray, laughing, as he sat down on the seat at the end of the garden.

“It should matter everything to you, Mr. Gray.”

“Why?”

“Because you have the most marvellous youth, and youth is the one thing worth having.”

“I don’t feel that, Lord Henry.”

“No, you don’t feel it now. Some day, when you are old and wrinkled and ugly, when thought has seared your forehead with its lines, and passion branded your lips with its hideous fires, you will feel it, you will feel it terribly. Now, wherever you go, you charm the world. Will it always be so? ... You have a wonderfully beautiful face, Mr. Gray. Don’t frown. You have. And beauty is a form of genius—is higher, indeed, than genius, as it needs no explanation. It is of the great facts of the world, like sunlight, or spring-time, or the reflection in dark waters of that silver shell we call the moon. It cannot be questioned. It has its divine right of sovereignty. It makes princes of those who have it. You smile? Ah! when you have lost it you won’t smile.... People say sometimes that beauty is only superficial. That may be so, but at least it is not so superficial as thought is. To me, beauty is the wonder of wonders. It is only shallow people who do not judge by appearances. The true mystery of the world is the visible, not the invisible.... Yes, Mr. Gray, the gods have been good to you. But what the gods give they quickly take away. You have only a few years in which to live really, perfectly, and fully. When your youth goes, your beauty will go with it, and then you will suddenly discover that there are no triumphs left for you, or have to content yourself with those mean triumphs that the memory of your past will make more bitter than defeats. Every month as it wanes brings you nearer to something dreadful. Time is jealous of you, and wars against your lilies and your roses. You will become sallow, and hollow-cheeked, and dull-eyed. You will suffer horribly.... Ah! realize your youth while you have it. Don’t squander the gold of your days, listening to the tedious, trying to improve the hopeless failure, or giving away your life to the ignorant, the common, and the vulgar. These are the sickly aims, the false ideals, of our age. Live! Live the wonderful life that is in you! Let nothing be lost upon you. Be always searching for new sensations. Be afraid of nothing.... A new Hedonism—that is what our century wants. You might be its visible symbol. With your personality there is nothing you could not do. The world belongs to you for a season.... The moment I met you I saw that you were quite unconscious of what you really are, of what you really might be. There was so much in you that charmed me that I felt I must tell you something about yourself. I thought how tragic it would be if you were wasted. For there is such a little time that your youth will last—such a little time. The common hill-flowers wither, but they blossom again. The laburnum will be as yellow next June as it is now. In a month there will be purple stars on the clematis, and year after year the green night of its leaves will hold its purple stars. But we never get back our youth. The pulse of joy that beats in us at twenty becomes sluggish. Our limbs fail, our senses rot. We degenerate into hideous puppets, haunted by the memory of the passions of which we were too much afraid, and the exquisite temptations that we had not the courage to yield to. Youth! Youth! There is absolutely nothing in the world but youth!”

Dorian Gray listened, open-eyed and wondering. The spray of lilac fell from his hand upon the gravel. A furry bee came and buzzed round it for a moment. Then it began to scramble all over the oval stellated globe of the tiny blossoms. He watched it with that strange interest in trivial things that we try to develop when things of high import make us afraid, or when we are stirred by some new emotion for which we cannot find expression, or when some thought that terrifies us lays sudden siege to the brain and calls on us to yield. After a time the bee flew away. He saw it creeping into the stained trumpet of a Tyrian convolvulus. The flower seemed to quiver, and then swayed gently to and fro.

Suddenly the painter appeared at the door of the studio and made staccato signs for them to come in. They turned to each other and smiled.

“I am waiting,” he cried. “Do come in. The light is quite perfect, and you can bring your drinks.”

They rose up and sauntered down the walk together. Two green-and-white butterflies fluttered past them, and in the pear-tree at the corner of the garden a thrush began to sing.

“You are glad you have met me, Mr. Gray,” said Lord Henry, looking at him.

“Yes, I am glad now. I wonder shall I always be glad?”

“Always! That is a dreadful word. It makes me shudder when I hear it. Women are so fond of using it. They spoil every romance by trying to make it last for ever. It is a meaningless word, too. The only difference between a caprice and a lifelong passion is that the caprice lasts a little longer.”

As they entered the studio, Dorian Gray put his hand upon Lord Henry’s arm. “In that case, let our friendship be a caprice,” he murmured, flushing at his own boldness, then stepped up on the platform and resumed his pose.

Lord Henry flung himself into a large wicker arm-chair and watched him. The sweep and dash of the brush on the canvas made the only sound that broke the stillness, except when, now and then, Hallward stepped back to look at his work from a distance. In the slanting beams that streamed through the open doorway the dust danced and was golden. The heavy scent of the roses seemed to brood over everything.

After about a quarter of an hour Hallward stopped painting, looked for a long time at Dorian Gray, and then for a long time at the picture, biting the end of one of his huge brushes and frowning. “It is quite finished,” he cried at last, and stooping down he wrote his name in long vermilion letters on the left-hand corner of the canvas.

Lord Henry came over and examined the picture. It was certainly a wonderful work of art, and a wonderful likeness as well.

“My dear fellow, I congratulate you most warmly,” he said. “It is the finest portrait of modern times. Mr. Gray, come over and look at yourself.”

The lad started, as if awakened from some dream.

“Is it really finished?” he murmured, stepping down from the platform.

“Quite finished,” said the painter. “And you have sat splendidly to-day. I am awfully obliged to you.”

“That is entirely due to me,” broke in Lord Henry. “Isn’t it, Mr. Gray?”

Dorian made no answer, but passed listlessly in front of his picture and turned towards it. When he saw it he drew back, and his cheeks flushed for a moment with pleasure. A look of joy came into his eyes, as if he had recognized himself for the first time. He stood there motionless and in wonder, dimly conscious that Hallward was speaking to him, but not catching the meaning of his words. The sense of his own beauty came on him like a revelation. He had never felt it before. Basil Hallward’s compliments had seemed to him to be merely the charming exaggeration of friendship. He had listened to them, laughed at them, forgotten them. They had not influenced his nature. Then had come Lord Henry Wotton with his strange panegyric on youth, his terrible warning of its brevity. That had stirred him at the time, and now, as he stood gazing at the shadow of his own loveliness, the full reality of the description flashed across him. Yes, there would be a day when his face would be wrinkled and wizen, his eyes dim and colourless, the grace of his figure broken and deformed. The scarlet would pass away from his lips and the gold steal from his hair. The life that was to make his soul would mar his body. He would become dreadful, hideous, and uncouth.

As he thought of it, a sharp pang of pain struck through him like a knife and made each delicate fibre of his nature quiver. His eyes deepened into amethyst, and across them came a mist of tears. He felt as if a hand of ice had been laid upon his heart.

“Don’t you like it?” cried Hallward at last, stung a little by the lad’s silence, not understanding what it meant.

“Of course he likes it,” said Lord Henry. “Who wouldn’t like it? It is one of the greatest things in modern art. I will give you anything you like to ask for it. I must have it.”

“It is not my property, Harry.”

“Whose property is it?”

“Dorian’s, of course,” answered the painter.

“He is a very lucky fellow.”

“How sad it is!” murmured Dorian Gray with his eyes still fixed upon his own portrait. “How sad it is! I shall grow old, and horrible, and dreadful. But this picture will remain always young. It will never be older than this particular day of June.... If it were only the other way! If it were I who was to be always young, and the picture that was to grow old! For that—for that—I would give everything! Yes, there is nothing in the whole world I would not give! I would give my soul for that!”

“You would hardly care for such an arrangement, Basil,” cried Lord Henry, laughing. “It would be rather hard lines on your work.”

“I should object very strongly, Harry,” said Hallward.

Dorian Gray turned and looked at him. “I believe you would, Basil. You like your art better than your friends. I am no more to you than a green bronze figure. Hardly as much, I dare say.”

The painter stared in amazement. It was so unlike Dorian to speak like that. What had happened? He seemed quite angry. His face was flushed and his cheeks burning.

“Yes,” he continued, “I am less to you than your ivory Hermes or your silver Faun. You will like them always. How long will you like me? Till I have my first wrinkle, I suppose. I know, now, that when one loses one’s good looks, whatever they may be, one loses everything. Your picture has taught me that. Lord Henry Wotton is perfectly right. Youth is the only thing worth having. When I find that I am growing old, I shall kill myself.”

Hallward turned pale and caught his hand. “Dorian! Dorian!” he cried, “don’t talk like that. I have never had such a friend as you, and I shall never have such another. You are not jealous of material things, are you?—you who are finer than any of them!”

“I am jealous of everything whose beauty does not die. I am jealous of the portrait you have painted of me. Why should it keep what I must lose? Every moment that passes takes something from me and gives something to it. Oh, if it were only the other way! If the picture could change, and I could be always what I am now! Why did you paint it? It will mock me some day—mock me horribly!” The hot tears welled into his eyes; he tore his hand away and, flinging himself on the divan, he buried his face in the cushions, as though he was praying.

“This is your doing, Harry,” said the painter bitterly.

Lord Henry shrugged his shoulders. “It is the real Dorian Gray—that is all.”

“It is not.”

“If it is not, what have I to do with it?”

“You should have gone away when I asked you,” he muttered.

“I stayed when you asked me,” was Lord Henry’s answer.

“Harry, I can’t quarrel with my two best friends at once, but between you both you have made me hate the finest piece of work I have ever done, and I will destroy it. What is it but canvas and colour? I will not let it come across our three lives and mar them.”

Dorian Gray lifted his golden head from the pillow, and with pallid face and tear-stained eyes, looked at him as he walked over to the deal painting-table that was set beneath the high curtained window. What was he doing there? His fingers were straying about among the litter of tin tubes and dry brushes, seeking for something. Yes, it was for the long palette-knife, with its thin blade of lithe steel. He had found it at last. He was going to rip up the canvas.

With a stifled sob the lad leaped from the couch, and, rushing over to Hallward, tore the knife out of his hand, and flung it to the end of the studio. “Don’t, Basil, don’t!” he cried. “It would be murder!”

“I am glad you appreciate my work at last, Dorian,” said the painter coldly when he had recovered from his surprise. “I never thought you would.”

“Appreciate it? I am in love with it, Basil. It is part of myself. I feel that.”

“Well, as soon as you are dry, you shall be varnished, and framed, and sent home. Then you can do what you like with yourself.” And he walked across the room and rang the bell for tea. “You will have tea, of course, Dorian? And so will you, Harry? Or do you object to such simple pleasures?”

“I adore simple pleasures,” said Lord Henry. “They are the last refuge of the complex. But I don’t like scenes, except on the stage. What absurd fellows you are, both of you! I wonder who it was defined man as a rational animal. It was the most premature definition ever given. Man is many things, but he is not rational. I am glad he is not, after all—though I wish you chaps would not squabble over the picture. You had much better let me have it, Basil. This silly boy doesn’t really want it, and I really do.”

“If you let any one have it but me, Basil, I shall never forgive you!” cried Dorian Gray; “and I don’t allow people to call me a silly boy.”

“You know the picture is yours, Dorian. I gave it to you before it existed.”

“And you know you have been a little silly, Mr. Gray, and that you don’t really object to being reminded that you are extremely young.”

“I should have objected very strongly this morning, Lord Henry.”

“Ah! this morning! You have lived since then.”

There came a knock at the door, and the butler entered with a laden tea-tray and set it down upon a small Japanese table. There was a rattle of cups and saucers and the hissing of a fluted Georgian urn. Two globe-shaped china dishes were brought in by a page. Dorian Gray went over and poured out the tea. The two men sauntered languidly to the table and examined what was under the covers.

“Let us go to the theatre to-night,” said Lord Henry. “There is sure to be something on, somewhere. I have promised to dine at White’s, but it is only with an old friend, so I can send him a wire to say that I am ill, or that I am prevented from coming in consequence of a subsequent engagement. I think that would be a rather nice excuse: it would have all the surprise of candour.”

“It is such a bore putting on one’s dress-clothes,” muttered Hallward. “And, when one has them on, they are so horrid.”

“Yes,” answered Lord Henry dreamily, “the costume of the nineteenth century is detestable. It is so sombre, so depressing. Sin is the only real colour-element left in modern life.”

“You really must not say things like that before Dorian, Harry.”

“Before which Dorian? The one who is pouring out tea for us, or the one in the picture?”

“Before either.”

“I should like to come to the theatre with you, Lord Henry,” said the lad.

“Then you shall come; and you will come, too, Basil, won’t you?”

“I can’t, really. I would sooner not. I have a lot of work to do.”

“Well, then, you and I will go alone, Mr. Gray.”

“I should like that awfully.”

The painter bit his lip and walked over, cup in hand, to the picture. “I shall stay with the real Dorian,” he said, sadly.

“Is it the real Dorian?” cried the original of the portrait, strolling across to him. “Am I really like that?”

“Yes; you are just like that.”

“How wonderful, Basil!”

“At least you are like it in appearance. But it will never alter,” sighed Hallward. “That is something.”

“What a fuss people make about fidelity!” exclaimed Lord Henry. “Why, even in love it is purely a question for physiology. It has nothing to do with our own will. Young men want to be faithful, and are not; old men want to be faithless, and cannot: that is all one can say.”

“Don’t go to the theatre to-night, Dorian,” said Hallward. “Stop and dine with me.”

“I can’t, Basil.”

“Why?”

“Because I have promised Lord Henry Wotton to go with him.”

“He won’t like you the better for keeping your promises. He always breaks his own. I beg you not to go.”

Dorian Gray laughed and shook his head.

“I entreat you.”

The lad hesitated, and looked over at Lord Henry, who was watching them from the tea-table with an amused smile.

“I must go, Basil,” he answered.

“Very well,” said Hallward, and he went over and laid down his cup on the tray. “It is rather late, and, as you have to dress, you had better lose no time. Good-bye, Harry. Good-bye, Dorian. Come and see me soon. Come to-morrow.”

“Certainly.”

“You won’t forget?”

“No, of course not,” cried Dorian.

“And ... Harry!”

“Yes, Basil?”

“Remember what I asked you, when we were in the garden this morning.”

“I have forgotten it.”

“I trust you.”

“I wish I could trust myself,” said Lord Henry, laughing. “Come, Mr. Gray, my hansom is outside, and I can drop you at your own place. Good-bye, Basil. It has been a most interesting afternoon.”

As the door closed behind them, the painter flung himself down on a sofa, and a look of pain came into his face.$kitap$, 2240) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 2, $kitap$Chapter III$kitap$, $kitap$At half-past twelve next day Lord Henry Wotton strolled from Curzon Street over to the Albany to call on his uncle, Lord Fermor, a genial if somewhat rough-mannered old bachelor, whom the outside world called selfish because it derived no particular benefit from him, but who was considered generous by Society as he fed the people who amused him. His father had been our ambassador at Madrid when Isabella was young and Prim unthought of, but had retired from the diplomatic service in a capricious moment of annoyance on not being offered the Embassy at Paris, a post to which he considered that he was fully entitled by reason of his birth, his indolence, the good English of his dispatches, and his inordinate passion for pleasure. The son, who had been his father’s secretary, had resigned along with his chief, somewhat foolishly as was thought at the time, and on succeeding some months later to the title, had set himself to the serious study of the great aristocratic art of doing absolutely nothing. He had two large town houses, but preferred to live in chambers as it was less trouble, and took most of his meals at his club. He paid some attention to the management of his collieries in the Midland counties, excusing himself for this taint of industry on the ground that the one advantage of having coal was that it enabled a gentleman to afford the decency of burning wood on his own hearth. In politics he was a Tory, except when the Tories were in office, during which period he roundly abused them for being a pack of Radicals. He was a hero to his valet, who bullied him, and a terror to most of his relations, whom he bullied in turn. Only England could have produced him, and he always said that the country was going to the dogs. His principles were out of date, but there was a good deal to be said for his prejudices.

When Lord Henry entered the room, he found his uncle sitting in a rough shooting-coat, smoking a cheroot and grumbling over The Times. “Well, Harry,” said the old gentleman, “what brings you out so early? I thought you dandies never got up till two, and were not visible till five.”

“Pure family affection, I assure you, Uncle George. I want to get something out of you.”

“Money, I suppose,” said Lord Fermor, making a wry face. “Well, sit down and tell me all about it. Young people, nowadays, imagine that money is everything.”

“Yes,” murmured Lord Henry, settling his button-hole in his coat; “and when they grow older they know it. But I don’t want money. It is only people who pay their bills who want that, Uncle George, and I never pay mine. Credit is the capital of a younger son, and one lives charmingly upon it. Besides, I always deal with Dartmoor’s tradesmen, and consequently they never bother me. What I want is information: not useful information, of course; useless information.”

“Well, I can tell you anything that is in an English Blue Book, Harry, although those fellows nowadays write a lot of nonsense. When I was in the Diplomatic, things were much better. But I hear they let them in now by examination. What can you expect? Examinations, sir, are pure humbug from beginning to end. If a man is a gentleman, he knows quite enough, and if he is not a gentleman, whatever he knows is bad for him.”

“Mr. Dorian Gray does not belong to Blue Books, Uncle George,” said Lord Henry languidly.

“Mr. Dorian Gray? Who is he?” asked Lord Fermor, knitting his bushy white eyebrows.

“That is what I have come to learn, Uncle George. Or rather, I know who he is. He is the last Lord Kelso’s grandson. His mother was a Devereux, Lady Margaret Devereux. I want you to tell me about his mother. What was she like? Whom did she marry? You have known nearly everybody in your time, so you might have known her. I am very much interested in Mr. Gray at present. I have only just met him.”

“Kelso’s grandson!” echoed the old gentleman. “Kelso’s grandson! ... Of course.... I knew his mother intimately. I believe I was at her christening. She was an extraordinarily beautiful girl, Margaret Devereux, and made all the men frantic by running away with a penniless young fellow—a mere nobody, sir, a subaltern in a foot regiment, or something of that kind. Certainly. I remember the whole thing as if it happened yesterday. The poor chap was killed in a duel at Spa a few months after the marriage. There was an ugly story about it. They said Kelso got some rascally adventurer, some Belgian brute, to insult his son-in-law in public—paid him, sir, to do it, paid him—and that the fellow spitted his man as if he had been a pigeon. The thing was hushed up, but, egad, Kelso ate his chop alone at the club for some time afterwards. He brought his daughter back with him, I was told, and she never spoke to him again. Oh, yes; it was a bad business. The girl died, too, died within a year. So she left a son, did she? I had forgotten that. What sort of boy is he? If he is like his mother, he must be a good-looking chap.”

“He is very good-looking,” assented Lord Henry.

“I hope he will fall into proper hands,” continued the old man. “He should have a pot of money waiting for him if Kelso did the right thing by him. His mother had money, too. All the Selby property came to her, through her grandfather. Her grandfather hated Kelso, thought him a mean dog. He was, too. Came to Madrid once when I was there. Egad, I was ashamed of him. The Queen used to ask me about the English noble who was always quarrelling with the cabmen about their fares. They made quite a story of it. I didn’t dare show my face at Court for a month. I hope he treated his grandson better than he did the jarvies.”

“I don’t know,” answered Lord Henry. “I fancy that the boy will be well off. He is not of age yet. He has Selby, I know. He told me so. And ... his mother was very beautiful?”

“Margaret Devereux was one of the loveliest creatures I ever saw, Harry. What on earth induced her to behave as she did, I never could understand. She could have married anybody she chose. Carlington was mad after her. She was romantic, though. All the women of that family were. The men were a poor lot, but, egad! the women were wonderful. Carlington went on his knees to her. Told me so himself. She laughed at him, and there wasn’t a girl in London at the time who wasn’t after him. And by the way, Harry, talking about silly marriages, what is this humbug your father tells me about Dartmoor wanting to marry an American? Ain’t English girls good enough for him?”

“It is rather fashionable to marry Americans just now, Uncle George.”

“I’ll back English women against the world, Harry,” said Lord Fermor, striking the table with his fist.

“The betting is on the Americans.”

“They don’t last, I am told,” muttered his uncle.

“A long engagement exhausts them, but they are capital at a steeplechase. They take things flying. I don’t think Dartmoor has a chance.”

“Who are her people?” grumbled the old gentleman. “Has she got any?”

Lord Henry shook his head. “American girls are as clever at concealing their parents, as English women are at concealing their past,” he said, rising to go.

“They are pork-packers, I suppose?”

“I hope so, Uncle George, for Dartmoor’s sake. I am told that pork-packing is the most lucrative profession in America, after politics.”

“Is she pretty?”

“She behaves as if she was beautiful. Most American women do. It is the secret of their charm.”

“Why can’t these American women stay in their own country? They are always telling us that it is the paradise for women.”

“It is. That is the reason why, like Eve, they are so excessively anxious to get out of it,” said Lord Henry. “Good-bye, Uncle George. I shall be late for lunch, if I stop any longer. Thanks for giving me the information I wanted. I always like to know everything about my new friends, and nothing about my old ones.”

“Where are you lunching, Harry?”

“At Aunt Agatha’s. I have asked myself and Mr. Gray. He is her latest protégé.”

“Humph! tell your Aunt Agatha, Harry, not to bother me any more with her charity appeals. I am sick of them. Why, the good woman thinks that I have nothing to do but to write cheques for her silly fads.”

“All right, Uncle George, I’ll tell her, but it won’t have any effect. Philanthropic people lose all sense of humanity. It is their distinguishing characteristic.”

The old gentleman growled approvingly and rang the bell for his servant. Lord Henry passed up the low arcade into Burlington Street and turned his steps in the direction of Berkeley Square.

So that was the story of Dorian Gray’s parentage. Crudely as it had been told to him, it had yet stirred him by its suggestion of a strange, almost modern romance. A beautiful woman risking everything for a mad passion. A few wild weeks of happiness cut short by a hideous, treacherous crime. Months of voiceless agony, and then a child born in pain. The mother snatched away by death, the boy left to solitude and the tyranny of an old and loveless man. Yes; it was an interesting background. It posed the lad, made him more perfect, as it were. Behind every exquisite thing that existed, there was something tragic. Worlds had to be in travail, that the meanest flower might blow.... And how charming he had been at dinner the night before, as with startled eyes and lips parted in frightened pleasure he had sat opposite to him at the club, the red candleshades staining to a richer rose the wakening wonder of his face. Talking to him was like playing upon an exquisite violin. He answered to every touch and thrill of the bow.... There was something terribly enthralling in the exercise of influence. No other activity was like it. To project one’s soul into some gracious form, and let it tarry there for a moment; to hear one’s own intellectual views echoed back to one with all the added music of passion and youth; to convey one’s temperament into another as though it were a subtle fluid or a strange perfume: there was a real joy in that—perhaps the most satisfying joy left to us in an age so limited and vulgar as our own, an age grossly carnal in its pleasures, and grossly common in its aims.... He was a marvellous type, too, this lad, whom by so curious a chance he had met in Basil’s studio, or could be fashioned into a marvellous type, at any rate. Grace was his, and the white purity of boyhood, and beauty such as old Greek marbles kept for us. There was nothing that one could not do with him. He could be made a Titan or a toy. What a pity it was that such beauty was destined to fade! ... And Basil? From a psychological point of view, how interesting he was! The new manner in art, the fresh mode of looking at life, suggested so strangely by the merely visible presence of one who was unconscious of it all; the silent spirit that dwelt in dim woodland, and walked unseen in open field, suddenly showing herself, Dryadlike and not afraid, because in his soul who sought for her there had been wakened that wonderful vision to which alone are wonderful things revealed; the mere shapes and patterns of things becoming, as it were, refined, and gaining a kind of symbolical value, as though they were themselves patterns of some other and more perfect form whose shadow they made real: how strange it all was! He remembered something like it in history. Was it not Plato, that artist in thought, who had first analyzed it? Was it not Buonarotti who had carved it in the coloured marbles of a sonnet-sequence? But in our own century it was strange.... Yes; he would try to be to Dorian Gray what, without knowing it, the lad was to the painter who had fashioned the wonderful portrait. He would seek to dominate him—had already, indeed, half done so. He would make that wonderful spirit his own. There was something fascinating in this son of love and death.

Suddenly he stopped and glanced up at the houses. He found that he had passed his aunt’s some distance, and, smiling to himself, turned back. When he entered the somewhat sombre hall, the butler told him that they had gone in to lunch. He gave one of the footmen his hat and stick and passed into the dining-room.

“Late as usual, Harry,” cried his aunt, shaking her head at him.

He invented a facile excuse, and having taken the vacant seat next to her, looked round to see who was there. Dorian bowed to him shyly from the end of the table, a flush of pleasure stealing into his cheek. Opposite was the Duchess of Harley, a lady of admirable good-nature and good temper, much liked by every one who knew her, and of those ample architectural proportions that in women who are not duchesses are described by contemporary historians as stoutness. Next to her sat, on her right, Sir Thomas Burdon, a Radical member of Parliament, who followed his leader in public life and in private life followed the best cooks, dining with the Tories and thinking with the Liberals, in accordance with a wise and well-known rule. The post on her left was occupied by Mr. Erskine of Treadley, an old gentleman of considerable charm and culture, who had fallen, however, into bad habits of silence, having, as he explained once to Lady Agatha, said everything that he had to say before he was thirty. His own neighbour was Mrs. Vandeleur, one of his aunt’s oldest friends, a perfect saint amongst women, but so dreadfully dowdy that she reminded one of a badly bound hymn-book. Fortunately for him she had on the other side Lord Faudel, a most intelligent middle-aged mediocrity, as bald as a ministerial statement in the House of Commons, with whom she was conversing in that intensely earnest manner which is the one unpardonable error, as he remarked once himself, that all really good people fall into, and from which none of them ever quite escape.

“We are talking about poor Dartmoor, Lord Henry,” cried the duchess, nodding pleasantly to him across the table. “Do you think he will really marry this fascinating young person?”

“I believe she has made up her mind to propose to him, Duchess.”

“How dreadful!” exclaimed Lady Agatha. “Really, some one should interfere.”

“I am told, on excellent authority, that her father keeps an American dry-goods store,” said Sir Thomas Burdon, looking supercilious.

“My uncle has already suggested pork-packing, Sir Thomas.”

“Dry-goods! What are American dry-goods?” asked the duchess, raising her large hands in wonder and accentuating the verb.

“American novels,” answered Lord Henry, helping himself to some quail.

The duchess looked puzzled.

“Don’t mind him, my dear,” whispered Lady Agatha. “He never means anything that he says.”

“When America was discovered,” said the Radical member—and he began to give some wearisome facts. Like all people who try to exhaust a subject, he exhausted his listeners. The duchess sighed and exercised her privilege of interruption. “I wish to goodness it never had been discovered at all!” she exclaimed. “Really, our girls have no chance nowadays. It is most unfair.”

“Perhaps, after all, America never has been discovered,” said Mr. Erskine; “I myself would say that it had merely been detected.”

“Oh! but I have seen specimens of the inhabitants,” answered the duchess vaguely. “I must confess that most of them are extremely pretty. And they dress well, too. They get all their dresses in Paris. I wish I could afford to do the same.”

“They say that when good Americans die they go to Paris,” chuckled Sir Thomas, who had a large wardrobe of Humour’s cast-off clothes.

“Really! And where do bad Americans go to when they die?” inquired the duchess.

“They go to America,” murmured Lord Henry.

Sir Thomas frowned. “I am afraid that your nephew is prejudiced against that great country,” he said to Lady Agatha. “I have travelled all over it in cars provided by the directors, who, in such matters, are extremely civil. I assure you that it is an education to visit it.”

“But must we really see Chicago in order to be educated?” asked Mr. Erskine plaintively. “I don’t feel up to the journey.”

Sir Thomas waved his hand. “Mr. Erskine of Treadley has the world on his shelves. We practical men like to see things, not to read about them. The Americans are an extremely interesting people. They are absolutely reasonable. I think that is their distinguishing characteristic. Yes, Mr. Erskine, an absolutely reasonable people. I assure you there is no nonsense about the Americans.”

“How dreadful!” cried Lord Henry. “I can stand brute force, but brute reason is quite unbearable. There is something unfair about its use. It is hitting below the intellect.”

“I do not understand you,” said Sir Thomas, growing rather red.

“I do, Lord Henry,” murmured Mr. Erskine, with a smile.

“Paradoxes are all very well in their way....” rejoined the baronet.

“Was that a paradox?” asked Mr. Erskine. “I did not think so. Perhaps it was. Well, the way of paradoxes is the way of truth. To test reality we must see it on the tight rope. When the verities become acrobats, we can judge them.”

“Dear me!” said Lady Agatha, “how you men argue! I am sure I never can make out what you are talking about. Oh! Harry, I am quite vexed with you. Why do you try to persuade our nice Mr. Dorian Gray to give up the East End? I assure you he would be quite invaluable. They would love his playing.”

“I want him to play to me,” cried Lord Henry, smiling, and he looked down the table and caught a bright answering glance.

“But they are so unhappy in Whitechapel,” continued Lady Agatha.

“I can sympathize with everything except suffering,” said Lord Henry, shrugging his shoulders. “I cannot sympathize with that. It is too ugly, too horrible, too distressing. There is something terribly morbid in the modern sympathy with pain. One should sympathize with the colour, the beauty, the joy of life. The less said about life’s sores, the better.”

“Still, the East End is a very important problem,” remarked Sir Thomas with a grave shake of the head.

“Quite so,” answered the young lord. “It is the problem of slavery, and we try to solve it by amusing the slaves.”

The politician looked at him keenly. “What change do you propose, then?” he asked.

Lord Henry laughed. “I don’t desire to change anything in England except the weather,” he answered. “I am quite content with philosophic contemplation. But, as the nineteenth century has gone bankrupt through an over-expenditure of sympathy, I would suggest that we should appeal to science to put us straight. The advantage of the emotions is that they lead us astray, and the advantage of science is that it is not emotional.”

“But we have such grave responsibilities,” ventured Mrs. Vandeleur timidly.

“Terribly grave,” echoed Lady Agatha.

Lord Henry looked over at Mr. Erskine. “Humanity takes itself too seriously. It is the world’s original sin. If the caveman had known how to laugh, history would have been different.”

“You are really very comforting,” warbled the duchess. “I have always felt rather guilty when I came to see your dear aunt, for I take no interest at all in the East End. For the future I shall be able to look her in the face without a blush.”

“A blush is very becoming, Duchess,” remarked Lord Henry.

“Only when one is young,” she answered. “When an old woman like myself blushes, it is a very bad sign. Ah! Lord Henry, I wish you would tell me how to become young again.”

He thought for a moment. “Can you remember any great error that you committed in your early days, Duchess?” he asked, looking at her across the table.

“A great many, I fear,” she cried.

“Then commit them over again,” he said gravely. “To get back one’s youth, one has merely to repeat one’s follies.”

“A delightful theory!” she exclaimed. “I must put it into practice.”

“A dangerous theory!” came from Sir Thomas’s tight lips. Lady Agatha shook her head, but could not help being amused. Mr. Erskine listened.

“Yes,” he continued, “that is one of the great secrets of life. Nowadays most people die of a sort of creeping common sense, and discover when it is too late that the only things one never regrets are one’s mistakes.”

A laugh ran round the table.

He played with the idea and grew wilful; tossed it into the air and transformed it; let it escape and recaptured it; made it iridescent with fancy and winged it with paradox. The praise of folly, as he went on, soared into a philosophy, and philosophy herself became young, and catching the mad music of pleasure, wearing, one might fancy, her wine-stained robe and wreath of ivy, danced like a Bacchante over the hills of life, and mocked the slow Silenus for being sober. Facts fled before her like frightened forest things. Her white feet trod the huge press at which wise Omar sits, till the seething grape-juice rose round her bare limbs in waves of purple bubbles, or crawled in red foam over the vat’s black, dripping, sloping sides. It was an extraordinary improvisation. He felt that the eyes of Dorian Gray were fixed on him, and the consciousness that amongst his audience there was one whose temperament he wished to fascinate seemed to give his wit keenness and to lend colour to his imagination. He was brilliant, fantastic, irresponsible. He charmed his listeners out of themselves, and they followed his pipe, laughing. Dorian Gray never took his gaze off him, but sat like one under a spell, smiles chasing each other over his lips and wonder growing grave in his darkening eyes.

At last, liveried in the costume of the age, reality entered the room in the shape of a servant to tell the duchess that her carriage was waiting. She wrung her hands in mock despair. “How annoying!” she cried. “I must go. I have to call for my husband at the club, to take him to some absurd meeting at Willis’s Rooms, where he is going to be in the chair. If I am late he is sure to be furious, and I couldn’t have a scene in this bonnet. It is far too fragile. A harsh word would ruin it. No, I must go, dear Agatha. Good-bye, Lord Henry, you are quite delightful and dreadfully demoralizing. I am sure I don’t know what to say about your views. You must come and dine with us some night. Tuesday? Are you disengaged Tuesday?”

“For you I would throw over anybody, Duchess,” said Lord Henry with a bow.

“Ah! that is very nice, and very wrong of you,” she cried; “so mind you come”; and she swept out of the room, followed by Lady Agatha and the other ladies.

When Lord Henry had sat down again, Mr. Erskine moved round, and taking a chair close to him, placed his hand upon his arm.

“You talk books away,” he said; “why don’t you write one?”

“I am too fond of reading books to care to write them, Mr. Erskine. I should like to write a novel certainly, a novel that would be as lovely as a Persian carpet and as unreal. But there is no literary public in England for anything except newspapers, primers, and encyclopaedias. Of all people in the world the English have the least sense of the beauty of literature.”

“I fear you are right,” answered Mr. Erskine. “I myself used to have literary ambitions, but I gave them up long ago. And now, my dear young friend, if you will allow me to call you so, may I ask if you really meant all that you said to us at lunch?”

“I quite forget what I said,” smiled Lord Henry. “Was it all very bad?”

“Very bad indeed. In fact I consider you extremely dangerous, and if anything happens to our good duchess, we shall all look on you as being primarily responsible. But I should like to talk to you about life. The generation into which I was born was tedious. Some day, when you are tired of London, come down to Treadley and expound to me your philosophy of pleasure over some admirable Burgundy I am fortunate enough to possess.”

“I shall be charmed. A visit to Treadley would be a great privilege. It has a perfect host, and a perfect library.”

“You will complete it,” answered the old gentleman with a courteous bow. “And now I must bid good-bye to your excellent aunt. I am due at the Athenaeum. It is the hour when we sleep there.”

“All of you, Mr. Erskine?”

“Forty of us, in forty arm-chairs. We are practising for an English Academy of Letters.”

Lord Henry laughed and rose. “I am going to the park,” he cried.

As he was passing out of the door, Dorian Gray touched him on the arm. “Let me come with you,” he murmured.

“But I thought you had promised Basil Hallward to go and see him,” answered Lord Henry.

“I would sooner come with you; yes, I feel I must come with you. Do let me. And you will promise to talk to me all the time? No one talks so wonderfully as you do.”

“Ah! I have talked quite enough for to-day,” said Lord Henry, smiling. “All I want now is to look at life. You may come and look at it with me, if you care to.”$kitap$, 1768) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 3, $kitap$Chapter IV$kitap$, $kitap$One afternoon, a month later, Dorian Gray was reclining in a luxurious arm-chair, in the little library of Lord Henry’s house in Mayfair. It was, in its way, a very charming room, with its high panelled wainscoting of olive-stained oak, its cream-coloured frieze and ceiling of raised plasterwork, and its brickdust felt carpet strewn with silk, long-fringed Persian rugs. On a tiny satinwood table stood a statuette by Clodion, and beside it lay a copy of Les Cent Nouvelles, bound for Margaret of Valois by Clovis Eve and powdered with the gilt daisies that Queen had selected for her device. Some large blue china jars and parrot-tulips were ranged on the mantelshelf, and through the small leaded panes of the window streamed the apricot-coloured light of a summer day in London.

Lord Henry had not yet come in. He was always late on principle, his principle being that punctuality is the thief of time. So the lad was looking rather sulky, as with listless fingers he turned over the pages of an elaborately illustrated edition of Manon Lescaut that he had found in one of the book-cases. The formal monotonous ticking of the Louis Quatorze clock annoyed him. Once or twice he thought of going away.

At last he heard a step outside, and the door opened. “How late you are, Harry!” he murmured.

“I am afraid it is not Harry, Mr. Gray,” answered a shrill voice.

He glanced quickly round and rose to his feet. “I beg your pardon. I thought—”

“You thought it was my husband. It is only his wife. You must let me introduce myself. I know you quite well by your photographs. I think my husband has got seventeen of them.”

“Not seventeen, Lady Henry?”

“Well, eighteen, then. And I saw you with him the other night at the opera.” She laughed nervously as she spoke, and watched him with her vague forget-me-not eyes. She was a curious woman, whose dresses always looked as if they had been designed in a rage and put on in a tempest. She was usually in love with somebody, and, as her passion was never returned, she had kept all her illusions. She tried to look picturesque, but only succeeded in being untidy. Her name was Victoria, and she had a perfect mania for going to church.

“That was at Lohengrin, Lady Henry, I think?”

“Yes; it was at dear Lohengrin. I like Wagner’s music better than anybody’s. It is so loud that one can talk the whole time without other people hearing what one says. That is a great advantage, don’t you think so, Mr. Gray?”

The same nervous staccato laugh broke from her thin lips, and her fingers began to play with a long tortoise-shell paper-knife.

Dorian smiled and shook his head: “I am afraid I don’t think so, Lady Henry. I never talk during music—at least, during good music. If one hears bad music, it is one’s duty to drown it in conversation.”

“Ah! that is one of Harry’s views, isn’t it, Mr. Gray? I always hear Harry’s views from his friends. It is the only way I get to know of them. But you must not think I don’t like good music. I adore it, but I am afraid of it. It makes me too romantic. I have simply worshipped pianists—two at a time, sometimes, Harry tells me. I don’t know what it is about them. Perhaps it is that they are foreigners. They all are, ain’t they? Even those that are born in England become foreigners after a time, don’t they? It is so clever of them, and such a compliment to art. Makes it quite cosmopolitan, doesn’t it? You have never been to any of my parties, have you, Mr. Gray? You must come. I can’t afford orchids, but I spare no expense in foreigners. They make one’s rooms look so picturesque. But here is Harry! Harry, I came in to look for you, to ask you something—I forget what it was—and I found Mr. Gray here. We have had such a pleasant chat about music. We have quite the same ideas. No; I think our ideas are quite different. But he has been most pleasant. I am so glad I’ve seen him.”

“I am charmed, my love, quite charmed,” said Lord Henry, elevating his dark, crescent-shaped eyebrows and looking at them both with an amused smile. “So sorry I am late, Dorian. I went to look after a piece of old brocade in Wardour Street and had to bargain for hours for it. Nowadays people know the price of everything and the value of nothing.”

“I am afraid I must be going,” exclaimed Lady Henry, breaking an awkward silence with her silly sudden laugh. “I have promised to drive with the duchess. Good-bye, Mr. Gray. Good-bye, Harry. You are dining out, I suppose? So am I. Perhaps I shall see you at Lady Thornbury’s.”

“I dare say, my dear,” said Lord Henry, shutting the door behind her as, looking like a bird of paradise that had been out all night in the rain, she flitted out of the room, leaving a faint odour of frangipanni. Then he lit a cigarette and flung himself down on the sofa.

“Never marry a woman with straw-coloured hair, Dorian,” he said after a few puffs.

“Why, Harry?”

“Because they are so sentimental.”

“But I like sentimental people.”

“Never marry at all, Dorian. Men marry because they are tired; women, because they are curious: both are disappointed.”

“I don’t think I am likely to marry, Harry. I am too much in love. That is one of your aphorisms. I am putting it into practice, as I do everything that you say.”

“Who are you in love with?” asked Lord Henry after a pause.

“With an actress,” said Dorian Gray, blushing.

Lord Henry shrugged his shoulders. “That is a rather commonplace début.”

“You would not say so if you saw her, Harry.”

“Who is she?”

“Her name is Sibyl Vane.”

“Never heard of her.”

“No one has. People will some day, however. She is a genius.”

“My dear boy, no woman is a genius. Women are a decorative sex. They never have anything to say, but they say it charmingly. Women represent the triumph of matter over mind, just as men represent the triumph of mind over morals.”

“Harry, how can you?”

“My dear Dorian, it is quite true. I am analysing women at present, so I ought to know. The subject is not so abstruse as I thought it was. I find that, ultimately, there are only two kinds of women, the plain and the coloured. The plain women are very useful. If you want to gain a reputation for respectability, you have merely to take them down to supper. The other women are very charming. They commit one mistake, however. They paint in order to try and look young. Our grandmothers painted in order to try and talk brilliantly. Rouge and esprit used to go together. That is all over now. As long as a woman can look ten years younger than her own daughter, she is perfectly satisfied. As for conversation, there are only five women in London worth talking to, and two of these can’t be admitted into decent society. However, tell me about your genius. How long have you known her?”

“Ah! Harry, your views terrify me.”

“Never mind that. How long have you known her?”

“About three weeks.”

“And where did you come across her?”

“I will tell you, Harry, but you mustn’t be unsympathetic about it. After all, it never would have happened if I had not met you. You filled me with a wild desire to know everything about life. For days after I met you, something seemed to throb in my veins. As I lounged in the park, or strolled down Piccadilly, I used to look at every one who passed me and wonder, with a mad curiosity, what sort of lives they led. Some of them fascinated me. Others filled me with terror. There was an exquisite poison in the air. I had a passion for sensations.... Well, one evening about seven o’clock, I determined to go out in search of some adventure. I felt that this grey monstrous London of ours, with its myriads of people, its sordid sinners, and its splendid sins, as you once phrased it, must have something in store for me. I fancied a thousand things. The mere danger gave me a sense of delight. I remembered what you had said to me on that wonderful evening when we first dined together, about the search for beauty being the real secret of life. I don’t know what I expected, but I went out and wandered eastward, soon losing my way in a labyrinth of grimy streets and black grassless squares. About half-past eight I passed by an absurd little theatre, with great flaring gas-jets and gaudy play-bills. A hideous Jew, in the most amazing waistcoat I ever beheld in my life, was standing at the entrance, smoking a vile cigar. He had greasy ringlets, and an enormous diamond blazed in the centre of a soiled shirt. ‘Have a box, my Lord?’ he said, when he saw me, and he took off his hat with an air of gorgeous servility. There was something about him, Harry, that amused me. He was such a monster. You will laugh at me, I know, but I really went in and paid a whole guinea for the stage-box. To the present day I can’t make out why I did so; and yet if I hadn’t—my dear Harry, if I hadn’t—I should have missed the greatest romance of my life. I see you are laughing. It is horrid of you!”

“I am not laughing, Dorian; at least I am not laughing at you. But you should not say the greatest romance of your life. You should say the first romance of your life. You will always be loved, and you will always be in love with love. A grande passion is the privilege of people who have nothing to do. That is the one use of the idle classes of a country. Don’t be afraid. There are exquisite things in store for you. This is merely the beginning.”

“Do you think my nature so shallow?” cried Dorian Gray angrily.

“No; I think your nature so deep.”

“How do you mean?”

“My dear boy, the people who love only once in their lives are really the shallow people. What they call their loyalty, and their fidelity, I call either the lethargy of custom or their lack of imagination. Faithfulness is to the emotional life what consistency is to the life of the intellect—simply a confession of failure. Faithfulness! I must analyse it some day. The passion for property is in it. There are many things that we would throw away if we were not afraid that others might pick them up. But I don’t want to interrupt you. Go on with your story.”

“Well, I found myself seated in a horrid little private box, with a vulgar drop-scene staring me in the face. I looked out from behind the curtain and surveyed the house. It was a tawdry affair, all Cupids and cornucopias, like a third-rate wedding-cake. The gallery and pit were fairly full, but the two rows of dingy stalls were quite empty, and there was hardly a person in what I suppose they called the dress-circle. Women went about with oranges and ginger-beer, and there was a terrible consumption of nuts going on.”

“It must have been just like the palmy days of the British drama.”

“Just like, I should fancy, and very depressing. I began to wonder what on earth I should do when I caught sight of the play-bill. What do you think the play was, Harry?”

“I should think ‘The Idiot Boy’, or ‘Dumb but Innocent’. Our fathers used to like that sort of piece, I believe. The longer I live, Dorian, the more keenly I feel that whatever was good enough for our fathers is not good enough for us. In art, as in politics, les grandpères ont toujours tort.”

“This play was good enough for us, Harry. It was Romeo and Juliet. I must admit that I was rather annoyed at the idea of seeing Shakespeare done in such a wretched hole of a place. Still, I felt interested, in a sort of way. At any rate, I determined to wait for the first act. There was a dreadful orchestra, presided over by a young Hebrew who sat at a cracked piano, that nearly drove me away, but at last the drop-scene was drawn up and the play began. Romeo was a stout elderly gentleman, with corked eyebrows, a husky tragedy voice, and a figure like a beer-barrel. Mercutio was almost as bad. He was played by the low-comedian, who had introduced gags of his own and was on most friendly terms with the pit. They were both as grotesque as the scenery, and that looked as if it had come out of a country-booth. But Juliet! Harry, imagine a girl, hardly seventeen years of age, with a little, flowerlike face, a small Greek head with plaited coils of dark-brown hair, eyes that were violet wells of passion, lips that were like the petals of a rose. She was the loveliest thing I had ever seen in my life. You said to me once that pathos left you unmoved, but that beauty, mere beauty, could fill your eyes with tears. I tell you, Harry, I could hardly see this girl for the mist of tears that came across me. And her voice—I never heard such a voice. It was very low at first, with deep mellow notes that seemed to fall singly upon one’s ear. Then it became a little louder, and sounded like a flute or a distant hautboy. In the garden-scene it had all the tremulous ecstasy that one hears just before dawn when nightingales are singing. There were moments, later on, when it had the wild passion of violins. You know how a voice can stir one. Your voice and the voice of Sibyl Vane are two things that I shall never forget. When I close my eyes, I hear them, and each of them says something different. I don’t know which to follow. Why should I not love her? Harry, I do love her. She is everything to me in life. Night after night I go to see her play. One evening she is Rosalind, and the next evening she is Imogen. I have seen her die in the gloom of an Italian tomb, sucking the poison from her lover’s lips. I have watched her wandering through the forest of Arden, disguised as a pretty boy in hose and doublet and dainty cap. She has been mad, and has come into the presence of a guilty king, and given him rue to wear and bitter herbs to taste of. She has been innocent, and the black hands of jealousy have crushed her reedlike throat. I have seen her in every age and in every costume. Ordinary women never appeal to one’s imagination. They are limited to their century. No glamour ever transfigures them. One knows their minds as easily as one knows their bonnets. One can always find them. There is no mystery in any of them. They ride in the park in the morning and chatter at tea-parties in the afternoon. They have their stereotyped smile and their fashionable manner. They are quite obvious. But an actress! How different an actress is! Harry! why didn’t you tell me that the only thing worth loving is an actress?”

“Because I have loved so many of them, Dorian.”

“Oh, yes, horrid people with dyed hair and painted faces.”

“Don’t run down dyed hair and painted faces. There is an extraordinary charm in them, sometimes,” said Lord Henry.

“I wish now I had not told you about Sibyl Vane.”

“You could not have helped telling me, Dorian. All through your life you will tell me everything you do.”

“Yes, Harry, I believe that is true. I cannot help telling you things. You have a curious influence over me. If I ever did a crime, I would come and confess it to you. You would understand me.”

“People like you—the wilful sunbeams of life—don’t commit crimes, Dorian. But I am much obliged for the compliment, all the same. And now tell me—reach me the matches, like a good boy—thanks—what are your actual relations with Sibyl Vane?”

Dorian Gray leaped to his feet, with flushed cheeks and burning eyes. “Harry! Sibyl Vane is sacred!”

“It is only the sacred things that are worth touching, Dorian,” said Lord Henry, with a strange touch of pathos in his voice. “But why should you be annoyed? I suppose she will belong to you some day. When one is in love, one always begins by deceiving one’s self, and one always ends by deceiving others. That is what the world calls a romance. You know her, at any rate, I suppose?”

“Of course I know her. On the first night I was at the theatre, the horrid old Jew came round to the box after the performance was over and offered to take me behind the scenes and introduce me to her. I was furious with him, and told him that Juliet had been dead for hundreds of years and that her body was lying in a marble tomb in Verona. I think, from his blank look of amazement, that he was under the impression that I had taken too much champagne, or something.”

“I am not surprised.”

“Then he asked me if I wrote for any of the newspapers. I told him I never even read them. He seemed terribly disappointed at that, and confided to me that all the dramatic critics were in a conspiracy against him, and that they were every one of them to be bought.”

“I should not wonder if he was quite right there. But, on the other hand, judging from their appearance, most of them cannot be at all expensive.”

“Well, he seemed to think they were beyond his means,” laughed Dorian. “By this time, however, the lights were being put out in the theatre, and I had to go. He wanted me to try some cigars that he strongly recommended. I declined. The next night, of course, I arrived at the place again. When he saw me, he made me a low bow and assured me that I was a munificent patron of art. He was a most offensive brute, though he had an extraordinary passion for Shakespeare. He told me once, with an air of pride, that his five bankruptcies were entirely due to ‘The Bard,’ as he insisted on calling him. He seemed to think it a distinction.”

“It was a distinction, my dear Dorian—a great distinction. Most people become bankrupt through having invested too heavily in the prose of life. To have ruined one’s self over poetry is an honour. But when did you first speak to Miss Sibyl Vane?”

“The third night. She had been playing Rosalind. I could not help going round. I had thrown her some flowers, and she had looked at me—at least I fancied that she had. The old Jew was persistent. He seemed determined to take me behind, so I consented. It was curious my not wanting to know her, wasn’t it?”

“No; I don’t think so.”

“My dear Harry, why?”

“I will tell you some other time. Now I want to know about the girl.”

“Sibyl? Oh, she was so shy and so gentle. There is something of a child about her. Her eyes opened wide in exquisite wonder when I told her what I thought of her performance, and she seemed quite unconscious of her power. I think we were both rather nervous. The old Jew stood grinning at the doorway of the dusty greenroom, making elaborate speeches about us both, while we stood looking at each other like children. He would insist on calling me ‘My Lord,’ so I had to assure Sibyl that I was not anything of the kind. She said quite simply to me, ‘You look more like a prince. I must call you Prince Charming.’”

“Upon my word, Dorian, Miss Sibyl knows how to pay compliments.”

“You don’t understand her, Harry. She regarded me merely as a person in a play. She knows nothing of life. She lives with her mother, a faded tired woman who played Lady Capulet in a sort of magenta dressing-wrapper on the first night, and looks as if she had seen better days.”

“I know that look. It depresses me,” murmured Lord Henry, examining his rings.

“The Jew wanted to tell me her history, but I said it did not interest me.”

“You were quite right. There is always something infinitely mean about other people’s tragedies.”

“Sibyl is the only thing I care about. What is it to me where she came from? From her little head to her little feet, she is absolutely and entirely divine. Every night of my life I go to see her act, and every night she is more marvellous.”

“That is the reason, I suppose, that you never dine with me now. I thought you must have some curious romance on hand. You have; but it is not quite what I expected.”

“My dear Harry, we either lunch or sup together every day, and I have been to the opera with you several times,” said Dorian, opening his blue eyes in wonder.

“You always come dreadfully late.”

“Well, I can’t help going to see Sibyl play,” he cried, “even if it is only for a single act. I get hungry for her presence; and when I think of the wonderful soul that is hidden away in that little ivory body, I am filled with awe.”

“You can dine with me to-night, Dorian, can’t you?”

He shook his head. “To-night she is Imogen,” he answered, “and to-morrow night she will be Juliet.”

“When is she Sibyl Vane?”

“Never.”

“I congratulate you.”

“How horrid you are! She is all the great heroines of the world in one. She is more than an individual. You laugh, but I tell you she has genius. I love her, and I must make her love me. You, who know all the secrets of life, tell me how to charm Sibyl Vane to love me! I want to make Romeo jealous. I want the dead lovers of the world to hear our laughter and grow sad. I want a breath of our passion to stir their dust into consciousness, to wake their ashes into pain. My God, Harry, how I worship her!” He was walking up and down the room as he spoke. Hectic spots of red burned on his cheeks. He was terribly excited.

Lord Henry watched him with a subtle sense of pleasure. How different he was now from the shy frightened boy he had met in Basil Hallward’s studio! His nature had developed like a flower, had borne blossoms of scarlet flame. Out of its secret hiding-place had crept his soul, and desire had come to meet it on the way.

“And what do you propose to do?” said Lord Henry at last.

“I want you and Basil to come with me some night and see her act. I have not the slightest fear of the result. You are certain to acknowledge her genius. Then we must get her out of the Jew’s hands. She is bound to him for three years—at least for two years and eight months—from the present time. I shall have to pay him something, of course. When all that is settled, I shall take a West End theatre and bring her out properly. She will make the world as mad as she has made me.”

“That would be impossible, my dear boy.”

“Yes, she will. She has not merely art, consummate art-instinct, in her, but she has personality also; and you have often told me that it is personalities, not principles, that move the age.”

“Well, what night shall we go?”

“Let me see. To-day is Tuesday. Let us fix to-morrow. She plays Juliet to-morrow.”

“All right. The Bristol at eight o’clock; and I will get Basil.”

“Not eight, Harry, please. Half-past six. We must be there before the curtain rises. You must see her in the first act, where she meets Romeo.”

“Half-past six! What an hour! It will be like having a meat-tea, or reading an English novel. It must be seven. No gentleman dines before seven. Shall you see Basil between this and then? Or shall I write to him?”

“Dear Basil! I have not laid eyes on him for a week. It is rather horrid of me, as he has sent me my portrait in the most wonderful frame, specially designed by himself, and, though I am a little jealous of the picture for being a whole month younger than I am, I must admit that I delight in it. Perhaps you had better write to him. I don’t want to see him alone. He says things that annoy me. He gives me good advice.”

Lord Henry smiled. “People are very fond of giving away what they need most themselves. It is what I call the depth of generosity.”

“Oh, Basil is the best of fellows, but he seems to me to be just a bit of a Philistine. Since I have known you, Harry, I have discovered that.”

“Basil, my dear boy, puts everything that is charming in him into his work. The consequence is that he has nothing left for life but his prejudices, his principles, and his common sense. The only artists I have ever known who are personally delightful are bad artists. Good artists exist simply in what they make, and consequently are perfectly uninteresting in what they are. A great poet, a really great poet, is the most unpoetical of all creatures. But inferior poets are absolutely fascinating. The worse their rhymes are, the more picturesque they look. The mere fact of having published a book of second-rate sonnets makes a man quite irresistible. He lives the poetry that he cannot write. The others write the poetry that they dare not realize.”

“I wonder is that really so, Harry?” said Dorian Gray, putting some perfume on his handkerchief out of a large, gold-topped bottle that stood on the table. “It must be, if you say it. And now I am off. Imogen is waiting for me. Don’t forget about to-morrow. Good-bye.”

As he left the room, Lord Henry’s heavy eyelids drooped, and he began to think. Certainly few people had ever interested him so much as Dorian Gray, and yet the lad’s mad adoration of some one else caused him not the slightest pang of annoyance or jealousy. He was pleased by it. It made him a more interesting study. He had been always enthralled by the methods of natural science, but the ordinary subject-matter of that science had seemed to him trivial and of no import. And so he had begun by vivisecting himself, as he had ended by vivisecting others. Human life—that appeared to him the one thing worth investigating. Compared to it there was nothing else of any value. It was true that as one watched life in its curious crucible of pain and pleasure, one could not wear over one’s face a mask of glass, nor keep the sulphurous fumes from troubling the brain and making the imagination turbid with monstrous fancies and misshapen dreams. There were poisons so subtle that to know their properties one had to sicken of them. There were maladies so strange that one had to pass through them if one sought to understand their nature. And, yet, what a great reward one received! How wonderful the whole world became to one! To note the curious hard logic of passion, and the emotional coloured life of the intellect—to observe where they met, and where they separated, at what point they were in unison, and at what point they were at discord—there was a delight in that! What matter what the cost was? One could never pay too high a price for any sensation.

He was conscious—and the thought brought a gleam of pleasure into his brown agate eyes—that it was through certain words of his, musical words said with musical utterance, that Dorian Gray’s soul had turned to this white girl and bowed in worship before her. To a large extent the lad was his own creation. He had made him premature. That was something. Ordinary people waited till life disclosed to them its secrets, but to the few, to the elect, the mysteries of life were revealed before the veil was drawn away. Sometimes this was the effect of art, and chiefly of the art of literature, which dealt immediately with the passions and the intellect. But now and then a complex personality took the place and assumed the office of art, was indeed, in its way, a real work of art, life having its elaborate masterpieces, just as poetry has, or sculpture, or painting.

Yes, the lad was premature. He was gathering his harvest while it was yet spring. The pulse and passion of youth were in him, but he was becoming self-conscious. It was delightful to watch him. With his beautiful face, and his beautiful soul, he was a thing to wonder at. It was no matter how it all ended, or was destined to end. He was like one of those gracious figures in a pageant or a play, whose joys seem to be remote from one, but whose sorrows stir one’s sense of beauty, and whose wounds are like red roses.

Soul and body, body and soul—how mysterious they were! There was animalism in the soul, and the body had its moments of spirituality. The senses could refine, and the intellect could degrade. Who could say where the fleshly impulse ceased, or the psychical impulse began? How shallow were the arbitrary definitions of ordinary psychologists! And yet how difficult to decide between the claims of the various schools! Was the soul a shadow seated in the house of sin? Or was the body really in the soul, as Giordano Bruno thought? The separation of spirit from matter was a mystery, and the union of spirit with matter was a mystery also.

He began to wonder whether we could ever make psychology so absolute a science that each little spring of life would be revealed to us. As it was, we always misunderstood ourselves and rarely understood others. Experience was of no ethical value. It was merely the name men gave to their mistakes. Moralists had, as a rule, regarded it as a mode of warning, had claimed for it a certain ethical efficacy in the formation of character, had praised it as something that taught us what to follow and showed us what to avoid. But there was no motive power in experience. It was as little of an active cause as conscience itself. All that it really demonstrated was that our future would be the same as our past, and that the sin we had done once, and with loathing, we would do many times, and with joy.

It was clear to him that the experimental method was the only method by which one could arrive at any scientific analysis of the passions; and certainly Dorian Gray was a subject made to his hand, and seemed to promise rich and fruitful results. His sudden mad love for Sibyl Vane was a psychological phenomenon of no small interest. There was no doubt that curiosity had much to do with it, curiosity and the desire for new experiences, yet it was not a simple, but rather a very complex passion. What there was in it of the purely sensuous instinct of boyhood had been transformed by the workings of the imagination, changed into something that seemed to the lad himself to be remote from sense, and was for that very reason all the more dangerous. It was the passions about whose origin we deceived ourselves that tyrannized most strongly over us. Our weakest motives were those of whose nature we were conscious. It often happened that when we thought we were experimenting on others we were really experimenting on ourselves.

While Lord Henry sat dreaming on these things, a knock came to the door, and his valet entered and reminded him it was time to dress for dinner. He got up and looked out into the street. The sunset had smitten into scarlet gold the upper windows of the houses opposite. The panes glowed like plates of heated metal. The sky above was like a faded rose. He thought of his friend’s young fiery-coloured life and wondered how it was all going to end.

When he arrived home, about half-past twelve o’clock, he saw a telegram lying on the hall table. He opened it and found it was from Dorian Gray. It was to tell him that he was engaged to be married to Sibyl Vane.$kitap$, 2222) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 4, $kitap$Chapter V$kitap$, $kitap$“Mother, Mother, I am so happy!” whispered the girl, burying her face in the lap of the faded, tired-looking woman who, with back turned to the shrill intrusive light, was sitting in the one arm-chair that their dingy sitting-room contained. “I am so happy!” she repeated, “and you must be happy, too!”

Mrs. Vane winced and put her thin, bismuth-whitened hands on her daughter’s head. “Happy!” she echoed, “I am only happy, Sibyl, when I see you act. You must not think of anything but your acting. Mr. Isaacs has been very good to us, and we owe him money.”

The girl looked up and pouted. “Money, Mother?” she cried, “what does money matter? Love is more than money.”

“Mr. Isaacs has advanced us fifty pounds to pay off our debts and to get a proper outfit for James. You must not forget that, Sibyl. Fifty pounds is a very large sum. Mr. Isaacs has been most considerate.”

“He is not a gentleman, Mother, and I hate the way he talks to me,” said the girl, rising to her feet and going over to the window.

“I don’t know how we could manage without him,” answered the elder woman querulously.

Sibyl Vane tossed her head and laughed. “We don’t want him any more, Mother. Prince Charming rules life for us now.” Then she paused. A rose shook in her blood and shadowed her cheeks. Quick breath parted the petals of her lips. They trembled. Some southern wind of passion swept over her and stirred the dainty folds of her dress. “I love him,” she said simply.

“Foolish child! foolish child!” was the parrot-phrase flung in answer. The waving of crooked, false-jewelled fingers gave grotesqueness to the words.

The girl laughed again. The joy of a caged bird was in her voice. Her eyes caught the melody and echoed it in radiance, then closed for a moment, as though to hide their secret. When they opened, the mist of a dream had passed across them.

Thin-lipped wisdom spoke at her from the worn chair, hinted at prudence, quoted from that book of cowardice whose author apes the name of common sense. She did not listen. She was free in her prison of passion. Her prince, Prince Charming, was with her. She had called on memory to remake him. She had sent her soul to search for him, and it had brought him back. His kiss burned again upon her mouth. Her eyelids were warm with his breath.

Then wisdom altered its method and spoke of espial and discovery. This young man might be rich. If so, marriage should be thought of. Against the shell of her ear broke the waves of worldly cunning. The arrows of craft shot by her. She saw the thin lips moving, and smiled.

Suddenly she felt the need to speak. The wordy silence troubled her. “Mother, Mother,” she cried, “why does he love me so much? I know why I love him. I love him because he is like what love himself should be. But what does he see in me? I am not worthy of him. And yet—why, I cannot tell—though I feel so much beneath him, I don’t feel humble. I feel proud, terribly proud. Mother, did you love my father as I love Prince Charming?”

The elder woman grew pale beneath the coarse powder that daubed her cheeks, and her dry lips twitched with a spasm of pain. Sybil rushed to her, flung her arms round her neck, and kissed her. “Forgive me, Mother. I know it pains you to talk about our father. But it only pains you because you loved him so much. Don’t look so sad. I am as happy to-day as you were twenty years ago. Ah! let me be happy for ever!”

“My child, you are far too young to think of falling in love. Besides, what do you know of this young man? You don’t even know his name. The whole thing is most inconvenient, and really, when James is going away to Australia, and I have so much to think of, I must say that you should have shown more consideration. However, as I said before, if he is rich ...”

“Ah! Mother, Mother, let me be happy!”

Mrs. Vane glanced at her, and with one of those false theatrical gestures that so often become a mode of second nature to a stage-player, clasped her in her arms. At this moment, the door opened and a young lad with rough brown hair came into the room. He was thick-set of figure, and his hands and feet were large and somewhat clumsy in movement. He was not so finely bred as his sister. One would hardly have guessed the close relationship that existed between them. Mrs. Vane fixed her eyes on him and intensified her smile. She mentally elevated her son to the dignity of an audience. She felt sure that the tableau was interesting.

“You might keep some of your kisses for me, Sibyl, I think,” said the lad with a good-natured grumble.

“Ah! but you don’t like being kissed, Jim,” she cried. “You are a dreadful old bear.” And she ran across the room and hugged him.

James Vane looked into his sister’s face with tenderness. “I want you to come out with me for a walk, Sibyl. I don’t suppose I shall ever see this horrid London again. I am sure I don’t want to.”

“My son, don’t say such dreadful things,” murmured Mrs. Vane, taking up a tawdry theatrical dress, with a sigh, and beginning to patch it. She felt a little disappointed that he had not joined the group. It would have increased the theatrical picturesqueness of the situation.

“Why not, Mother? I mean it.”

“You pain me, my son. I trust you will return from Australia in a position of affluence. I believe there is no society of any kind in the Colonies—nothing that I would call society—so when you have made your fortune, you must come back and assert yourself in London.”

“Society!” muttered the lad. “I don’t want to know anything about that. I should like to make some money to take you and Sibyl off the stage. I hate it.”

“Oh, Jim!” said Sibyl, laughing, “how unkind of you! But are you really going for a walk with me? That will be nice! I was afraid you were going to say good-bye to some of your friends—to Tom Hardy, who gave you that hideous pipe, or Ned Langton, who makes fun of you for smoking it. It is very sweet of you to let me have your last afternoon. Where shall we go? Let us go to the park.”

“I am too shabby,” he answered, frowning. “Only swell people go to the park.”

“Nonsense, Jim,” she whispered, stroking the sleeve of his coat.

He hesitated for a moment. “Very well,” he said at last, “but don’t be too long dressing.” She danced out of the door. One could hear her singing as she ran upstairs. Her little feet pattered overhead.

He walked up and down the room two or three times. Then he turned to the still figure in the chair. “Mother, are my things ready?” he asked.

“Quite ready, James,” she answered, keeping her eyes on her work. For some months past she had felt ill at ease when she was alone with this rough stern son of hers. Her shallow secret nature was troubled when their eyes met. She used to wonder if he suspected anything. The silence, for he made no other observation, became intolerable to her. She began to complain. Women defend themselves by attacking, just as they attack by sudden and strange surrenders. “I hope you will be contented, James, with your sea-faring life,” she said. “You must remember that it is your own choice. You might have entered a solicitor’s office. Solicitors are a very respectable class, and in the country often dine with the best families.”

“I hate offices, and I hate clerks,” he replied. “But you are quite right. I have chosen my own life. All I say is, watch over Sibyl. Don’t let her come to any harm. Mother, you must watch over her.”

“James, you really talk very strangely. Of course I watch over Sibyl.”

“I hear a gentleman comes every night to the theatre and goes behind to talk to her. Is that right? What about that?”

“You are speaking about things you don’t understand, James. In the profession we are accustomed to receive a great deal of most gratifying attention. I myself used to receive many bouquets at one time. That was when acting was really understood. As for Sibyl, I do not know at present whether her attachment is serious or not. But there is no doubt that the young man in question is a perfect gentleman. He is always most polite to me. Besides, he has the appearance of being rich, and the flowers he sends are lovely.”

“You don’t know his name, though,” said the lad harshly.

“No,” answered his mother with a placid expression in her face. “He has not yet revealed his real name. I think it is quite romantic of him. He is probably a member of the aristocracy.”

James Vane bit his lip. “Watch over Sibyl, Mother,” he cried, “watch over her.”

“My son, you distress me very much. Sibyl is always under my special care. Of course, if this gentleman is wealthy, there is no reason why she should not contract an alliance with him. I trust he is one of the aristocracy. He has all the appearance of it, I must say. It might be a most brilliant marriage for Sibyl. They would make a charming couple. His good looks are really quite remarkable; everybody notices them.”

The lad muttered something to himself and drummed on the window-pane with his coarse fingers. He had just turned round to say something when the door opened and Sibyl ran in.

“How serious you both are!” she cried. “What is the matter?”

“Nothing,” he answered. “I suppose one must be serious sometimes. Good-bye, Mother; I will have my dinner at five o’clock. Everything is packed, except my shirts, so you need not trouble.”

“Good-bye, my son,” she answered with a bow of strained stateliness.

She was extremely annoyed at the tone he had adopted with her, and there was something in his look that had made her feel afraid.

“Kiss me, Mother,” said the girl. Her flowerlike lips touched the withered cheek and warmed its frost.

“My child! my child!” cried Mrs. Vane, looking up to the ceiling in search of an imaginary gallery.

“Come, Sibyl,” said her brother impatiently. He hated his mother’s affectations.

They went out into the flickering, wind-blown sunlight and strolled down the dreary Euston Road. The passersby glanced in wonder at the sullen heavy youth who, in coarse, ill-fitting clothes, was in the company of such a graceful, refined-looking girl. He was like a common gardener walking with a rose.

Jim frowned from time to time when he caught the inquisitive glance of some stranger. He had that dislike of being stared at, which comes on geniuses late in life and never leaves the commonplace. Sibyl, however, was quite unconscious of the effect she was producing. Her love was trembling in laughter on her lips. She was thinking of Prince Charming, and, that she might think of him all the more, she did not talk of him, but prattled on about the ship in which Jim was going to sail, about the gold he was certain to find, about the wonderful heiress whose life he was to save from the wicked, red-shirted bushrangers. For he was not to remain a sailor, or a supercargo, or whatever he was going to be. Oh, no! A sailor’s existence was dreadful. Fancy being cooped up in a horrid ship, with the hoarse, hump-backed waves trying to get in, and a black wind blowing the masts down and tearing the sails into long screaming ribands! He was to leave the vessel at Melbourne, bid a polite good-bye to the captain, and go off at once to the gold-fields. Before a week was over he was to come across a large nugget of pure gold, the largest nugget that had ever been discovered, and bring it down to the coast in a waggon guarded by six mounted policemen. The bushrangers were to attack them three times, and be defeated with immense slaughter. Or, no. He was not to go to the gold-fields at all. They were horrid places, where men got intoxicated, and shot each other in bar-rooms, and used bad language. He was to be a nice sheep-farmer, and one evening, as he was riding home, he was to see the beautiful heiress being carried off by a robber on a black horse, and give chase, and rescue her. Of course, she would fall in love with him, and he with her, and they would get married, and come home, and live in an immense house in London. Yes, there were delightful things in store for him. But he must be very good, and not lose his temper, or spend his money foolishly. She was only a year older than he was, but she knew so much more of life. He must be sure, also, to write to her by every mail, and to say his prayers each night before he went to sleep. God was very good, and would watch over him. She would pray for him, too, and in a few years he would come back quite rich and happy.

The lad listened sulkily to her and made no answer. He was heart-sick at leaving home.

Yet it was not this alone that made him gloomy and morose. Inexperienced though he was, he had still a strong sense of the danger of Sibyl’s position. This young dandy who was making love to her could mean her no good. He was a gentleman, and he hated him for that, hated him through some curious race-instinct for which he could not account, and which for that reason was all the more dominant within him. He was conscious also of the shallowness and vanity of his mother’s nature, and in that saw infinite peril for Sibyl and Sibyl’s happiness. Children begin by loving their parents; as they grow older they judge them; sometimes they forgive them.

His mother! He had something on his mind to ask of her, something that he had brooded on for many months of silence. A chance phrase that he had heard at the theatre, a whispered sneer that had reached his ears one night as he waited at the stage-door, had set loose a train of horrible thoughts. He remembered it as if it had been the lash of a hunting-crop across his face. His brows knit together into a wedge-like furrow, and with a twitch of pain he bit his underlip.

“You are not listening to a word I am saying, Jim,” cried Sibyl, “and I am making the most delightful plans for your future. Do say something.”

“What do you want me to say?”

“Oh! that you will be a good boy and not forget us,” she answered, smiling at him.

He shrugged his shoulders. “You are more likely to forget me than I am to forget you, Sibyl.”

She flushed. “What do you mean, Jim?” she asked.

“You have a new friend, I hear. Who is he? Why have you not told me about him? He means you no good.”

“Stop, Jim!” she exclaimed. “You must not say anything against him. I love him.”

“Why, you don’t even know his name,” answered the lad. “Who is he? I have a right to know.”

“He is called Prince Charming. Don’t you like the name? Oh! you silly boy! you should never forget it. If you only saw him, you would think him the most wonderful person in the world. Some day you will meet him—when you come back from Australia. You will like him so much. Everybody likes him, and I ... love him. I wish you could come to the theatre to-night. He is going to be there, and I am to play Juliet. Oh! how I shall play it! Fancy, Jim, to be in love and play Juliet! To have him sitting there! To play for his delight! I am afraid I may frighten the company, frighten or enthrall them. To be in love is to surpass one’s self. Poor dreadful Mr. Isaacs will be shouting ‘genius’ to his loafers at the bar. He has preached me as a dogma; to-night he will announce me as a revelation. I feel it. And it is all his, his only, Prince Charming, my wonderful lover, my god of graces. But I am poor beside him. Poor? What does that matter? When poverty creeps in at the door, love flies in through the window. Our proverbs want rewriting. They were made in winter, and it is summer now; spring-time for me, I think, a very dance of blossoms in blue skies.”

“He is a gentleman,” said the lad sullenly.

“A prince!” she cried musically. “What more do you want?”

“He wants to enslave you.”

“I shudder at the thought of being free.”

“I want you to beware of him.”

“To see him is to worship him; to know him is to trust him.”

“Sibyl, you are mad about him.”

She laughed and took his arm. “You dear old Jim, you talk as if you were a hundred. Some day you will be in love yourself. Then you will know what it is. Don’t look so sulky. Surely you should be glad to think that, though you are going away, you leave me happier than I have ever been before. Life has been hard for us both, terribly hard and difficult. But it will be different now. You are going to a new world, and I have found one. Here are two chairs; let us sit down and see the smart people go by.”

They took their seats amidst a crowd of watchers. The tulip-beds across the road flamed like throbbing rings of fire. A white dust—tremulous cloud of orris-root it seemed—hung in the panting air. The brightly coloured parasols danced and dipped like monstrous butterflies.

She made her brother talk of himself, his hopes, his prospects. He spoke slowly and with effort. They passed words to each other as players at a game pass counters. Sibyl felt oppressed. She could not communicate her joy. A faint smile curving that sullen mouth was all the echo she could win. After some time she became silent. Suddenly she caught a glimpse of golden hair and laughing lips, and in an open carriage with two ladies Dorian Gray drove past.

She started to her feet. “There he is!” she cried.

“Who?” said Jim Vane.

“Prince Charming,” she answered, looking after the victoria.

He jumped up and seized her roughly by the arm. “Show him to me. Which is he? Point him out. I must see him!” he exclaimed; but at that moment the Duke of Berwick’s four-in-hand came between, and when it had left the space clear, the carriage had swept out of the park.

“He is gone,” murmured Sibyl sadly. “I wish you had seen him.”

“I wish I had, for as sure as there is a God in heaven, if he ever does you any wrong, I shall kill him.”

She looked at him in horror. He repeated his words. They cut the air like a dagger. The people round began to gape. A lady standing close to her tittered.

“Come away, Jim; come away,” she whispered. He followed her doggedly as she passed through the crowd. He felt glad at what he had said.

When they reached the Achilles Statue, she turned round. There was pity in her eyes that became laughter on her lips. She shook her head at him. “You are foolish, Jim, utterly foolish; a bad-tempered boy, that is all. How can you say such horrible things? You don’t know what you are talking about. You are simply jealous and unkind. Ah! I wish you would fall in love. Love makes people good, and what you said was wicked.”

“I am sixteen,” he answered, “and I know what I am about. Mother is no help to you. She doesn’t understand how to look after you. I wish now that I was not going to Australia at all. I have a great mind to chuck the whole thing up. I would, if my articles hadn’t been signed.”

“Oh, don’t be so serious, Jim. You are like one of the heroes of those silly melodramas Mother used to be so fond of acting in. I am not going to quarrel with you. I have seen him, and oh! to see him is perfect happiness. We won’t quarrel. I know you would never harm any one I love, would you?”

“Not as long as you love him, I suppose,” was the sullen answer.

“I shall love him for ever!” she cried.

“And he?”

“For ever, too!”

“He had better.”

She shrank from him. Then she laughed and put her hand on his arm. He was merely a boy.

At the Marble Arch they hailed an omnibus, which left them close to their shabby home in the Euston Road. It was after five o’clock, and Sibyl had to lie down for a couple of hours before acting. Jim insisted that she should do so. He said that he would sooner part with her when their mother was not present. She would be sure to make a scene, and he detested scenes of every kind.

In Sybil’s own room they parted. There was jealousy in the lad’s heart, and a fierce murderous hatred of the stranger who, as it seemed to him, had come between them. Yet, when her arms were flung round his neck, and her fingers strayed through his hair, he softened and kissed her with real affection. There were tears in his eyes as he went downstairs.

His mother was waiting for him below. She grumbled at his unpunctuality, as he entered. He made no answer, but sat down to his meagre meal. The flies buzzed round the table and crawled over the stained cloth. Through the rumble of omnibuses, and the clatter of street-cabs, he could hear the droning voice devouring each minute that was left to him.

After some time, he thrust away his plate and put his head in his hands. He felt that he had a right to know. It should have been told to him before, if it was as he suspected. Leaden with fear, his mother watched him. Words dropped mechanically from her lips. A tattered lace handkerchief twitched in her fingers. When the clock struck six, he got up and went to the door. Then he turned back and looked at her. Their eyes met. In hers he saw a wild appeal for mercy. It enraged him.

“Mother, I have something to ask you,” he said. Her eyes wandered vaguely about the room. She made no answer. “Tell me the truth. I have a right to know. Were you married to my father?”

She heaved a deep sigh. It was a sigh of relief. The terrible moment, the moment that night and day, for weeks and months, she had dreaded, had come at last, and yet she felt no terror. Indeed, in some measure it was a disappointment to her. The vulgar directness of the question called for a direct answer. The situation had not been gradually led up to. It was crude. It reminded her of a bad rehearsal.

“No,” she answered, wondering at the harsh simplicity of life.

“My father was a scoundrel then!” cried the lad, clenching his fists.

She shook her head. “I knew he was not free. We loved each other very much. If he had lived, he would have made provision for us. Don’t speak against him, my son. He was your father, and a gentleman. Indeed, he was highly connected.”

An oath broke from his lips. “I don’t care for myself,” he exclaimed, “but don’t let Sibyl.... It is a gentleman, isn’t it, who is in love with her, or says he is? Highly connected, too, I suppose.”

For a moment a hideous sense of humiliation came over the woman. Her head drooped. She wiped her eyes with shaking hands. “Sibyl has a mother,” she murmured; “I had none.”

The lad was touched. He went towards her, and stooping down, he kissed her. “I am sorry if I have pained you by asking about my father,” he said, “but I could not help it. I must go now. Good-bye. Don’t forget that you will have only one child now to look after, and believe me that if this man wrongs my sister, I will find out who he is, track him down, and kill him like a dog. I swear it.”

The exaggerated folly of the threat, the passionate gesture that accompanied it, the mad melodramatic words, made life seem more vivid to her. She was familiar with the atmosphere. She breathed more freely, and for the first time for many months she really admired her son. She would have liked to have continued the scene on the same emotional scale, but he cut her short. Trunks had to be carried down and mufflers looked for. The lodging-house drudge bustled in and out. There was the bargaining with the cabman. The moment was lost in vulgar details. It was with a renewed feeling of disappointment that she waved the tattered lace handkerchief from the window, as her son drove away. She was conscious that a great opportunity had been wasted. She consoled herself by telling Sibyl how desolate she felt her life would be, now that she had only one child to look after. She remembered the phrase. It had pleased her. Of the threat she said nothing. It was vividly and dramatically expressed. She felt that they would all laugh at it some day.$kitap$, 1750) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 5, $kitap$Chapter VI$kitap$, $kitap$“I suppose you have heard the news, Basil?” said Lord Henry that evening as Hallward was shown into a little private room at the Bristol where dinner had been laid for three.

“No, Harry,” answered the artist, giving his hat and coat to the bowing waiter. “What is it? Nothing about politics, I hope! They don’t interest me. There is hardly a single person in the House of Commons worth painting, though many of them would be the better for a little whitewashing.”

“Dorian Gray is engaged to be married,” said Lord Henry, watching him as he spoke.

Hallward started and then frowned. “Dorian engaged to be married!” he cried. “Impossible!”

“It is perfectly true.”

“To whom?”

“To some little actress or other.”

“I can’t believe it. Dorian is far too sensible.”

“Dorian is far too wise not to do foolish things now and then, my dear Basil.”

“Marriage is hardly a thing that one can do now and then, Harry.”

“Except in America,” rejoined Lord Henry languidly. “But I didn’t say he was married. I said he was engaged to be married. There is a great difference. I have a distinct remembrance of being married, but I have no recollection at all of being engaged. I am inclined to think that I never was engaged.”

“But think of Dorian’s birth, and position, and wealth. It would be absurd for him to marry so much beneath him.”

“If you want to make him marry this girl, tell him that, Basil. He is sure to do it, then. Whenever a man does a thoroughly stupid thing, it is always from the noblest motives.”

“I hope the girl is good, Harry. I don’t want to see Dorian tied to some vile creature, who might degrade his nature and ruin his intellect.”

“Oh, she is better than good—she is beautiful,” murmured Lord Henry, sipping a glass of vermouth and orange-bitters. “Dorian says she is beautiful, and he is not often wrong about things of that kind. Your portrait of him has quickened his appreciation of the personal appearance of other people. It has had that excellent effect, amongst others. We are to see her to-night, if that boy doesn’t forget his appointment.”

“Are you serious?”

“Quite serious, Basil. I should be miserable if I thought I should ever be more serious than I am at the present moment.”

“But do you approve of it, Harry?” asked the painter, walking up and down the room and biting his lip. “You can’t approve of it, possibly. It is some silly infatuation.”

“I never approve, or disapprove, of anything now. It is an absurd attitude to take towards life. We are not sent into the world to air our moral prejudices. I never take any notice of what common people say, and I never interfere with what charming people do. If a personality fascinates me, whatever mode of expression that personality selects is absolutely delightful to me. Dorian Gray falls in love with a beautiful girl who acts Juliet, and proposes to marry her. Why not? If he wedded Messalina, he would be none the less interesting. You know I am not a champion of marriage. The real drawback to marriage is that it makes one unselfish. And unselfish people are colourless. They lack individuality. Still, there are certain temperaments that marriage makes more complex. They retain their egotism, and add to it many other egos. They are forced to have more than one life. They become more highly organized, and to be highly organized is, I should fancy, the object of man’s existence. Besides, every experience is of value, and whatever one may say against marriage, it is certainly an experience. I hope that Dorian Gray will make this girl his wife, passionately adore her for six months, and then suddenly become fascinated by some one else. He would be a wonderful study.”

“You don’t mean a single word of all that, Harry; you know you don’t. If Dorian Gray’s life were spoiled, no one would be sorrier than yourself. You are much better than you pretend to be.”

Lord Henry laughed. “The reason we all like to think so well of others is that we are all afraid for ourselves. The basis of optimism is sheer terror. We think that we are generous because we credit our neighbour with the possession of those virtues that are likely to be a benefit to us. We praise the banker that we may overdraw our account, and find good qualities in the highwayman in the hope that he may spare our pockets. I mean everything that I have said. I have the greatest contempt for optimism. As for a spoiled life, no life is spoiled but one whose growth is arrested. If you want to mar a nature, you have merely to reform it. As for marriage, of course that would be silly, but there are other and more interesting bonds between men and women. I will certainly encourage them. They have the charm of being fashionable. But here is Dorian himself. He will tell you more than I can.”

“My dear Harry, my dear Basil, you must both congratulate me!” said the lad, throwing off his evening cape with its satin-lined wings and shaking each of his friends by the hand in turn. “I have never been so happy. Of course, it is sudden—all really delightful things are. And yet it seems to me to be the one thing I have been looking for all my life.” He was flushed with excitement and pleasure, and looked extraordinarily handsome.

“I hope you will always be very happy, Dorian,” said Hallward, “but I don’t quite forgive you for not having let me know of your engagement. You let Harry know.”

“And I don’t forgive you for being late for dinner,” broke in Lord Henry, putting his hand on the lad’s shoulder and smiling as he spoke. “Come, let us sit down and try what the new chef here is like, and then you will tell us how it all came about.”

“There is really not much to tell,” cried Dorian as they took their seats at the small round table. “What happened was simply this. After I left you yesterday evening, Harry, I dressed, had some dinner at that little Italian restaurant in Rupert Street you introduced me to, and went down at eight o’clock to the theatre. Sibyl was playing Rosalind. Of course, the scenery was dreadful and the Orlando absurd. But Sibyl! You should have seen her! When she came on in her boy’s clothes, she was perfectly wonderful. She wore a moss-coloured velvet jerkin with cinnamon sleeves, slim, brown, cross-gartered hose, a dainty little green cap with a hawk’s feather caught in a jewel, and a hooded cloak lined with dull red. She had never seemed to me more exquisite. She had all the delicate grace of that Tanagra figurine that you have in your studio, Basil. Her hair clustered round her face like dark leaves round a pale rose. As for her acting—well, you shall see her to-night. She is simply a born artist. I sat in the dingy box absolutely enthralled. I forgot that I was in London and in the nineteenth century. I was away with my love in a forest that no man had ever seen. After the performance was over, I went behind and spoke to her. As we were sitting together, suddenly there came into her eyes a look that I had never seen there before. My lips moved towards hers. We kissed each other. I can’t describe to you what I felt at that moment. It seemed to me that all my life had been narrowed to one perfect point of rose-coloured joy. She trembled all over and shook like a white narcissus. Then she flung herself on her knees and kissed my hands. I feel that I should not tell you all this, but I can’t help it. Of course, our engagement is a dead secret. She has not even told her own mother. I don’t know what my guardians will say. Lord Radley is sure to be furious. I don’t care. I shall be of age in less than a year, and then I can do what I like. I have been right, Basil, haven’t I, to take my love out of poetry and to find my wife in Shakespeare’s plays? Lips that Shakespeare taught to speak have whispered their secret in my ear. I have had the arms of Rosalind around me, and kissed Juliet on the mouth.”

“Yes, Dorian, I suppose you were right,” said Hallward slowly.

“Have you seen her to-day?” asked Lord Henry.

Dorian Gray shook his head. “I left her in the forest of Arden; I shall find her in an orchard in Verona.”

Lord Henry sipped his champagne in a meditative manner. “At what particular point did you mention the word marriage, Dorian? And what did she say in answer? Perhaps you forgot all about it.”

“My dear Harry, I did not treat it as a business transaction, and I did not make any formal proposal. I told her that I loved her, and she said she was not worthy to be my wife. Not worthy! Why, the whole world is nothing to me compared with her.”

“Women are wonderfully practical,” murmured Lord Henry, “much more practical than we are. In situations of that kind we often forget to say anything about marriage, and they always remind us.”

Hallward laid his hand upon his arm. “Don’t, Harry. You have annoyed Dorian. He is not like other men. He would never bring misery upon any one. His nature is too fine for that.”

Lord Henry looked across the table. “Dorian is never annoyed with me,” he answered. “I asked the question for the best reason possible, for the only reason, indeed, that excuses one for asking any question—simple curiosity. I have a theory that it is always the women who propose to us, and not we who propose to the women. Except, of course, in middle-class life. But then the middle classes are not modern.”

Dorian Gray laughed, and tossed his head. “You are quite incorrigible, Harry; but I don’t mind. It is impossible to be angry with you. When you see Sibyl Vane, you will feel that the man who could wrong her would be a beast, a beast without a heart. I cannot understand how any one can wish to shame the thing he loves. I love Sibyl Vane. I want to place her on a pedestal of gold and to see the world worship the woman who is mine. What is marriage? An irrevocable vow. You mock at it for that. Ah! don’t mock. It is an irrevocable vow that I want to take. Her trust makes me faithful, her belief makes me good. When I am with her, I regret all that you have taught me. I become different from what you have known me to be. I am changed, and the mere touch of Sibyl Vane’s hand makes me forget you and all your wrong, fascinating, poisonous, delightful theories.”

“And those are ...?” asked Lord Henry, helping himself to some salad.

“Oh, your theories about life, your theories about love, your theories about pleasure. All your theories, in fact, Harry.”

“Pleasure is the only thing worth having a theory about,” he answered in his slow melodious voice. “But I am afraid I cannot claim my theory as my own. It belongs to Nature, not to me. Pleasure is Nature’s test, her sign of approval. When we are happy, we are always good, but when we are good, we are not always happy.”

“Ah! but what do you mean by good?” cried Basil Hallward.

“Yes,” echoed Dorian, leaning back in his chair and looking at Lord Henry over the heavy clusters of purple-lipped irises that stood in the centre of the table, “what do you mean by good, Harry?”

“To be good is to be in harmony with one’s self,” he replied, touching the thin stem of his glass with his pale, fine-pointed fingers. “Discord is to be forced to be in harmony with others. One’s own life—that is the important thing. As for the lives of one’s neighbours, if one wishes to be a prig or a Puritan, one can flaunt one’s moral views about them, but they are not one’s concern. Besides, individualism has really the higher aim. Modern morality consists in accepting the standard of one’s age. I consider that for any man of culture to accept the standard of his age is a form of the grossest immorality.”

“But, surely, if one lives merely for one’s self, Harry, one pays a terrible price for doing so?” suggested the painter.

“Yes, we are overcharged for everything nowadays. I should fancy that the real tragedy of the poor is that they can afford nothing but self-denial. Beautiful sins, like beautiful things, are the privilege of the rich.”

“One has to pay in other ways but money.”

“What sort of ways, Basil?”

“Oh! I should fancy in remorse, in suffering, in ... well, in the consciousness of degradation.”

Lord Henry shrugged his shoulders. “My dear fellow, mediæval art is charming, but mediæval emotions are out of date. One can use them in fiction, of course. But then the only things that one can use in fiction are the things that one has ceased to use in fact. Believe me, no civilized man ever regrets a pleasure, and no uncivilized man ever knows what a pleasure is.”

“I know what pleasure is,” cried Dorian Gray. “It is to adore some one.”

“That is certainly better than being adored,” he answered, toying with some fruits. “Being adored is a nuisance. Women treat us just as humanity treats its gods. They worship us, and are always bothering us to do something for them.”

“I should have said that whatever they ask for they had first given to us,” murmured the lad gravely. “They create love in our natures. They have a right to demand it back.”

“That is quite true, Dorian,” cried Hallward.

“Nothing is ever quite true,” said Lord Henry.

“This is,” interrupted Dorian. “You must admit, Harry, that women give to men the very gold of their lives.”

“Possibly,” he sighed, “but they invariably want it back in such very small change. That is the worry. Women, as some witty Frenchman once put it, inspire us with the desire to do masterpieces and always prevent us from carrying them out.”

“Harry, you are dreadful! I don’t know why I like you so much.”

“You will always like me, Dorian,” he replied. “Will you have some coffee, you fellows? Waiter, bring coffee, and fine-champagne, and some cigarettes. No, don’t mind the cigarettes—I have some. Basil, I can’t allow you to smoke cigars. You must have a cigarette. A cigarette is the perfect type of a perfect pleasure. It is exquisite, and it leaves one unsatisfied. What more can one want? Yes, Dorian, you will always be fond of me. I represent to you all the sins you have never had the courage to commit.”

“What nonsense you talk, Harry!” cried the lad, taking a light from a fire-breathing silver dragon that the waiter had placed on the table. “Let us go down to the theatre. When Sibyl comes on the stage you will have a new ideal of life. She will represent something to you that you have never known.”

“I have known everything,” said Lord Henry, with a tired look in his eyes, “but I am always ready for a new emotion. I am afraid, however, that, for me at any rate, there is no such thing. Still, your wonderful girl may thrill me. I love acting. It is so much more real than life. Let us go. Dorian, you will come with me. I am so sorry, Basil, but there is only room for two in the brougham. You must follow us in a hansom.”

They got up and put on their coats, sipping their coffee standing. The painter was silent and preoccupied. There was a gloom over him. He could not bear this marriage, and yet it seemed to him to be better than many other things that might have happened. After a few minutes, they all passed downstairs. He drove off by himself, as had been arranged, and watched the flashing lights of the little brougham in front of him. A strange sense of loss came over him. He felt that Dorian Gray would never again be to him all that he had been in the past. Life had come between them.... His eyes darkened, and the crowded flaring streets became blurred to his eyes. When the cab drew up at the theatre, it seemed to him that he had grown years older.$kitap$, 1128) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 6, $kitap$Chapter VII$kitap$, $kitap$For some reason or other, the house was crowded that night, and the fat Jew manager who met them at the door was beaming from ear to ear with an oily tremulous smile. He escorted them to their box with a sort of pompous humility, waving his fat jewelled hands and talking at the top of his voice. Dorian Gray loathed him more than ever. He felt as if he had come to look for Miranda and had been met by Caliban. Lord Henry, upon the other hand, rather liked him. At least he declared he did, and insisted on shaking him by the hand and assuring him that he was proud to meet a man who had discovered a real genius and gone bankrupt over a poet. Hallward amused himself with watching the faces in the pit. The heat was terribly oppressive, and the huge sunlight flamed like a monstrous dahlia with petals of yellow fire. The youths in the gallery had taken off their coats and waistcoats and hung them over the side. They talked to each other across the theatre and shared their oranges with the tawdry girls who sat beside them. Some women were laughing in the pit. Their voices were horribly shrill and discordant. The sound of the popping of corks came from the bar.

“What a place to find one’s divinity in!” said Lord Henry.

“Yes!” answered Dorian Gray. “It was here I found her, and she is divine beyond all living things. When she acts, you will forget everything. These common rough people, with their coarse faces and brutal gestures, become quite different when she is on the stage. They sit silently and watch her. They weep and laugh as she wills them to do. She makes them as responsive as a violin. She spiritualizes them, and one feels that they are of the same flesh and blood as one’s self.”

“The same flesh and blood as one’s self! Oh, I hope not!” exclaimed Lord Henry, who was scanning the occupants of the gallery through his opera-glass.

“Don’t pay any attention to him, Dorian,” said the painter. “I understand what you mean, and I believe in this girl. Any one you love must be marvellous, and any girl who has the effect you describe must be fine and noble. To spiritualize one’s age—that is something worth doing. If this girl can give a soul to those who have lived without one, if she can create the sense of beauty in people whose lives have been sordid and ugly, if she can strip them of their selfishness and lend them tears for sorrows that are not their own, she is worthy of all your adoration, worthy of the adoration of the world. This marriage is quite right. I did not think so at first, but I admit it now. The gods made Sibyl Vane for you. Without her you would have been incomplete.”

“Thanks, Basil,” answered Dorian Gray, pressing his hand. “I knew that you would understand me. Harry is so cynical, he terrifies me. But here is the orchestra. It is quite dreadful, but it only lasts for about five minutes. Then the curtain rises, and you will see the girl to whom I am going to give all my life, to whom I have given everything that is good in me.”

A quarter of an hour afterwards, amidst an extraordinary turmoil of applause, Sibyl Vane stepped on to the stage. Yes, she was certainly lovely to look at—one of the loveliest creatures, Lord Henry thought, that he had ever seen. There was something of the fawn in her shy grace and startled eyes. A faint blush, like the shadow of a rose in a mirror of silver, came to her cheeks as she glanced at the crowded enthusiastic house. She stepped back a few paces and her lips seemed to tremble. Basil Hallward leaped to his feet and began to applaud. Motionless, and as one in a dream, sat Dorian Gray, gazing at her. Lord Henry peered through his glasses, murmuring, “Charming! charming!”

The scene was the hall of Capulet’s house, and Romeo in his pilgrim’s dress had entered with Mercutio and his other friends. The band, such as it was, struck up a few bars of music, and the dance began. Through the crowd of ungainly, shabbily dressed actors, Sibyl Vane moved like a creature from a finer world. Her body swayed, while she danced, as a plant sways in the water. The curves of her throat were the curves of a white lily. Her hands seemed to be made of cool ivory.

Yet she was curiously listless. She showed no sign of joy when her eyes rested on Romeo. The few words she had to speak—

Good pilgrim, you do wrong your hand too much, Which mannerly devotion shows in this; For saints have hands that pilgrims’ hands do touch, And palm to palm is holy palmers’ kiss—

with the brief dialogue that follows, were spoken in a thoroughly artificial manner. The voice was exquisite, but from the point of view of tone it was absolutely false. It was wrong in colour. It took away all the life from the verse. It made the passion unreal.

Dorian Gray grew pale as he watched her. He was puzzled and anxious. Neither of his friends dared to say anything to him. She seemed to them to be absolutely incompetent. They were horribly disappointed.

Yet they felt that the true test of any Juliet is the balcony scene of the second act. They waited for that. If she failed there, there was nothing in her.

She looked charming as she came out in the moonlight. That could not be denied. But the staginess of her acting was unbearable, and grew worse as she went on. Her gestures became absurdly artificial. She overemphasized everything that she had to say. The beautiful passage—

Thou knowest the mask of night is on my face, Else would a maiden blush bepaint my cheek For that which thou hast heard me speak to-night—

was declaimed with the painful precision of a schoolgirl who has been taught to recite by some second-rate professor of elocution. When she leaned over the balcony and came to those wonderful lines—

Although I joy in thee, I have no joy of this contract to-night: It is too rash, too unadvised, too sudden; Too like the lightning, which doth cease to be Ere one can say, “It lightens.” Sweet, good-night! This bud of love by summer’s ripening breath May prove a beauteous flower when next we meet—

she spoke the words as though they conveyed no meaning to her. It was not nervousness. Indeed, so far from being nervous, she was absolutely self-contained. It was simply bad art. She was a complete failure.

Even the common uneducated audience of the pit and gallery lost their interest in the play. They got restless, and began to talk loudly and to whistle. The Jew manager, who was standing at the back of the dress-circle, stamped and swore with rage. The only person unmoved was the girl herself.

When the second act was over, there came a storm of hisses, and Lord Henry got up from his chair and put on his coat. “She is quite beautiful, Dorian,” he said, “but she can’t act. Let us go.”

“I am going to see the play through,” answered the lad, in a hard bitter voice. “I am awfully sorry that I have made you waste an evening, Harry. I apologize to you both.”

“My dear Dorian, I should think Miss Vane was ill,” interrupted Hallward. “We will come some other night.”

“I wish she were ill,” he rejoined. “But she seems to me to be simply callous and cold. She has entirely altered. Last night she was a great artist. This evening she is merely a commonplace mediocre actress.”

“Don’t talk like that about any one you love, Dorian. Love is a more wonderful thing than art.”

“They are both simply forms of imitation,” remarked Lord Henry. “But do let us go. Dorian, you must not stay here any longer. It is not good for one’s morals to see bad acting. Besides, I don’t suppose you will want your wife to act, so what does it matter if she plays Juliet like a wooden doll? She is very lovely, and if she knows as little about life as she does about acting, she will be a delightful experience. There are only two kinds of people who are really fascinating—people who know absolutely everything, and people who know absolutely nothing. Good heavens, my dear boy, don’t look so tragic! The secret of remaining young is never to have an emotion that is unbecoming. Come to the club with Basil and myself. We will smoke cigarettes and drink to the beauty of Sibyl Vane. She is beautiful. What more can you want?”

“Go away, Harry,” cried the lad. “I want to be alone. Basil, you must go. Ah! can’t you see that my heart is breaking?” The hot tears came to his eyes. His lips trembled, and rushing to the back of the box, he leaned up against the wall, hiding his face in his hands.

“Let us go, Basil,” said Lord Henry with a strange tenderness in his voice, and the two young men passed out together.

A few moments afterwards the footlights flared up and the curtain rose on the third act. Dorian Gray went back to his seat. He looked pale, and proud, and indifferent. The play dragged on, and seemed interminable. Half of the audience went out, tramping in heavy boots and laughing. The whole thing was a fiasco. The last act was played to almost empty benches. The curtain went down on a titter and some groans.

As soon as it was over, Dorian Gray rushed behind the scenes into the greenroom. The girl was standing there alone, with a look of triumph on her face. Her eyes were lit with an exquisite fire. There was a radiance about her. Her parted lips were smiling over some secret of their own.

When he entered, she looked at him, and an expression of infinite joy came over her. “How badly I acted to-night, Dorian!” she cried.

“Horribly!” he answered, gazing at her in amazement. “Horribly! It was dreadful. Are you ill? You have no idea what it was. You have no idea what I suffered.”

The girl smiled. “Dorian,” she answered, lingering over his name with long-drawn music in her voice, as though it were sweeter than honey to the red petals of her mouth. “Dorian, you should have understood. But you understand now, don’t you?”

“Understand what?” he asked, angrily.

“Why I was so bad to-night. Why I shall always be bad. Why I shall never act well again.”

He shrugged his shoulders. “You are ill, I suppose. When you are ill you shouldn’t act. You make yourself ridiculous. My friends were bored. I was bored.”

She seemed not to listen to him. She was transfigured with joy. An ecstasy of happiness dominated her.

“Dorian, Dorian,” she cried, “before I knew you, acting was the one reality of my life. It was only in the theatre that I lived. I thought that it was all true. I was Rosalind one night and Portia the other. The joy of Beatrice was my joy, and the sorrows of Cordelia were mine also. I believed in everything. The common people who acted with me seemed to me to be godlike. The painted scenes were my world. I knew nothing but shadows, and I thought them real. You came—oh, my beautiful love!—and you freed my soul from prison. You taught me what reality really is. To-night, for the first time in my life, I saw through the hollowness, the sham, the silliness of the empty pageant in which I had always played. To-night, for the first time, I became conscious that the Romeo was hideous, and old, and painted, that the moonlight in the orchard was false, that the scenery was vulgar, and that the words I had to speak were unreal, were not my words, were not what I wanted to say. You had brought me something higher, something of which all art is but a reflection. You had made me understand what love really is. My love! My love! Prince Charming! Prince of life! I have grown sick of shadows. You are more to me than all art can ever be. What have I to do with the puppets of a play? When I came on to-night, I could not understand how it was that everything had gone from me. I thought that I was going to be wonderful. I found that I could do nothing. Suddenly it dawned on my soul what it all meant. The knowledge was exquisite to me. I heard them hissing, and I smiled. What could they know of love such as ours? Take me away, Dorian—take me away with you, where we can be quite alone. I hate the stage. I might mimic a passion that I do not feel, but I cannot mimic one that burns me like fire. Oh, Dorian, Dorian, you understand now what it signifies? Even if I could do it, it would be profanation for me to play at being in love. You have made me see that.”

He flung himself down on the sofa and turned away his face. “You have killed my love,” he muttered.

She looked at him in wonder and laughed. He made no answer. She came across to him, and with her little fingers stroked his hair. She knelt down and pressed his hands to her lips. He drew them away, and a shudder ran through him.

Then he leaped up and went to the door. “Yes,” he cried, “you have killed my love. You used to stir my imagination. Now you don’t even stir my curiosity. You simply produce no effect. I loved you because you were marvellous, because you had genius and intellect, because you realized the dreams of great poets and gave shape and substance to the shadows of art. You have thrown it all away. You are shallow and stupid. My God! how mad I was to love you! What a fool I have been! You are nothing to me now. I will never see you again. I will never think of you. I will never mention your name. You don’t know what you were to me, once. Why, once ... Oh, I can’t bear to think of it! I wish I had never laid eyes upon you! You have spoiled the romance of my life. How little you can know of love, if you say it mars your art! Without your art, you are nothing. I would have made you famous, splendid, magnificent. The world would have worshipped you, and you would have borne my name. What are you now? A third-rate actress with a pretty face.”

The girl grew white, and trembled. She clenched her hands together, and her voice seemed to catch in her throat. “You are not serious, Dorian?” she murmured. “You are acting.”

“Acting! I leave that to you. You do it so well,” he answered bitterly.

She rose from her knees and, with a piteous expression of pain in her face, came across the room to him. She put her hand upon his arm and looked into his eyes. He thrust her back. “Don’t touch me!” he cried.

A low moan broke from her, and she flung herself at his feet and lay there like a trampled flower. “Dorian, Dorian, don’t leave me!” she whispered. “I am so sorry I didn’t act well. I was thinking of you all the time. But I will try—indeed, I will try. It came so suddenly across me, my love for you. I think I should never have known it if you had not kissed me—if we had not kissed each other. Kiss me again, my love. Don’t go away from me. I couldn’t bear it. Oh! don’t go away from me. My brother ... No; never mind. He didn’t mean it. He was in jest.... But you, oh! can’t you forgive me for to-night? I will work so hard and try to improve. Don’t be cruel to me, because I love you better than anything in the world. After all, it is only once that I have not pleased you. But you are quite right, Dorian. I should have shown myself more of an artist. It was foolish of me, and yet I couldn’t help it. Oh, don’t leave me, don’t leave me.” A fit of passionate sobbing choked her. She crouched on the floor like a wounded thing, and Dorian Gray, with his beautiful eyes, looked down at her, and his chiselled lips curled in exquisite disdain. There is always something ridiculous about the emotions of people whom one has ceased to love. Sibyl Vane seemed to him to be absurdly melodramatic. Her tears and sobs annoyed him.

“I am going,” he said at last in his calm clear voice. “I don’t wish to be unkind, but I can’t see you again. You have disappointed me.”

She wept silently, and made no answer, but crept nearer. Her little hands stretched blindly out, and appeared to be seeking for him. He turned on his heel and left the room. In a few moments he was out of the theatre.

Where he went to he hardly knew. He remembered wandering through dimly lit streets, past gaunt, black-shadowed archways and evil-looking houses. Women with hoarse voices and harsh laughter had called after him. Drunkards had reeled by, cursing and chattering to themselves like monstrous apes. He had seen grotesque children huddled upon door-steps, and heard shrieks and oaths from gloomy courts.

As the dawn was just breaking, he found himself close to Covent Garden. The darkness lifted, and, flushed with faint fires, the sky hollowed itself into a perfect pearl. Huge carts filled with nodding lilies rumbled slowly down the polished empty street. The air was heavy with the perfume of the flowers, and their beauty seemed to bring him an anodyne for his pain. He followed into the market and watched the men unloading their waggons. A white-smocked carter offered him some cherries. He thanked him, wondered why he refused to accept any money for them, and began to eat them listlessly. They had been plucked at midnight, and the coldness of the moon had entered into them. A long line of boys carrying crates of striped tulips, and of yellow and red roses, defiled in front of him, threading their way through the huge, jade-green piles of vegetables. Under the portico, with its grey, sun-bleached pillars, loitered a troop of draggled bareheaded girls, waiting for the auction to be over. Others crowded round the swinging doors of the coffee-house in the piazza. The heavy cart-horses slipped and stamped upon the rough stones, shaking their bells and trappings. Some of the drivers were lying asleep on a pile of sacks. Iris-necked and pink-footed, the pigeons ran about picking up seeds.

After a little while, he hailed a hansom and drove home. For a few moments he loitered upon the doorstep, looking round at the silent square, with its blank, close-shuttered windows and its staring blinds. The sky was pure opal now, and the roofs of the houses glistened like silver against it. From some chimney opposite a thin wreath of smoke was rising. It curled, a violet riband, through the nacre-coloured air.

In the huge gilt Venetian lantern, spoil of some Doge’s barge, that hung from the ceiling of the great, oak-panelled hall of entrance, lights were still burning from three flickering jets: thin blue petals of flame they seemed, rimmed with white fire. He turned them out and, having thrown his hat and cape on the table, passed through the library towards the door of his bedroom, a large octagonal chamber on the ground floor that, in his new-born feeling for luxury, he had just had decorated for himself and hung with some curious Renaissance tapestries that had been discovered stored in a disused attic at Selby Royal. As he was turning the handle of the door, his eye fell upon the portrait Basil Hallward had painted of him. He started back as if in surprise. Then he went on into his own room, looking somewhat puzzled. After he had taken the button-hole out of his coat, he seemed to hesitate. Finally, he came back, went over to the picture, and examined it. In the dim arrested light that struggled through the cream-coloured silk blinds, the face appeared to him to be a little changed. The expression looked different. One would have said that there was a touch of cruelty in the mouth. It was certainly strange.

He turned round and, walking to the window, drew up the blind. The bright dawn flooded the room and swept the fantastic shadows into dusky corners, where they lay shuddering. But the strange expression that he had noticed in the face of the portrait seemed to linger there, to be more intensified even. The quivering ardent sunlight showed him the lines of cruelty round the mouth as clearly as if he had been looking into a mirror after he had done some dreadful thing.

He winced and, taking up from the table an oval glass framed in ivory Cupids, one of Lord Henry’s many presents to him, glanced hurriedly into its polished depths. No line like that warped his red lips. What did it mean?

He rubbed his eyes, and came close to the picture, and examined it again. There were no signs of any change when he looked into the actual painting, and yet there was no doubt that the whole expression had altered. It was not a mere fancy of his own. The thing was horribly apparent.

He threw himself into a chair and began to think. Suddenly there flashed across his mind what he had said in Basil Hallward’s studio the day the picture had been finished. Yes, he remembered it perfectly. He had uttered a mad wish that he himself might remain young, and the portrait grow old; that his own beauty might be untarnished, and the face on the canvas bear the burden of his passions and his sins; that the painted image might be seared with the lines of suffering and thought, and that he might keep all the delicate bloom and loveliness of his then just conscious boyhood. Surely his wish had not been fulfilled? Such things were impossible. It seemed monstrous even to think of them. And, yet, there was the picture before him, with the touch of cruelty in the mouth.

Cruelty! Had he been cruel? It was the girl’s fault, not his. He had dreamed of her as a great artist, had given his love to her because he had thought her great. Then she had disappointed him. She had been shallow and unworthy. And, yet, a feeling of infinite regret came over him, as he thought of her lying at his feet sobbing like a little child. He remembered with what callousness he had watched her. Why had he been made like that? Why had such a soul been given to him? But he had suffered also. During the three terrible hours that the play had lasted, he had lived centuries of pain, aeon upon aeon of torture. His life was well worth hers. She had marred him for a moment, if he had wounded her for an age. Besides, women were better suited to bear sorrow than men. They lived on their emotions. They only thought of their emotions. When they took lovers, it was merely to have some one with whom they could have scenes. Lord Henry had told him that, and Lord Henry knew what women were. Why should he trouble about Sibyl Vane? She was nothing to him now.

But the picture? What was he to say of that? It held the secret of his life, and told his story. It had taught him to love his own beauty. Would it teach him to loathe his own soul? Would he ever look at it again?

No; it was merely an illusion wrought on the troubled senses. The horrible night that he had passed had left phantoms behind it. Suddenly there had fallen upon his brain that tiny scarlet speck that makes men mad. The picture had not changed. It was folly to think so.

Yet it was watching him, with its beautiful marred face and its cruel smile. Its bright hair gleamed in the early sunlight. Its blue eyes met his own. A sense of infinite pity, not for himself, but for the painted image of himself, came over him. It had altered already, and would alter more. Its gold would wither into grey. Its red and white roses would die. For every sin that he committed, a stain would fleck and wreck its fairness. But he would not sin. The picture, changed or unchanged, would be to him the visible emblem of conscience. He would resist temptation. He would not see Lord Henry any more—would not, at any rate, listen to those subtle poisonous theories that in Basil Hallward’s garden had first stirred within him the passion for impossible things. He would go back to Sibyl Vane, make her amends, marry her, try to love her again. Yes, it was his duty to do so. She must have suffered more than he had. Poor child! He had been selfish and cruel to her. The fascination that she had exercised over him would return. They would be happy together. His life with her would be beautiful and pure.

He got up from his chair and drew a large screen right in front of the portrait, shuddering as he glanced at it. “How horrible!” he murmured to himself, and he walked across to the window and opened it. When he stepped out on to the grass, he drew a deep breath. The fresh morning air seemed to drive away all his sombre passions. He thought only of Sibyl. A faint echo of his love came back to him. He repeated her name over and over again. The birds that were singing in the dew-drenched garden seemed to be telling the flowers about her.$kitap$, 1768) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 7, $kitap$Chapter VIII$kitap$, $kitap$It was long past noon when he awoke. His valet had crept several times on tiptoe into the room to see if he was stirring, and had wondered what made his young master sleep so late. Finally his bell sounded, and Victor came in softly with a cup of tea, and a pile of letters, on a small tray of old Sevres china, and drew back the olive-satin curtains, with their shimmering blue lining, that hung in front of the three tall windows.

“Monsieur has well slept this morning,” he said, smiling.

“What o’clock is it, Victor?” asked Dorian Gray drowsily.

“One hour and a quarter, Monsieur.”

How late it was! He sat up, and having sipped some tea, turned over his letters. One of them was from Lord Henry, and had been brought by hand that morning. He hesitated for a moment, and then put it aside. The others he opened listlessly. They contained the usual collection of cards, invitations to dinner, tickets for private views, programmes of charity concerts, and the like that are showered on fashionable young men every morning during the season. There was a rather heavy bill for a chased silver Louis-Quinze toilet-set that he had not yet had the courage to send on to his guardians, who were extremely old-fashioned people and did not realize that we live in an age when unnecessary things are our only necessities; and there were several very courteously worded communications from Jermyn Street money-lenders offering to advance any sum of money at a moment’s notice and at the most reasonable rates of interest.

After about ten minutes he got up, and throwing on an elaborate dressing-gown of silk-embroidered cashmere wool, passed into the onyx-paved bathroom. The cool water refreshed him after his long sleep. He seemed to have forgotten all that he had gone through. A dim sense of having taken part in some strange tragedy came to him once or twice, but there was the unreality of a dream about it.

As soon as he was dressed, he went into the library and sat down to a light French breakfast that had been laid out for him on a small round table close to the open window. It was an exquisite day. The warm air seemed laden with spices. A bee flew in and buzzed round the blue-dragon bowl that, filled with sulphur-yellow roses, stood before him. He felt perfectly happy.

Suddenly his eye fell on the screen that he had placed in front of the portrait, and he started.

“Too cold for Monsieur?” asked his valet, putting an omelette on the table. “I shut the window?”

Dorian shook his head. “I am not cold,” he murmured.

Was it all true? Had the portrait really changed? Or had it been simply his own imagination that had made him see a look of evil where there had been a look of joy? Surely a painted canvas could not alter? The thing was absurd. It would serve as a tale to tell Basil some day. It would make him smile.

And, yet, how vivid was his recollection of the whole thing! First in the dim twilight, and then in the bright dawn, he had seen the touch of cruelty round the warped lips. He almost dreaded his valet leaving the room. He knew that when he was alone he would have to examine the portrait. He was afraid of certainty. When the coffee and cigarettes had been brought and the man turned to go, he felt a wild desire to tell him to remain. As the door was closing behind him, he called him back. The man stood waiting for his orders. Dorian looked at him for a moment. “I am not at home to any one, Victor,” he said with a sigh. The man bowed and retired.

Then he rose from the table, lit a cigarette, and flung himself down on a luxuriously cushioned couch that stood facing the screen. The screen was an old one, of gilt Spanish leather, stamped and wrought with a rather florid Louis-Quatorze pattern. He scanned it curiously, wondering if ever before it had concealed the secret of a man’s life.

Should he move it aside, after all? Why not let it stay there? What was the use of knowing? If the thing was true, it was terrible. If it was not true, why trouble about it? But what if, by some fate or deadlier chance, eyes other than his spied behind and saw the horrible change? What should he do if Basil Hallward came and asked to look at his own picture? Basil would be sure to do that. No; the thing had to be examined, and at once. Anything would be better than this dreadful state of doubt.

He got up and locked both doors. At least he would be alone when he looked upon the mask of his shame. Then he drew the screen aside and saw himself face to face. It was perfectly true. The portrait had altered.

As he often remembered afterwards, and always with no small wonder, he found himself at first gazing at the portrait with a feeling of almost scientific interest. That such a change should have taken place was incredible to him. And yet it was a fact. Was there some subtle affinity between the chemical atoms that shaped themselves into form and colour on the canvas and the soul that was within him? Could it be that what that soul thought, they realized?—that what it dreamed, they made true? Or was there some other, more terrible reason? He shuddered, and felt afraid, and, going back to the couch, lay there, gazing at the picture in sickened horror.

One thing, however, he felt that it had done for him. It had made him conscious how unjust, how cruel, he had been to Sibyl Vane. It was not too late to make reparation for that. She could still be his wife. His unreal and selfish love would yield to some higher influence, would be transformed into some nobler passion, and the portrait that Basil Hallward had painted of him would be a guide to him through life, would be to him what holiness is to some, and conscience to others, and the fear of God to us all. There were opiates for remorse, drugs that could lull the moral sense to sleep. But here was a visible symbol of the degradation of sin. Here was an ever-present sign of the ruin men brought upon their souls.

Three o’clock struck, and four, and the half-hour rang its double chime, but Dorian Gray did not stir. He was trying to gather up the scarlet threads of life and to weave them into a pattern; to find his way through the sanguine labyrinth of passion through which he was wandering. He did not know what to do, or what to think. Finally, he went over to the table and wrote a passionate letter to the girl he had loved, imploring her forgiveness and accusing himself of madness. He covered page after page with wild words of sorrow and wilder words of pain. There is a luxury in self-reproach. When we blame ourselves, we feel that no one else has a right to blame us. It is the confession, not the priest, that gives us absolution. When Dorian had finished the letter, he felt that he had been forgiven.

Suddenly there came a knock to the door, and he heard Lord Henry’s voice outside. “My dear boy, I must see you. Let me in at once. I can’t bear your shutting yourself up like this.”

He made no answer at first, but remained quite still. The knocking still continued and grew louder. Yes, it was better to let Lord Henry in, and to explain to him the new life he was going to lead, to quarrel with him if it became necessary to quarrel, to part if parting was inevitable. He jumped up, drew the screen hastily across the picture, and unlocked the door.

“I am so sorry for it all, Dorian,” said Lord Henry as he entered. “But you must not think too much about it.”

“Do you mean about Sibyl Vane?” asked the lad.

“Yes, of course,” answered Lord Henry, sinking into a chair and slowly pulling off his yellow gloves. “It is dreadful, from one point of view, but it was not your fault. Tell me, did you go behind and see her, after the play was over?”

“Yes.”

“I felt sure you had. Did you make a scene with her?”

“I was brutal, Harry—perfectly brutal. But it is all right now. I am not sorry for anything that has happened. It has taught me to know myself better.”

“Ah, Dorian, I am so glad you take it in that way! I was afraid I would find you plunged in remorse and tearing that nice curly hair of yours.”

“I have got through all that,” said Dorian, shaking his head and smiling. “I am perfectly happy now. I know what conscience is, to begin with. It is not what you told me it was. It is the divinest thing in us. Don’t sneer at it, Harry, any more—at least not before me. I want to be good. I can’t bear the idea of my soul being hideous.”

“A very charming artistic basis for ethics, Dorian! I congratulate you on it. But how are you going to begin?”

“By marrying Sibyl Vane.”

“Marrying Sibyl Vane!” cried Lord Henry, standing up and looking at him in perplexed amazement. “But, my dear Dorian—”

“Yes, Harry, I know what you are going to say. Something dreadful about marriage. Don’t say it. Don’t ever say things of that kind to me again. Two days ago I asked Sibyl to marry me. I am not going to break my word to her. She is to be my wife.”

“Your wife! Dorian! ... Didn’t you get my letter? I wrote to you this morning, and sent the note down by my own man.”

“Your letter? Oh, yes, I remember. I have not read it yet, Harry. I was afraid there might be something in it that I wouldn’t like. You cut life to pieces with your epigrams.”

“You know nothing then?”

“What do you mean?”

Lord Henry walked across the room, and sitting down by Dorian Gray, took both his hands in his own and held them tightly. “Dorian,” he said, “my letter—don’t be frightened—was to tell you that Sibyl Vane is dead.”

A cry of pain broke from the lad’s lips, and he leaped to his feet, tearing his hands away from Lord Henry’s grasp. “Dead! Sibyl dead! It is not true! It is a horrible lie! How dare you say it?”

“It is quite true, Dorian,” said Lord Henry, gravely. “It is in all the morning papers. I wrote down to you to ask you not to see any one till I came. There will have to be an inquest, of course, and you must not be mixed up in it. Things like that make a man fashionable in Paris. But in London people are so prejudiced. Here, one should never make one’s début with a scandal. One should reserve that to give an interest to one’s old age. I suppose they don’t know your name at the theatre? If they don’t, it is all right. Did any one see you going round to her room? That is an important point.”

Dorian did not answer for a few moments. He was dazed with horror. Finally he stammered, in a stifled voice, “Harry, did you say an inquest? What did you mean by that? Did Sibyl—? Oh, Harry, I can’t bear it! But be quick. Tell me everything at once.”

“I have no doubt it was not an accident, Dorian, though it must be put in that way to the public. It seems that as she was leaving the theatre with her mother, about half-past twelve or so, she said she had forgotten something upstairs. They waited some time for her, but she did not come down again. They ultimately found her lying dead on the floor of her dressing-room. She had swallowed something by mistake, some dreadful thing they use at theatres. I don’t know what it was, but it had either prussic acid or white lead in it. I should fancy it was prussic acid, as she seems to have died instantaneously.”

“Harry, Harry, it is terrible!” cried the lad.

“Yes; it is very tragic, of course, but you must not get yourself mixed up in it. I see by The Standard that she was seventeen. I should have thought she was almost younger than that. She looked such a child, and seemed to know so little about acting. Dorian, you mustn’t let this thing get on your nerves. You must come and dine with me, and afterwards we will look in at the opera. It is a Patti night, and everybody will be there. You can come to my sister’s box. She has got some smart women with her.”

“So I have murdered Sibyl Vane,” said Dorian Gray, half to himself, “murdered her as surely as if I had cut her little throat with a knife. Yet the roses are not less lovely for all that. The birds sing just as happily in my garden. And to-night I am to dine with you, and then go on to the opera, and sup somewhere, I suppose, afterwards. How extraordinarily dramatic life is! If I had read all this in a book, Harry, I think I would have wept over it. Somehow, now that it has happened actually, and to me, it seems far too wonderful for tears. Here is the first passionate love-letter I have ever written in my life. Strange, that my first passionate love-letter should have been addressed to a dead girl. Can they feel, I wonder, those white silent people we call the dead? Sibyl! Can she feel, or know, or listen? Oh, Harry, how I loved her once! It seems years ago to me now. She was everything to me. Then came that dreadful night—was it really only last night?—when she played so badly, and my heart almost broke. She explained it all to me. It was terribly pathetic. But I was not moved a bit. I thought her shallow. Suddenly something happened that made me afraid. I can’t tell you what it was, but it was terrible. I said I would go back to her. I felt I had done wrong. And now she is dead. My God! My God! Harry, what shall I do? You don’t know the danger I am in, and there is nothing to keep me straight. She would have done that for me. She had no right to kill herself. It was selfish of her.”

“My dear Dorian,” answered Lord Henry, taking a cigarette from his case and producing a gold-latten matchbox, “the only way a woman can ever reform a man is by boring him so completely that he loses all possible interest in life. If you had married this girl, you would have been wretched. Of course, you would have treated her kindly. One can always be kind to people about whom one cares nothing. But she would have soon found out that you were absolutely indifferent to her. And when a woman finds that out about her husband, she either becomes dreadfully dowdy, or wears very smart bonnets that some other woman’s husband has to pay for. I say nothing about the social mistake, which would have been abject—which, of course, I would not have allowed—but I assure you that in any case the whole thing would have been an absolute failure.”

“I suppose it would,” muttered the lad, walking up and down the room and looking horribly pale. “But I thought it was my duty. It is not my fault that this terrible tragedy has prevented my doing what was right. I remember your saying once that there is a fatality about good resolutions—that they are always made too late. Mine certainly were.”

“Good resolutions are useless attempts to interfere with scientific laws. Their origin is pure vanity. Their result is absolutely nil. They give us, now and then, some of those luxurious sterile emotions that have a certain charm for the weak. That is all that can be said for them. They are simply cheques that men draw on a bank where they have no account.”

“Harry,” cried Dorian Gray, coming over and sitting down beside him, “why is it that I cannot feel this tragedy as much as I want to? I don’t think I am heartless. Do you?”

“You have done too many foolish things during the last fortnight to be entitled to give yourself that name, Dorian,” answered Lord Henry with his sweet melancholy smile.

The lad frowned. “I don’t like that explanation, Harry,” he rejoined, “but I am glad you don’t think I am heartless. I am nothing of the kind. I know I am not. And yet I must admit that this thing that has happened does not affect me as it should. It seems to me to be simply like a wonderful ending to a wonderful play. It has all the terrible beauty of a Greek tragedy, a tragedy in which I took a great part, but by which I have not been wounded.”

“It is an interesting question,” said Lord Henry, who found an exquisite pleasure in playing on the lad’s unconscious egotism, “an extremely interesting question. I fancy that the true explanation is this: It often happens that the real tragedies of life occur in such an inartistic manner that they hurt us by their crude violence, their absolute incoherence, their absurd want of meaning, their entire lack of style. They affect us just as vulgarity affects us. They give us an impression of sheer brute force, and we revolt against that. Sometimes, however, a tragedy that possesses artistic elements of beauty crosses our lives. If these elements of beauty are real, the whole thing simply appeals to our sense of dramatic effect. Suddenly we find that we are no longer the actors, but the spectators of the play. Or rather we are both. We watch ourselves, and the mere wonder of the spectacle enthralls us. In the present case, what is it that has really happened? Some one has killed herself for love of you. I wish that I had ever had such an experience. It would have made me in love with love for the rest of my life. The people who have adored me—there have not been very many, but there have been some—have always insisted on living on, long after I had ceased to care for them, or they to care for me. They have become stout and tedious, and when I meet them, they go in at once for reminiscences. That awful memory of woman! What a fearful thing it is! And what an utter intellectual stagnation it reveals! One should absorb the colour of life, but one should never remember its details. Details are always vulgar.”

“I must sow poppies in my garden,” sighed Dorian.

“There is no necessity,” rejoined his companion. “Life has always poppies in her hands. Of course, now and then things linger. I once wore nothing but violets all through one season, as a form of artistic mourning for a romance that would not die. Ultimately, however, it did die. I forget what killed it. I think it was her proposing to sacrifice the whole world for me. That is always a dreadful moment. It fills one with the terror of eternity. Well—would you believe it?—a week ago, at Lady Hampshire’s, I found myself seated at dinner next the lady in question, and she insisted on going over the whole thing again, and digging up the past, and raking up the future. I had buried my romance in a bed of asphodel. She dragged it out again and assured me that I had spoiled her life. I am bound to state that she ate an enormous dinner, so I did not feel any anxiety. But what a lack of taste she showed! The one charm of the past is that it is the past. But women never know when the curtain has fallen. They always want a sixth act, and as soon as the interest of the play is entirely over, they propose to continue it. If they were allowed their own way, every comedy would have a tragic ending, and every tragedy would culminate in a farce. They are charmingly artificial, but they have no sense of art. You are more fortunate than I am. I assure you, Dorian, that not one of the women I have known would have done for me what Sibyl Vane did for you. Ordinary women always console themselves. Some of them do it by going in for sentimental colours. Never trust a woman who wears mauve, whatever her age may be, or a woman over thirty-five who is fond of pink ribbons. It always means that they have a history. Others find a great consolation in suddenly discovering the good qualities of their husbands. They flaunt their conjugal felicity in one’s face, as if it were the most fascinating of sins. Religion consoles some. Its mysteries have all the charm of a flirtation, a woman once told me, and I can quite understand it. Besides, nothing makes one so vain as being told that one is a sinner. Conscience makes egotists of us all. Yes; there is really no end to the consolations that women find in modern life. Indeed, I have not mentioned the most important one.”

“What is that, Harry?” said the lad listlessly.

“Oh, the obvious consolation. Taking some one else’s admirer when one loses one’s own. In good society that always whitewashes a woman. But really, Dorian, how different Sibyl Vane must have been from all the women one meets! There is something to me quite beautiful about her death. I am glad I am living in a century when such wonders happen. They make one believe in the reality of the things we all play with, such as romance, passion, and love.”

“I was terribly cruel to her. You forget that.”

“I am afraid that women appreciate cruelty, downright cruelty, more than anything else. They have wonderfully primitive instincts. We have emancipated them, but they remain slaves looking for their masters, all the same. They love being dominated. I am sure you were splendid. I have never seen you really and absolutely angry, but I can fancy how delightful you looked. And, after all, you said something to me the day before yesterday that seemed to me at the time to be merely fanciful, but that I see now was absolutely true, and it holds the key to everything.”

“What was that, Harry?”

“You said to me that Sibyl Vane represented to you all the heroines of romance—that she was Desdemona one night, and Ophelia the other; that if she died as Juliet, she came to life as Imogen.”

“She will never come to life again now,” muttered the lad, burying his face in his hands.

“No, she will never come to life. She has played her last part. But you must think of that lonely death in the tawdry dressing-room simply as a strange lurid fragment from some Jacobean tragedy, as a wonderful scene from Webster, or Ford, or Cyril Tourneur. The girl never really lived, and so she has never really died. To you at least she was always a dream, a phantom that flitted through Shakespeare’s plays and left them lovelier for its presence, a reed through which Shakespeare’s music sounded richer and more full of joy. The moment she touched actual life, she marred it, and it marred her, and so she passed away. Mourn for Ophelia, if you like. Put ashes on your head because Cordelia was strangled. Cry out against Heaven because the daughter of Brabantio died. But don’t waste your tears over Sibyl Vane. She was less real than they are.”

There was a silence. The evening darkened in the room. Noiselessly, and with silver feet, the shadows crept in from the garden. The colours faded wearily out of things.

After some time Dorian Gray looked up. “You have explained me to myself, Harry,” he murmured with something of a sigh of relief. “I felt all that you have said, but somehow I was afraid of it, and I could not express it to myself. How well you know me! But we will not talk again of what has happened. It has been a marvellous experience. That is all. I wonder if life has still in store for me anything as marvellous.”

“Life has everything in store for you, Dorian. There is nothing that you, with your extraordinary good looks, will not be able to do.”

“But suppose, Harry, I became haggard, and old, and wrinkled? What then?”

“Ah, then,” said Lord Henry, rising to go, “then, my dear Dorian, you would have to fight for your victories. As it is, they are brought to you. No, you must keep your good looks. We live in an age that reads too much to be wise, and that thinks too much to be beautiful. We cannot spare you. And now you had better dress and drive down to the club. We are rather late, as it is.”

“I think I shall join you at the opera, Harry. I feel too tired to eat anything. What is the number of your sister’s box?”

“Twenty-seven, I believe. It is on the grand tier. You will see her name on the door. But I am sorry you won’t come and dine.”

“I don’t feel up to it,” said Dorian listlessly. “But I am awfully obliged to you for all that you have said to me. You are certainly my best friend. No one has ever understood me as you have.”

“We are only at the beginning of our friendship, Dorian,” answered Lord Henry, shaking him by the hand. “Good-bye. I shall see you before nine-thirty, I hope. Remember, Patti is singing.”

As he closed the door behind him, Dorian Gray touched the bell, and in a few minutes Victor appeared with the lamps and drew the blinds down. He waited impatiently for him to go. The man seemed to take an interminable time over everything.

As soon as he had left, he rushed to the screen and drew it back. No; there was no further change in the picture. It had received the news of Sibyl Vane’s death before he had known of it himself. It was conscious of the events of life as they occurred. The vicious cruelty that marred the fine lines of the mouth had, no doubt, appeared at the very moment that the girl had drunk the poison, whatever it was. Or was it indifferent to results? Did it merely take cognizance of what passed within the soul? He wondered, and hoped that some day he would see the change taking place before his very eyes, shuddering as he hoped it.

Poor Sibyl! What a romance it had all been! She had often mimicked death on the stage. Then Death himself had touched her and taken her with him. How had she played that dreadful last scene? Had she cursed him, as she died? No; she had died for love of him, and love would always be a sacrament to him now. She had atoned for everything by the sacrifice she had made of her life. He would not think any more of what she had made him go through, on that horrible night at the theatre. When he thought of her, it would be as a wonderful tragic figure sent on to the world’s stage to show the supreme reality of love. A wonderful tragic figure? Tears came to his eyes as he remembered her childlike look, and winsome fanciful ways, and shy tremulous grace. He brushed them away hastily and looked again at the picture.

He felt that the time had really come for making his choice. Or had his choice already been made? Yes, life had decided that for him—life, and his own infinite curiosity about life. Eternal youth, infinite passion, pleasures subtle and secret, wild joys and wilder sins—he was to have all these things. The portrait was to bear the burden of his shame: that was all.

A feeling of pain crept over him as he thought of the desecration that was in store for the fair face on the canvas. Once, in boyish mockery of Narcissus, he had kissed, or feigned to kiss, those painted lips that now smiled so cruelly at him. Morning after morning he had sat before the portrait wondering at its beauty, almost enamoured of it, as it seemed to him at times. Was it to alter now with every mood to which he yielded? Was it to become a monstrous and loathsome thing, to be hidden away in a locked room, to be shut out from the sunlight that had so often touched to brighter gold the waving wonder of its hair? The pity of it! the pity of it!

For a moment, he thought of praying that the horrible sympathy that existed between him and the picture might cease. It had changed in answer to a prayer; perhaps in answer to a prayer it might remain unchanged. And yet, who, that knew anything about life, would surrender the chance of remaining always young, however fantastic that chance might be, or with what fateful consequences it might be fraught? Besides, was it really under his control? Had it indeed been prayer that had produced the substitution? Might there not be some curious scientific reason for it all? If thought could exercise its influence upon a living organism, might not thought exercise an influence upon dead and inorganic things? Nay, without thought or conscious desire, might not things external to ourselves vibrate in unison with our moods and passions, atom calling to atom in secret love or strange affinity? But the reason was of no importance. He would never again tempt by a prayer any terrible power. If the picture was to alter, it was to alter. That was all. Why inquire too closely into it?

For there would be a real pleasure in watching it. He would be able to follow his mind into its secret places. This portrait would be to him the most magical of mirrors. As it had revealed to him his own body, so it would reveal to him his own soul. And when winter came upon it, he would still be standing where spring trembles on the verge of summer. When the blood crept from its face, and left behind a pallid mask of chalk with leaden eyes, he would keep the glamour of boyhood. Not one blossom of his loveliness would ever fade. Not one pulse of his life would ever weaken. Like the gods of the Greeks, he would be strong, and fleet, and joyous. What did it matter what happened to the coloured image on the canvas? He would be safe. That was everything.

He drew the screen back into its former place in front of the picture, smiling as he did so, and passed into his bedroom, where his valet was already waiting for him. An hour later he was at the opera, and Lord Henry was leaning over his chair.$kitap$, 2113) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 8, $kitap$Chapter IX$kitap$, $kitap$As he was sitting at breakfast next morning, Basil Hallward was shown into the room.

“I am so glad I have found you, Dorian,” he said gravely. “I called last night, and they told me you were at the opera. Of course, I knew that was impossible. But I wish you had left word where you had really gone to. I passed a dreadful evening, half afraid that one tragedy might be followed by another. I think you might have telegraphed for me when you heard of it first. I read of it quite by chance in a late edition of The Globe that I picked up at the club. I came here at once and was miserable at not finding you. I can’t tell you how heart-broken I am about the whole thing. I know what you must suffer. But where were you? Did you go down and see the girl’s mother? For a moment I thought of following you there. They gave the address in the paper. Somewhere in the Euston Road, isn’t it? But I was afraid of intruding upon a sorrow that I could not lighten. Poor woman! What a state she must be in! And her only child, too! What did she say about it all?”

“My dear Basil, how do I know?” murmured Dorian Gray, sipping some pale-yellow wine from a delicate, gold-beaded bubble of Venetian glass and looking dreadfully bored. “I was at the opera. You should have come on there. I met Lady Gwendolen, Harry’s sister, for the first time. We were in her box. She is perfectly charming; and Patti sang divinely. Don’t talk about horrid subjects. If one doesn’t talk about a thing, it has never happened. It is simply expression, as Harry says, that gives reality to things. I may mention that she was not the woman’s only child. There is a son, a charming fellow, I believe. But he is not on the stage. He is a sailor, or something. And now, tell me about yourself and what you are painting.”

“You went to the opera?” said Hallward, speaking very slowly and with a strained touch of pain in his voice. “You went to the opera while Sibyl Vane was lying dead in some sordid lodging? You can talk to me of other women being charming, and of Patti singing divinely, before the girl you loved has even the quiet of a grave to sleep in? Why, man, there are horrors in store for that little white body of hers!”

“Stop, Basil! I won’t hear it!” cried Dorian, leaping to his feet. “You must not tell me about things. What is done is done. What is past is past.”

“You call yesterday the past?”

“What has the actual lapse of time got to do with it? It is only shallow people who require years to get rid of an emotion. A man who is master of himself can end a sorrow as easily as he can invent a pleasure. I don’t want to be at the mercy of my emotions. I want to use them, to enjoy them, and to dominate them.”

“Dorian, this is horrible! Something has changed you completely. You look exactly the same wonderful boy who, day after day, used to come down to my studio to sit for his picture. But you were simple, natural, and affectionate then. You were the most unspoiled creature in the whole world. Now, I don’t know what has come over you. You talk as if you had no heart, no pity in you. It is all Harry’s influence. I see that.”

The lad flushed up and, going to the window, looked out for a few moments on the green, flickering, sun-lashed garden. “I owe a great deal to Harry, Basil,” he said at last, “more than I owe to you. You only taught me to be vain.”

“Well, I am punished for that, Dorian—or shall be some day.”

“I don’t know what you mean, Basil,” he exclaimed, turning round. “I don’t know what you want. What do you want?”

“I want the Dorian Gray I used to paint,” said the artist sadly.

“Basil,” said the lad, going over to him and putting his hand on his shoulder, “you have come too late. Yesterday, when I heard that Sibyl Vane had killed herself—”

“Killed herself! Good heavens! is there no doubt about that?” cried Hallward, looking up at him with an expression of horror.

“My dear Basil! Surely you don’t think it was a vulgar accident? Of course she killed herself.”

The elder man buried his face in his hands. “How fearful,” he muttered, and a shudder ran through him.

“No,” said Dorian Gray, “there is nothing fearful about it. It is one of the great romantic tragedies of the age. As a rule, people who act lead the most commonplace lives. They are good husbands, or faithful wives, or something tedious. You know what I mean—middle-class virtue and all that kind of thing. How different Sibyl was! She lived her finest tragedy. She was always a heroine. The last night she played—the night you saw her—she acted badly because she had known the reality of love. When she knew its unreality, she died, as Juliet might have died. She passed again into the sphere of art. There is something of the martyr about her. Her death has all the pathetic uselessness of martyrdom, all its wasted beauty. But, as I was saying, you must not think I have not suffered. If you had come in yesterday at a particular moment—about half-past five, perhaps, or a quarter to six—you would have found me in tears. Even Harry, who was here, who brought me the news, in fact, had no idea what I was going through. I suffered immensely. Then it passed away. I cannot repeat an emotion. No one can, except sentimentalists. And you are awfully unjust, Basil. You come down here to console me. That is charming of you. You find me consoled, and you are furious. How like a sympathetic person! You remind me of a story Harry told me about a certain philanthropist who spent twenty years of his life in trying to get some grievance redressed, or some unjust law altered—I forget exactly what it was. Finally he succeeded, and nothing could exceed his disappointment. He had absolutely nothing to do, almost died of ennui, and became a confirmed misanthrope. And besides, my dear old Basil, if you really want to console me, teach me rather to forget what has happened, or to see it from a proper artistic point of view. Was it not Gautier who used to write about la consolation des arts? I remember picking up a little vellum-covered book in your studio one day and chancing on that delightful phrase. Well, I am not like that young man you told me of when we were down at Marlow together, the young man who used to say that yellow satin could console one for all the miseries of life. I love beautiful things that one can touch and handle. Old brocades, green bronzes, lacquer-work, carved ivories, exquisite surroundings, luxury, pomp—there is much to be got from all these. But the artistic temperament that they create, or at any rate reveal, is still more to me. To become the spectator of one’s own life, as Harry says, is to escape the suffering of life. I know you are surprised at my talking to you like this. You have not realized how I have developed. I was a schoolboy when you knew me. I am a man now. I have new passions, new thoughts, new ideas. I am different, but you must not like me less. I am changed, but you must always be my friend. Of course, I am very fond of Harry. But I know that you are better than he is. You are not stronger—you are too much afraid of life—but you are better. And how happy we used to be together! Don’t leave me, Basil, and don’t quarrel with me. I am what I am. There is nothing more to be said.”

The painter felt strangely moved. The lad was infinitely dear to him, and his personality had been the great turning point in his art. He could not bear the idea of reproaching him any more. After all, his indifference was probably merely a mood that would pass away. There was so much in him that was good, so much in him that was noble.

“Well, Dorian,” he said at length, with a sad smile, “I won’t speak to you again about this horrible thing, after to-day. I only trust your name won’t be mentioned in connection with it. The inquest is to take place this afternoon. Have they summoned you?”

Dorian shook his head, and a look of annoyance passed over his face at the mention of the word “inquest.” There was something so crude and vulgar about everything of the kind. “They don’t know my name,” he answered.

“But surely she did?”

“Only my Christian name, and that I am quite sure she never mentioned to any one. She told me once that they were all rather curious to learn who I was, and that she invariably told them my name was Prince Charming. It was pretty of her. You must do me a drawing of Sibyl, Basil. I should like to have something more of her than the memory of a few kisses and some broken pathetic words.”

“I will try and do something, Dorian, if it would please you. But you must come and sit to me yourself again. I can’t get on without you.”

“I can never sit to you again, Basil. It is impossible!” he exclaimed, starting back.

The painter stared at him. “My dear boy, what nonsense!” he cried. “Do you mean to say you don’t like what I did of you? Where is it? Why have you pulled the screen in front of it? Let me look at it. It is the best thing I have ever done. Do take the screen away, Dorian. It is simply disgraceful of your servant hiding my work like that. I felt the room looked different as I came in.”

“My servant has nothing to do with it, Basil. You don’t imagine I let him arrange my room for me? He settles my flowers for me sometimes—that is all. No; I did it myself. The light was too strong on the portrait.”

“Too strong! Surely not, my dear fellow? It is an admirable place for it. Let me see it.” And Hallward walked towards the corner of the room.

A cry of terror broke from Dorian Gray’s lips, and he rushed between the painter and the screen. “Basil,” he said, looking very pale, “you must not look at it. I don’t wish you to.”

“Not look at my own work! You are not serious. Why shouldn’t I look at it?” exclaimed Hallward, laughing.

“If you try to look at it, Basil, on my word of honour I will never speak to you again as long as I live. I am quite serious. I don’t offer any explanation, and you are not to ask for any. But, remember, if you touch this screen, everything is over between us.”

Hallward was thunderstruck. He looked at Dorian Gray in absolute amazement. He had never seen him like this before. The lad was actually pallid with rage. His hands were clenched, and the pupils of his eyes were like disks of blue fire. He was trembling all over.

“Dorian!”

“Don’t speak!”

“But what is the matter? Of course I won’t look at it if you don’t want me to,” he said, rather coldly, turning on his heel and going over towards the window. “But, really, it seems rather absurd that I shouldn’t see my own work, especially as I am going to exhibit it in Paris in the autumn. I shall probably have to give it another coat of varnish before that, so I must see it some day, and why not to-day?”

“To exhibit it! You want to exhibit it?” exclaimed Dorian Gray, a strange sense of terror creeping over him. Was the world going to be shown his secret? Were people to gape at the mystery of his life? That was impossible. Something—he did not know what—had to be done at once.

“Yes; I don’t suppose you will object to that. Georges Petit is going to collect all my best pictures for a special exhibition in the Rue de Sèze, which will open the first week in October. The portrait will only be away a month. I should think you could easily spare it for that time. In fact, you are sure to be out of town. And if you keep it always behind a screen, you can’t care much about it.”

Dorian Gray passed his hand over his forehead. There were beads of perspiration there. He felt that he was on the brink of a horrible danger. “You told me a month ago that you would never exhibit it,” he cried. “Why have you changed your mind? You people who go in for being consistent have just as many moods as others have. The only difference is that your moods are rather meaningless. You can’t have forgotten that you assured me most solemnly that nothing in the world would induce you to send it to any exhibition. You told Harry exactly the same thing.” He stopped suddenly, and a gleam of light came into his eyes. He remembered that Lord Henry had said to him once, half seriously and half in jest, “If you want to have a strange quarter of an hour, get Basil to tell you why he won’t exhibit your picture. He told me why he wouldn’t, and it was a revelation to me.” Yes, perhaps Basil, too, had his secret. He would ask him and try.

“Basil,” he said, coming over quite close and looking him straight in the face, “we have each of us a secret. Let me know yours, and I shall tell you mine. What was your reason for refusing to exhibit my picture?”

The painter shuddered in spite of himself. “Dorian, if I told you, you might like me less than you do, and you would certainly laugh at me. I could not bear your doing either of those two things. If you wish me never to look at your picture again, I am content. I have always you to look at. If you wish the best work I have ever done to be hidden from the world, I am satisfied. Your friendship is dearer to me than any fame or reputation.”

“No, Basil, you must tell me,” insisted Dorian Gray. “I think I have a right to know.” His feeling of terror had passed away, and curiosity had taken its place. He was determined to find out Basil Hallward’s mystery.

“Let us sit down, Dorian,” said the painter, looking troubled. “Let us sit down. And just answer me one question. Have you noticed in the picture something curious?—something that probably at first did not strike you, but that revealed itself to you suddenly?”

“Basil!” cried the lad, clutching the arms of his chair with trembling hands and gazing at him with wild startled eyes.

“I see you did. Don’t speak. Wait till you hear what I have to say. Dorian, from the moment I met you, your personality had the most extraordinary influence over me. I was dominated, soul, brain, and power, by you. You became to me the visible incarnation of that unseen ideal whose memory haunts us artists like an exquisite dream. I worshipped you. I grew jealous of every one to whom you spoke. I wanted to have you all to myself. I was only happy when I was with you. When you were away from me, you were still present in my art.... Of course, I never let you know anything about this. It would have been impossible. You would not have understood it. I hardly understood it myself. I only knew that I had seen perfection face to face, and that the world had become wonderful to my eyes—too wonderful, perhaps, for in such mad worships there is peril, the peril of losing them, no less than the peril of keeping them.... Weeks and weeks went on, and I grew more and more absorbed in you. Then came a new development. I had drawn you as Paris in dainty armour, and as Adonis with huntsman’s cloak and polished boar-spear. Crowned with heavy lotus-blossoms you had sat on the prow of Adrian’s barge, gazing across the green turbid Nile. You had leaned over the still pool of some Greek woodland and seen in the water’s silent silver the marvel of your own face. And it had all been what art should be—unconscious, ideal, and remote. One day, a fatal day I sometimes think, I determined to paint a wonderful portrait of you as you actually are, not in the costume of dead ages, but in your own dress and in your own time. Whether it was the realism of the method, or the mere wonder of your own personality, thus directly presented to me without mist or veil, I cannot tell. But I know that as I worked at it, every flake and film of colour seemed to me to reveal my secret. I grew afraid that others would know of my idolatry. I felt, Dorian, that I had told too much, that I had put too much of myself into it. Then it was that I resolved never to allow the picture to be exhibited. You were a little annoyed; but then you did not realize all that it meant to me. Harry, to whom I talked about it, laughed at me. But I did not mind that. When the picture was finished, and I sat alone with it, I felt that I was right.... Well, after a few days the thing left my studio, and as soon as I had got rid of the intolerable fascination of its presence, it seemed to me that I had been foolish in imagining that I had seen anything in it, more than that you were extremely good-looking and that I could paint. Even now I cannot help feeling that it is a mistake to think that the passion one feels in creation is ever really shown in the work one creates. Art is always more abstract than we fancy. Form and colour tell us of form and colour—that is all. It often seems to me that art conceals the artist far more completely than it ever reveals him. And so when I got this offer from Paris, I determined to make your portrait the principal thing in my exhibition. It never occurred to me that you would refuse. I see now that you were right. The picture cannot be shown. You must not be angry with me, Dorian, for what I have told you. As I said to Harry, once, you are made to be worshipped.”

Dorian Gray drew a long breath. The colour came back to his cheeks, and a smile played about his lips. The peril was over. He was safe for the time. Yet he could not help feeling infinite pity for the painter who had just made this strange confession to him, and wondered if he himself would ever be so dominated by the personality of a friend. Lord Henry had the charm of being very dangerous. But that was all. He was too clever and too cynical to be really fond of. Would there ever be some one who would fill him with a strange idolatry? Was that one of the things that life had in store?

“It is extraordinary to me, Dorian,” said Hallward, “that you should have seen this in the portrait. Did you really see it?”

“I saw something in it,” he answered, “something that seemed to me very curious.”

“Well, you don’t mind my looking at the thing now?”

Dorian shook his head. “You must not ask me that, Basil. I could not possibly let you stand in front of that picture.”

“You will some day, surely?”

“Never.”

“Well, perhaps you are right. And now good-bye, Dorian. You have been the one person in my life who has really influenced my art. Whatever I have done that is good, I owe to you. Ah! you don’t know what it cost me to tell you all that I have told you.”

“My dear Basil,” said Dorian, “what have you told me? Simply that you felt that you admired me too much. That is not even a compliment.”

“It was not intended as a compliment. It was a confession. Now that I have made it, something seems to have gone out of me. Perhaps one should never put one’s worship into words.”

“It was a very disappointing confession.”

“Why, what did you expect, Dorian? You didn’t see anything else in the picture, did you? There was nothing else to see?”

“No; there was nothing else to see. Why do you ask? But you mustn’t talk about worship. It is foolish. You and I are friends, Basil, and we must always remain so.”

“You have got Harry,” said the painter sadly.

“Oh, Harry!” cried the lad, with a ripple of laughter. “Harry spends his days in saying what is incredible and his evenings in doing what is improbable. Just the sort of life I would like to lead. But still I don’t think I would go to Harry if I were in trouble. I would sooner go to you, Basil.”

“You will sit to me again?”

“Impossible!”

“You spoil my life as an artist by refusing, Dorian. No man comes across two ideal things. Few come across one.”

“I can’t explain it to you, Basil, but I must never sit to you again. There is something fatal about a portrait. It has a life of its own. I will come and have tea with you. That will be just as pleasant.”

“Pleasanter for you, I am afraid,” murmured Hallward regretfully. “And now good-bye. I am sorry you won’t let me look at the picture once again. But that can’t be helped. I quite understand what you feel about it.”

As he left the room, Dorian Gray smiled to himself. Poor Basil! How little he knew of the true reason! And how strange it was that, instead of having been forced to reveal his own secret, he had succeeded, almost by chance, in wresting a secret from his friend! How much that strange confession explained to him! The painter’s absurd fits of jealousy, his wild devotion, his extravagant panegyrics, his curious reticences—he understood them all now, and he felt sorry. There seemed to him to be something tragic in a friendship so coloured by romance.

He sighed and touched the bell. The portrait must be hidden away at all costs. He could not run such a risk of discovery again. It had been mad of him to have allowed the thing to remain, even for an hour, in a room to which any of his friends had access.$kitap$, 1556) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 9, $kitap$Chapter X$kitap$, $kitap$When his servant entered, he looked at him steadfastly and wondered if he had thought of peering behind the screen. The man was quite impassive and waited for his orders. Dorian lit a cigarette and walked over to the glass and glanced into it. He could see the reflection of Victor’s face perfectly. It was like a placid mask of servility. There was nothing to be afraid of, there. Yet he thought it best to be on his guard.

Speaking very slowly, he told him to tell the house-keeper that he wanted to see her, and then to go to the frame-maker and ask him to send two of his men round at once. It seemed to him that as the man left the room his eyes wandered in the direction of the screen. Or was that merely his own fancy?

After a few moments, in her black silk dress, with old-fashioned thread mittens on her wrinkled hands, Mrs. Leaf bustled into the library. He asked her for the key of the schoolroom.

“The old schoolroom, Mr. Dorian?” she exclaimed. “Why, it is full of dust. I must get it arranged and put straight before you go into it. It is not fit for you to see, sir. It is not, indeed.”

“I don’t want it put straight, Leaf. I only want the key.”

“Well, sir, you’ll be covered with cobwebs if you go into it. Why, it hasn’t been opened for nearly five years—not since his lordship died.”

He winced at the mention of his grandfather. He had hateful memories of him. “That does not matter,” he answered. “I simply want to see the place—that is all. Give me the key.”

“And here is the key, sir,” said the old lady, going over the contents of her bunch with tremulously uncertain hands. “Here is the key. I’ll have it off the bunch in a moment. But you don’t think of living up there, sir, and you so comfortable here?”

“No, no,” he cried petulantly. “Thank you, Leaf. That will do.”

She lingered for a few moments, and was garrulous over some detail of the household. He sighed and told her to manage things as she thought best. She left the room, wreathed in smiles.

As the door closed, Dorian put the key in his pocket and looked round the room. His eye fell on a large, purple satin coverlet heavily embroidered with gold, a splendid piece of late seventeenth-century Venetian work that his grandfather had found in a convent near Bologna. Yes, that would serve to wrap the dreadful thing in. It had perhaps served often as a pall for the dead. Now it was to hide something that had a corruption of its own, worse than the corruption of death itself—something that would breed horrors and yet would never die. What the worm was to the corpse, his sins would be to the painted image on the canvas. They would mar its beauty and eat away its grace. They would defile it and make it shameful. And yet the thing would still live on. It would be always alive.

He shuddered, and for a moment he regretted that he had not told Basil the true reason why he had wished to hide the picture away. Basil would have helped him to resist Lord Henry’s influence, and the still more poisonous influences that came from his own temperament. The love that he bore him—for it was really love—had nothing in it that was not noble and intellectual. It was not that mere physical admiration of beauty that is born of the senses and that dies when the senses tire. It was such love as Michelangelo had known, and Montaigne, and Winckelmann, and Shakespeare himself. Yes, Basil could have saved him. But it was too late now. The past could always be annihilated. Regret, denial, or forgetfulness could do that. But the future was inevitable. There were passions in him that would find their terrible outlet, dreams that would make the shadow of their evil real.

He took up from the couch the great purple-and-gold texture that covered it, and, holding it in his hands, passed behind the screen. Was the face on the canvas viler than before? It seemed to him that it was unchanged, and yet his loathing of it was intensified. Gold hair, blue eyes, and rose-red lips—they all were there. It was simply the expression that had altered. That was horrible in its cruelty. Compared to what he saw in it of censure or rebuke, how shallow Basil’s reproaches about Sibyl Vane had been!—how shallow, and of what little account! His own soul was looking out at him from the canvas and calling him to judgement. A look of pain came across him, and he flung the rich pall over the picture. As he did so, a knock came to the door. He passed out as his servant entered.

“The persons are here, Monsieur.”

He felt that the man must be got rid of at once. He must not be allowed to know where the picture was being taken to. There was something sly about him, and he had thoughtful, treacherous eyes. Sitting down at the writing-table he scribbled a note to Lord Henry, asking him to send him round something to read and reminding him that they were to meet at eight-fifteen that evening.

“Wait for an answer,” he said, handing it to him, “and show the men in here.”

In two or three minutes there was another knock, and Mr. Hubbard himself, the celebrated frame-maker of South Audley Street, came in with a somewhat rough-looking young assistant. Mr. Hubbard was a florid, red-whiskered little man, whose admiration for art was considerably tempered by the inveterate impecuniosity of most of the artists who dealt with him. As a rule, he never left his shop. He waited for people to come to him. But he always made an exception in favour of Dorian Gray. There was something about Dorian that charmed everybody. It was a pleasure even to see him.

“What can I do for you, Mr. Gray?” he said, rubbing his fat freckled hands. “I thought I would do myself the honour of coming round in person. I have just got a beauty of a frame, sir. Picked it up at a sale. Old Florentine. Came from Fonthill, I believe. Admirably suited for a religious subject, Mr. Gray.”

“I am so sorry you have given yourself the trouble of coming round, Mr. Hubbard. I shall certainly drop in and look at the frame—though I don’t go in much at present for religious art—but to-day I only want a picture carried to the top of the house for me. It is rather heavy, so I thought I would ask you to lend me a couple of your men.”

“No trouble at all, Mr. Gray. I am delighted to be of any service to you. Which is the work of art, sir?”

“This,” replied Dorian, moving the screen back. “Can you move it, covering and all, just as it is? I don’t want it to get scratched going upstairs.”

“There will be no difficulty, sir,” said the genial frame-maker, beginning, with the aid of his assistant, to unhook the picture from the long brass chains by which it was suspended. “And, now, where shall we carry it to, Mr. Gray?”

“I will show you the way, Mr. Hubbard, if you will kindly follow me. Or perhaps you had better go in front. I am afraid it is right at the top of the house. We will go up by the front staircase, as it is wider.”

He held the door open for them, and they passed out into the hall and began the ascent. The elaborate character of the frame had made the picture extremely bulky, and now and then, in spite of the obsequious protests of Mr. Hubbard, who had the true tradesman’s spirited dislike of seeing a gentleman doing anything useful, Dorian put his hand to it so as to help them.

“Something of a load to carry, sir,” gasped the little man when they reached the top landing. And he wiped his shiny forehead.

“I am afraid it is rather heavy,” murmured Dorian as he unlocked the door that opened into the room that was to keep for him the curious secret of his life and hide his soul from the eyes of men.

He had not entered the place for more than four years—not, indeed, since he had used it first as a play-room when he was a child, and then as a study when he grew somewhat older. It was a large, well-proportioned room, which had been specially built by the last Lord Kelso for the use of the little grandson whom, for his strange likeness to his mother, and also for other reasons, he had always hated and desired to keep at a distance. It appeared to Dorian to have but little changed. There was the huge Italian cassone, with its fantastically painted panels and its tarnished gilt mouldings, in which he had so often hidden himself as a boy. There the satinwood book-case filled with his dog-eared schoolbooks. On the wall behind it was hanging the same ragged Flemish tapestry where a faded king and queen were playing chess in a garden, while a company of hawkers rode by, carrying hooded birds on their gauntleted wrists. How well he remembered it all! Every moment of his lonely childhood came back to him as he looked round. He recalled the stainless purity of his boyish life, and it seemed horrible to him that it was here the fatal portrait was to be hidden away. How little he had thought, in those dead days, of all that was in store for him!

But there was no other place in the house so secure from prying eyes as this. He had the key, and no one else could enter it. Beneath its purple pall, the face painted on the canvas could grow bestial, sodden, and unclean. What did it matter? No one could see it. He himself would not see it. Why should he watch the hideous corruption of his soul? He kept his youth—that was enough. And, besides, might not his nature grow finer, after all? There was no reason that the future should be so full of shame. Some love might come across his life, and purify him, and shield him from those sins that seemed to be already stirring in spirit and in flesh—those curious unpictured sins whose very mystery lent them their subtlety and their charm. Perhaps, some day, the cruel look would have passed away from the scarlet sensitive mouth, and he might show to the world Basil Hallward’s masterpiece.

No; that was impossible. Hour by hour, and week by week, the thing upon the canvas was growing old. It might escape the hideousness of sin, but the hideousness of age was in store for it. The cheeks would become hollow or flaccid. Yellow crow’s feet would creep round the fading eyes and make them horrible. The hair would lose its brightness, the mouth would gape or droop, would be foolish or gross, as the mouths of old men are. There would be the wrinkled throat, the cold, blue-veined hands, the twisted body, that he remembered in the grandfather who had been so stern to him in his boyhood. The picture had to be concealed. There was no help for it.

“Bring it in, Mr. Hubbard, please,” he said, wearily, turning round. “I am sorry I kept you so long. I was thinking of something else.”

“Always glad to have a rest, Mr. Gray,” answered the frame-maker, who was still gasping for breath. “Where shall we put it, sir?”

“Oh, anywhere. Here: this will do. I don’t want to have it hung up. Just lean it against the wall. Thanks.”

“Might one look at the work of art, sir?”

Dorian started. “It would not interest you, Mr. Hubbard,” he said, keeping his eye on the man. He felt ready to leap upon him and fling him to the ground if he dared to lift the gorgeous hanging that concealed the secret of his life. “I shan’t trouble you any more now. I am much obliged for your kindness in coming round.”

“Not at all, not at all, Mr. Gray. Ever ready to do anything for you, sir.” And Mr. Hubbard tramped downstairs, followed by the assistant, who glanced back at Dorian with a look of shy wonder in his rough uncomely face. He had never seen any one so marvellous.

When the sound of their footsteps had died away, Dorian locked the door and put the key in his pocket. He felt safe now. No one would ever look upon the horrible thing. No eye but his would ever see his shame.

On reaching the library, he found that it was just after five o’clock and that the tea had been already brought up. On a little table of dark perfumed wood thickly incrusted with nacre, a present from Lady Radley, his guardian’s wife, a pretty professional invalid, who had spent the preceding winter in Cairo, was lying a note from Lord Henry, and beside it was a book bound in yellow paper, the cover slightly torn and the edges soiled. A copy of the third edition of The St. James’s Gazette had been placed on the tea-tray. It was evident that Victor had returned. He wondered if he had met the men in the hall as they were leaving the house and had wormed out of them what they had been doing. He would be sure to miss the picture—had no doubt missed it already, while he had been laying the tea-things. The screen had not been set back, and a blank space was visible on the wall. Perhaps some night he might find him creeping upstairs and trying to force the door of the room. It was a horrible thing to have a spy in one’s house. He had heard of rich men who had been blackmailed all their lives by some servant who had read a letter, or overheard a conversation, or picked up a card with an address, or found beneath a pillow a withered flower or a shred of crumpled lace.

He sighed, and having poured himself out some tea, opened Lord Henry’s note. It was simply to say that he sent him round the evening paper, and a book that might interest him, and that he would be at the club at eight-fifteen. He opened The St. James’s languidly, and looked through it. A red pencil-mark on the fifth page caught his eye. It drew attention to the following paragraph:

INQUEST ON AN ACTRESS.—An inquest was held this morning at the Bell Tavern, Hoxton Road, by Mr. Danby, the District Coroner, on the body of Sibyl Vane, a young actress recently engaged at the Royal Theatre, Holborn. A verdict of death by misadventure was returned. Considerable sympathy was expressed for the mother of the deceased, who was greatly affected during the giving of her own evidence, and that of Dr. Birrell, who had made the post-mortem examination of the deceased.

He frowned, and tearing the paper in two, went across the room and flung the pieces away. How ugly it all was! And how horribly real ugliness made things! He felt a little annoyed with Lord Henry for having sent him the report. And it was certainly stupid of him to have marked it with red pencil. Victor might have read it. The man knew more than enough English for that.

Perhaps he had read it and had begun to suspect something. And, yet, what did it matter? What had Dorian Gray to do with Sibyl Vane’s death? There was nothing to fear. Dorian Gray had not killed her.

His eye fell on the yellow book that Lord Henry had sent him. What was it, he wondered. He went towards the little, pearl-coloured octagonal stand that had always looked to him like the work of some strange Egyptian bees that wrought in silver, and taking up the volume, flung himself into an arm-chair and began to turn over the leaves. After a few minutes he became absorbed. It was the strangest book that he had ever read. It seemed to him that in exquisite raiment, and to the delicate sound of flutes, the sins of the world were passing in dumb show before him. Things that he had dimly dreamed of were suddenly made real to him. Things of which he had never dreamed were gradually revealed.

It was a novel without a plot and with only one character, being, indeed, simply a psychological study of a certain young Parisian who spent his life trying to realize in the nineteenth century all the passions and modes of thought that belonged to every century except his own, and to sum up, as it were, in himself the various moods through which the world-spirit had ever passed, loving for their mere artificiality those renunciations that men have unwisely called virtue, as much as those natural rebellions that wise men still call sin. The style in which it was written was that curious jewelled style, vivid and obscure at once, full of argot and of archaisms, of technical expressions and of elaborate paraphrases, that characterizes the work of some of the finest artists of the French school of Symbolistes. There were in it metaphors as monstrous as orchids and as subtle in colour. The life of the senses was described in the terms of mystical philosophy. One hardly knew at times whether one was reading the spiritual ecstasies of some mediæval saint or the morbid confessions of a modern sinner. It was a poisonous book. The heavy odour of incense seemed to cling about its pages and to trouble the brain. The mere cadence of the sentences, the subtle monotony of their music, so full as it was of complex refrains and movements elaborately repeated, produced in the mind of the lad, as he passed from chapter to chapter, a form of reverie, a malady of dreaming, that made him unconscious of the falling day and creeping shadows.

Cloudless, and pierced by one solitary star, a copper-green sky gleamed through the windows. He read on by its wan light till he could read no more. Then, after his valet had reminded him several times of the lateness of the hour, he got up, and going into the next room, placed the book on the little Florentine table that always stood at his bedside and began to dress for dinner.

It was almost nine o’clock before he reached the club, where he found Lord Henry sitting alone, in the morning-room, looking very much bored.

“I am so sorry, Harry,” he cried, “but really it is entirely your fault. That book you sent me so fascinated me that I forgot how the time was going.”

“Yes, I thought you would like it,” replied his host, rising from his chair.

“I didn’t say I liked it, Harry. I said it fascinated me. There is a great difference.”

“Ah, you have discovered that?” murmured Lord Henry. And they passed into the dining-room.$kitap$, 1289) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 10, $kitap$Chapter XI$kitap$, $kitap$For years, Dorian Gray could not free himself from the influence of this book. Or perhaps it would be more accurate to say that he never sought to free himself from it. He procured from Paris no less than nine large-paper copies of the first edition, and had them bound in different colours, so that they might suit his various moods and the changing fancies of a nature over which he seemed, at times, to have almost entirely lost control. The hero, the wonderful young Parisian in whom the romantic and the scientific temperaments were so strangely blended, became to him a kind of prefiguring type of himself. And, indeed, the whole book seemed to him to contain the story of his own life, written before he had lived it.

In one point he was more fortunate than the novel’s fantastic hero. He never knew—never, indeed, had any cause to know—that somewhat grotesque dread of mirrors, and polished metal surfaces, and still water which came upon the young Parisian so early in his life, and was occasioned by the sudden decay of a beau that had once, apparently, been so remarkable. It was with an almost cruel joy—and perhaps in nearly every joy, as certainly in every pleasure, cruelty has its place—that he used to read the latter part of the book, with its really tragic, if somewhat overemphasized, account of the sorrow and despair of one who had himself lost what in others, and the world, he had most dearly valued.

For the wonderful beauty that had so fascinated Basil Hallward, and many others besides him, seemed never to leave him. Even those who had heard the most evil things against him—and from time to time strange rumours about his mode of life crept through London and became the chatter of the clubs—could not believe anything to his dishonour when they saw him. He had always the look of one who had kept himself unspotted from the world. Men who talked grossly became silent when Dorian Gray entered the room. There was something in the purity of his face that rebuked them. His mere presence seemed to recall to them the memory of the innocence that they had tarnished. They wondered how one so charming and graceful as he was could have escaped the stain of an age that was at once sordid and sensual.

Often, on returning home from one of those mysterious and prolonged absences that gave rise to such strange conjecture among those who were his friends, or thought that they were so, he himself would creep upstairs to the locked room, open the door with the key that never left him now, and stand, with a mirror, in front of the portrait that Basil Hallward had painted of him, looking now at the evil and aging face on the canvas, and now at the fair young face that laughed back at him from the polished glass. The very sharpness of the contrast used to quicken his sense of pleasure. He grew more and more enamoured of his own beauty, more and more interested in the corruption of his own soul. He would examine with minute care, and sometimes with a monstrous and terrible delight, the hideous lines that seared the wrinkling forehead or crawled around the heavy sensual mouth, wondering sometimes which were the more horrible, the signs of sin or the signs of age. He would place his white hands beside the coarse bloated hands of the picture, and smile. He mocked the misshapen body and the failing limbs.

There were moments, indeed, at night, when, lying sleepless in his own delicately scented chamber, or in the sordid room of the little ill-famed tavern near the docks which, under an assumed name and in disguise, it was his habit to frequent, he would think of the ruin he had brought upon his soul with a pity that was all the more poignant because it was purely selfish. But moments such as these were rare. That curiosity about life which Lord Henry had first stirred in him, as they sat together in the garden of their friend, seemed to increase with gratification. The more he knew, the more he desired to know. He had mad hungers that grew more ravenous as he fed them.

Yet he was not really reckless, at any rate in his relations to society. Once or twice every month during the winter, and on each Wednesday evening while the season lasted, he would throw open to the world his beautiful house and have the most celebrated musicians of the day to charm his guests with the wonders of their art. His little dinners, in the settling of which Lord Henry always assisted him, were noted as much for the careful selection and placing of those invited, as for the exquisite taste shown in the decoration of the table, with its subtle symphonic arrangements of exotic flowers, and embroidered cloths, and antique plate of gold and silver. Indeed, there were many, especially among the very young men, who saw, or fancied that they saw, in Dorian Gray the true realization of a type of which they had often dreamed in Eton or Oxford days, a type that was to combine something of the real culture of the scholar with all the grace and distinction and perfect manner of a citizen of the world. To them he seemed to be of the company of those whom Dante describes as having sought to “make themselves perfect by the worship of beauty.” Like Gautier, he was one for whom “the visible world existed.”

And, certainly, to him life itself was the first, the greatest, of the arts, and for it all the other arts seemed to be but a preparation. Fashion, by which what is really fantastic becomes for a moment universal, and dandyism, which, in its own way, is an attempt to assert the absolute modernity of beauty, had, of course, their fascination for him. His mode of dressing, and the particular styles that from time to time he affected, had their marked influence on the young exquisites of the Mayfair balls and Pall Mall club windows, who copied him in everything that he did, and tried to reproduce the accidental charm of his graceful, though to him only half-serious, fopperies.

For, while he was but too ready to accept the position that was almost immediately offered to him on his coming of age, and found, indeed, a subtle pleasure in the thought that he might really become to the London of his own day what to imperial Neronian Rome the author of the Satyricon once had been, yet in his inmost heart he desired to be something more than a mere arbiter elegantiarum, to be consulted on the wearing of a jewel, or the knotting of a necktie, or the conduct of a cane. He sought to elaborate some new scheme of life that would have its reasoned philosophy and its ordered principles, and find in the spiritualizing of the senses its highest realization.

The worship of the senses has often, and with much justice, been decried, men feeling a natural instinct of terror about passions and sensations that seem stronger than themselves, and that they are conscious of sharing with the less highly organized forms of existence. But it appeared to Dorian Gray that the true nature of the senses had never been understood, and that they had remained savage and animal merely because the world had sought to starve them into submission or to kill them by pain, instead of aiming at making them elements of a new spirituality, of which a fine instinct for beauty was to be the dominant characteristic. As he looked back upon man moving through history, he was haunted by a feeling of loss. So much had been surrendered! and to such little purpose! There had been mad wilful rejections, monstrous forms of self-torture and self-denial, whose origin was fear and whose result was a degradation infinitely more terrible than that fancied degradation from which, in their ignorance, they had sought to escape; Nature, in her wonderful irony, driving out the anchorite to feed with the wild animals of the desert and giving to the hermit the beasts of the field as his companions.

Yes: there was to be, as Lord Henry had prophesied, a new Hedonism that was to recreate life and to save it from that harsh uncomely puritanism that is having, in our own day, its curious revival. It was to have its service of the intellect, certainly, yet it was never to accept any theory or system that would involve the sacrifice of any mode of passionate experience. Its aim, indeed, was to be experience itself, and not the fruits of experience, sweet or bitter as they might be. Of the asceticism that deadens the senses, as of the vulgar profligacy that dulls them, it was to know nothing. But it was to teach man to concentrate himself upon the moments of a life that is itself but a moment.

There are few of us who have not sometimes wakened before dawn, either after one of those dreamless nights that make us almost enamoured of death, or one of those nights of horror and misshapen joy, when through the chambers of the brain sweep phantoms more terrible than reality itself, and instinct with that vivid life that lurks in all grotesques, and that lends to Gothic art its enduring vitality, this art being, one might fancy, especially the art of those whose minds have been troubled with the malady of reverie. Gradually white fingers creep through the curtains, and they appear to tremble. In black fantastic shapes, dumb shadows crawl into the corners of the room and crouch there. Outside, there is the stirring of birds among the leaves, or the sound of men going forth to their work, or the sigh and sob of the wind coming down from the hills and wandering round the silent house, as though it feared to wake the sleepers and yet must needs call forth sleep from her purple cave. Veil after veil of thin dusky gauze is lifted, and by degrees the forms and colours of things are restored to them, and we watch the dawn remaking the world in its antique pattern. The wan mirrors get back their mimic life. The flameless tapers stand where we had left them, and beside them lies the half-cut book that we had been studying, or the wired flower that we had worn at the ball, or the letter that we had been afraid to read, or that we had read too often. Nothing seems to us changed. Out of the unreal shadows of the night comes back the real life that we had known. We have to resume it where we had left off, and there steals over us a terrible sense of the necessity for the continuance of energy in the same wearisome round of stereotyped habits, or a wild longing, it may be, that our eyelids might open some morning upon a world that had been refashioned anew in the darkness for our pleasure, a world in which things would have fresh shapes and colours, and be changed, or have other secrets, a world in which the past would have little or no place, or survive, at any rate, in no conscious form of obligation or regret, the remembrance even of joy having its bitterness and the memories of pleasure their pain.

It was the creation of such worlds as these that seemed to Dorian Gray to be the true object, or amongst the true objects, of life; and in his search for sensations that would be at once new and delightful, and possess that element of strangeness that is so essential to romance, he would often adopt certain modes of thought that he knew to be really alien to his nature, abandon himself to their subtle influences, and then, having, as it were, caught their colour and satisfied his intellectual curiosity, leave them with that curious indifference that is not incompatible with a real ardour of temperament, and that, indeed, according to certain modern psychologists, is often a condition of it.

It was rumoured of him once that he was about to join the Roman Catholic communion, and certainly the Roman ritual had always a great attraction for him. The daily sacrifice, more awful really than all the sacrifices of the antique world, stirred him as much by its superb rejection of the evidence of the senses as by the primitive simplicity of its elements and the eternal pathos of the human tragedy that it sought to symbolize. He loved to kneel down on the cold marble pavement and watch the priest, in his stiff flowered dalmatic, slowly and with white hands moving aside the veil of the tabernacle, or raising aloft the jewelled, lantern-shaped monstrance with that pallid wafer that at times, one would fain think, is indeed the “panis cælestis,” the bread of angels, or, robed in the garments of the Passion of Christ, breaking the Host into the chalice and smiting his breast for his sins. The fuming censers that the grave boys, in their lace and scarlet, tossed into the air like great gilt flowers had their subtle fascination for him. As he passed out, he used to look with wonder at the black confessionals and long to sit in the dim shadow of one of them and listen to men and women whispering through the worn grating the true story of their lives.

But he never fell into the error of arresting his intellectual development by any formal acceptance of creed or system, or of mistaking, for a house in which to live, an inn that is but suitable for the sojourn of a night, or for a few hours of a night in which there are no stars and the moon is in travail. Mysticism, with its marvellous power of making common things strange to us, and the subtle antinomianism that always seems to accompany it, moved him for a season; and for a season he inclined to the materialistic doctrines of the Darwinismus movement in Germany, and found a curious pleasure in tracing the thoughts and passions of men to some pearly cell in the brain, or some white nerve in the body, delighting in the conception of the absolute dependence of the spirit on certain physical conditions, morbid or healthy, normal or diseased. Yet, as has been said of him before, no theory of life seemed to him to be of any importance compared with life itself. He felt keenly conscious of how barren all intellectual speculation is when separated from action and experiment. He knew that the senses, no less than the soul, have their spiritual mysteries to reveal.

And so he would now study perfumes and the secrets of their manufacture, distilling heavily scented oils and burning odorous gums from the East. He saw that there was no mood of the mind that had not its counterpart in the sensuous life, and set himself to discover their true relations, wondering what there was in frankincense that made one mystical, and in ambergris that stirred one’s passions, and in violets that woke the memory of dead romances, and in musk that troubled the brain, and in champak that stained the imagination; and seeking often to elaborate a real psychology of perfumes, and to estimate the several influences of sweet-smelling roots and scented, pollen-laden flowers; of aromatic balms and of dark and fragrant woods; of spikenard, that sickens; of hovenia, that makes men mad; and of aloes, that are said to be able to expel melancholy from the soul.

At another time he devoted himself entirely to music, and in a long latticed room, with a vermilion-and-gold ceiling and walls of olive-green lacquer, he used to give curious concerts in which mad gipsies tore wild music from little zithers, or grave, yellow-shawled Tunisians plucked at the strained strings of monstrous lutes, while grinning Negroes beat monotonously upon copper drums and, crouching upon scarlet mats, slim turbaned Indians blew through long pipes of reed or brass and charmed—or feigned to charm—great hooded snakes and horrible horned adders. The harsh intervals and shrill discords of barbaric music stirred him at times when Schubert’s grace, and Chopin’s beautiful sorrows, and the mighty harmonies of Beethoven himself, fell unheeded on his ear. He collected together from all parts of the world the strangest instruments that could be found, either in the tombs of dead nations or among the few savage tribes that have survived contact with Western civilizations, and loved to touch and try them. He had the mysterious juruparis of the Rio Negro Indians, that women are not allowed to look at and that even youths may not see till they have been subjected to fasting and scourging, and the earthen jars of the Peruvians that have the shrill cries of birds, and flutes of human bones such as Alfonso de Ovalle heard in Chile, and the sonorous green jaspers that are found near Cuzco and give forth a note of singular sweetness. He had painted gourds filled with pebbles that rattled when they were shaken; the long clarin of the Mexicans, into which the performer does not blow, but through which he inhales the air; the harsh ture of the Amazon tribes, that is sounded by the sentinels who sit all day long in high trees, and can be heard, it is said, at a distance of three leagues; the teponaztli, that has two vibrating tongues of wood and is beaten with sticks that are smeared with an elastic gum obtained from the milky juice of plants; the yotl-bells of the Aztecs, that are hung in clusters like grapes; and a huge cylindrical drum, covered with the skins of great serpents, like the one that Bernal Diaz saw when he went with Cortes into the Mexican temple, and of whose doleful sound he has left us so vivid a description. The fantastic character of these instruments fascinated him, and he felt a curious delight in the thought that art, like Nature, has her monsters, things of bestial shape and with hideous voices. Yet, after some time, he wearied of them, and would sit in his box at the opera, either alone or with Lord Henry, listening in rapt pleasure to “Tannhauser” and seeing in the prelude to that great work of art a presentation of the tragedy of his own soul.

On one occasion he took up the study of jewels, and appeared at a costume ball as Anne de Joyeuse, Admiral of France, in a dress covered with five hundred and sixty pearls. This taste enthralled him for years, and, indeed, may be said never to have left him. He would often spend a whole day settling and resettling in their cases the various stones that he had collected, such as the olive-green chrysoberyl that turns red by lamplight, the cymophane with its wirelike line of silver, the pistachio-coloured peridot, rose-pink and wine-yellow topazes, carbuncles of fiery scarlet with tremulous, four-rayed stars, flame-red cinnamon-stones, orange and violet spinels, and amethysts with their alternate layers of ruby and sapphire. He loved the red gold of the sunstone, and the moonstone’s pearly whiteness, and the broken rainbow of the milky opal. He procured from Amsterdam three emeralds of extraordinary size and richness of colour, and had a turquoise de la vieille roche that was the envy of all the connoisseurs.

He discovered wonderful stories, also, about jewels. In Alphonso’s Clericalis Disciplina a serpent was mentioned with eyes of real jacinth, and in the romantic history of Alexander, the Conqueror of Emathia was said to have found in the vale of Jordan snakes “with collars of real emeralds growing on their backs.” There was a gem in the brain of the dragon, Philostratus told us, and “by the exhibition of golden letters and a scarlet robe” the monster could be thrown into a magical sleep and slain. According to the great alchemist, Pierre de Boniface, the diamond rendered a man invisible, and the agate of India made him eloquent. The cornelian appeased anger, and the hyacinth provoked sleep, and the amethyst drove away the fumes of wine. The garnet cast out demons, and the hydropicus deprived the moon of her colour. The selenite waxed and waned with the moon, and the meloceus, that discovers thieves, could be affected only by the blood of kids. Leonardus Camillus had seen a white stone taken from the brain of a newly killed toad, that was a certain antidote against poison. The bezoar, that was found in the heart of the Arabian deer, was a charm that could cure the plague. In the nests of Arabian birds was the aspilates, that, according to Democritus, kept the wearer from any danger by fire.

The King of Ceilan rode through his city with a large ruby in his hand, as the ceremony of his coronation. The gates of the palace of John the Priest were “made of sardius, with the horn of the horned snake inwrought, so that no man might bring poison within.” Over the gable were “two golden apples, in which were two carbuncles,” so that the gold might shine by day and the carbuncles by night. In Lodge’s strange romance ‘A Margarite of America’, it was stated that in the chamber of the queen one could behold “all the chaste ladies of the world, inchased out of silver, looking through fair mirrours of chrysolites, carbuncles, sapphires, and greene emeraults.” Marco Polo had seen the inhabitants of Zipangu place rose-coloured pearls in the mouths of the dead. A sea-monster had been enamoured of the pearl that the diver brought to King Perozes, and had slain the thief, and mourned for seven moons over its loss. When the Huns lured the king into the great pit, he flung it away—Procopius tells the story—nor was it ever found again, though the Emperor Anastasius offered five hundred-weight of gold pieces for it. The King of Malabar had shown to a certain Venetian a rosary of three hundred and four pearls, one for every god that he worshipped.

When the Duke de Valentinois, son of Alexander VI., visited Louis XII. of France, his horse was loaded with gold leaves, according to Brantome, and his cap had double rows of rubies that threw out a great light. Charles of England had ridden in stirrups hung with four hundred and twenty-one diamonds. Richard II had a coat, valued at thirty thousand marks, which was covered with balas rubies. Hall described Henry VIII., on his way to the Tower previous to his coronation, as wearing “a jacket of raised gold, the placard embroidered with diamonds and other rich stones, and a great bauderike about his neck of large balasses.” The favourites of James I wore ear-rings of emeralds set in gold filigrane. Edward II gave to Piers Gaveston a suit of red-gold armour studded with jacinths, a collar of gold roses set with turquoise-stones, and a skull-cap parsemé with pearls. Henry II. wore jewelled gloves reaching to the elbow, and had a hawk-glove sewn with twelve rubies and fifty-two great orients. The ducal hat of Charles the Rash, the last Duke of Burgundy of his race, was hung with pear-shaped pearls and studded with sapphires.

How exquisite life had once been! How gorgeous in its pomp and decoration! Even to read of the luxury of the dead was wonderful.

Then he turned his attention to embroideries and to the tapestries that performed the office of frescoes in the chill rooms of the northern nations of Europe. As he investigated the subject—and he always had an extraordinary faculty of becoming absolutely absorbed for the moment in whatever he took up—he was almost saddened by the reflection of the ruin that time brought on beautiful and wonderful things. He, at any rate, had escaped that. Summer followed summer, and the yellow jonquils bloomed and died many times, and nights of horror repeated the story of their shame, but he was unchanged. No winter marred his face or stained his flowerlike bloom. How different it was with material things! Where had they passed to? Where was the great crocus-coloured robe, on which the gods fought against the giants, that had been worked by brown girls for the pleasure of Athena? Where the huge velarium that Nero had stretched across the Colosseum at Rome, that Titan sail of purple on which was represented the starry sky, and Apollo driving a chariot drawn by white, gilt-reined steeds? He longed to see the curious table-napkins wrought for the Priest of the Sun, on which were displayed all the dainties and viands that could be wanted for a feast; the mortuary cloth of King Chilperic, with its three hundred golden bees; the fantastic robes that excited the indignation of the Bishop of Pontus and were figured with “lions, panthers, bears, dogs, forests, rocks, hunters—all, in fact, that a painter can copy from nature”; and the coat that Charles of Orleans once wore, on the sleeves of which were embroidered the verses of a song beginning “Madame, je suis tout joyeux,” the musical accompaniment of the words being wrought in gold thread, and each note, of square shape in those days, formed with four pearls. He read of the room that was prepared at the palace at Rheims for the use of Queen Joan of Burgundy and was decorated with “thirteen hundred and twenty-one parrots, made in broidery, and blazoned with the king’s arms, and five hundred and sixty-one butterflies, whose wings were similarly ornamented with the arms of the queen, the whole worked in gold.” Catherine de Medicis had a mourning-bed made for her of black velvet powdered with crescents and suns. Its curtains were of damask, with leafy wreaths and garlands, figured upon a gold and silver ground, and fringed along the edges with broideries of pearls, and it stood in a room hung with rows of the queen’s devices in cut black velvet upon cloth of silver. Louis XIV. had gold embroidered caryatides fifteen feet high in his apartment. The state bed of Sobieski, King of Poland, was made of Smyrna gold brocade embroidered in turquoises with verses from the Koran. Its supports were of silver gilt, beautifully chased, and profusely set with enamelled and jewelled medallions. It had been taken from the Turkish camp before Vienna, and the standard of Mohammed had stood beneath the tremulous gilt of its canopy.

And so, for a whole year, he sought to accumulate the most exquisite specimens that he could find of textile and embroidered work, getting the dainty Delhi muslins, finely wrought with gold-thread palmates and stitched over with iridescent beetles’ wings; the Dacca gauzes, that from their transparency are known in the East as “woven air,” and “running water,” and “evening dew”; strange figured cloths from Java; elaborate yellow Chinese hangings; books bound in tawny satins or fair blue silks and wrought with fleurs-de-lis, birds and images; veils of lacis worked in Hungary point; Sicilian brocades and stiff Spanish velvets; Georgian work, with its gilt coins, and Japanese Foukousas, with their green-toned golds and their marvellously plumaged birds.

He had a special passion, also, for ecclesiastical vestments, as indeed he had for everything connected with the service of the Church. In the long cedar chests that lined the west gallery of his house, he had stored away many rare and beautiful specimens of what is really the raiment of the Bride of Christ, who must wear purple and jewels and fine linen that she may hide the pallid macerated body that is worn by the suffering that she seeks for and wounded by self-inflicted pain. He possessed a gorgeous cope of crimson silk and gold-thread damask, figured with a repeating pattern of golden pomegranates set in six-petalled formal blossoms, beyond which on either side was the pine-apple device wrought in seed-pearls. The orphreys were divided into panels representing scenes from the life of the Virgin, and the coronation of the Virgin was figured in coloured silks upon the hood. This was Italian work of the fifteenth century. Another cope was of green velvet, embroidered with heart-shaped groups of acanthus-leaves, from which spread long-stemmed white blossoms, the details of which were picked out with silver thread and coloured crystals. The morse bore a seraph’s head in gold-thread raised work. The orphreys were woven in a diaper of red and gold silk, and were starred with medallions of many saints and martyrs, among whom was St. Sebastian. He had chasubles, also, of amber-coloured silk, and blue silk and gold brocade, and yellow silk damask and cloth of gold, figured with representations of the Passion and Crucifixion of Christ, and embroidered with lions and peacocks and other emblems; dalmatics of white satin and pink silk damask, decorated with tulips and dolphins and fleurs-de-lis; altar frontals of crimson velvet and blue linen; and many corporals, chalice-veils, and sudaria. In the mystic offices to which such things were put, there was something that quickened his imagination.

For these treasures, and everything that he collected in his lovely house, were to be to him means of forgetfulness, modes by which he could escape, for a season, from the fear that seemed to him at times to be almost too great to be borne. Upon the walls of the lonely locked room where he had spent so much of his boyhood, he had hung with his own hands the terrible portrait whose changing features showed him the real degradation of his life, and in front of it had draped the purple-and-gold pall as a curtain. For weeks he would not go there, would forget the hideous painted thing, and get back his light heart, his wonderful joyousness, his passionate absorption in mere existence. Then, suddenly, some night he would creep out of the house, go down to dreadful places near Blue Gate Fields, and stay there, day after day, until he was driven away. On his return he would sit in front of the picture, sometimes loathing it and himself, but filled, at other times, with that pride of individualism that is half the fascination of sin, and smiling with secret pleasure at the misshapen shadow that had to bear the burden that should have been his own.

After a few years he could not endure to be long out of England, and gave up the villa that he had shared at Trouville with Lord Henry, as well as the little white walled-in house at Algiers where they had more than once spent the winter. He hated to be separated from the picture that was such a part of his life, and was also afraid that during his absence some one might gain access to the room, in spite of the elaborate bars that he had caused to be placed upon the door.

He was quite conscious that this would tell them nothing. It was true that the portrait still preserved, under all the foulness and ugliness of the face, its marked likeness to himself; but what could they learn from that? He would laugh at any one who tried to taunt him. He had not painted it. What was it to him how vile and full of shame it looked? Even if he told them, would they believe it?

Yet he was afraid. Sometimes when he was down at his great house in Nottinghamshire, entertaining the fashionable young men of his own rank who were his chief companions, and astounding the county by the wanton luxury and gorgeous splendour of his mode of life, he would suddenly leave his guests and rush back to town to see that the door had not been tampered with and that the picture was still there. What if it should be stolen? The mere thought made him cold with horror. Surely the world would know his secret then. Perhaps the world already suspected it.

For, while he fascinated many, there were not a few who distrusted him. He was very nearly blackballed at a West End club of which his birth and social position fully entitled him to become a member, and it was said that on one occasion, when he was brought by a friend into the smoking-room of the Churchill, the Duke of Berwick and another gentleman got up in a marked manner and went out. Curious stories became current about him after he had passed his twenty-fifth year. It was rumoured that he had been seen brawling with foreign sailors in a low den in the distant parts of Whitechapel, and that he consorted with thieves and coiners and knew the mysteries of their trade. His extraordinary absences became notorious, and, when he used to reappear again in society, men would whisper to each other in corners, or pass him with a sneer, or look at him with cold searching eyes, as though they were determined to discover his secret.

Of such insolences and attempted slights he, of course, took no notice, and in the opinion of most people his frank debonair manner, his charming boyish smile, and the infinite grace of that wonderful youth that seemed never to leave him, were in themselves a sufficient answer to the calumnies, for so they termed them, that were circulated about him. It was remarked, however, that some of those who had been most intimate with him appeared, after a time, to shun him. Women who had wildly adored him, and for his sake had braved all social censure and set convention at defiance, were seen to grow pallid with shame or horror if Dorian Gray entered the room.

Yet these whispered scandals only increased in the eyes of many his strange and dangerous charm. His great wealth was a certain element of security. Society—civilized society, at least—is never very ready to believe anything to the detriment of those who are both rich and fascinating. It feels instinctively that manners are of more importance than morals, and, in its opinion, the highest respectability is of much less value than the possession of a good chef. And, after all, it is a very poor consolation to be told that the man who has given one a bad dinner, or poor wine, is irreproachable in his private life. Even the cardinal virtues cannot atone for half-cold entrées, as Lord Henry remarked once, in a discussion on the subject, and there is possibly a good deal to be said for his view. For the canons of good society are, or should be, the same as the canons of art. Form is absolutely essential to it. It should have the dignity of a ceremony, as well as its unreality, and should combine the insincere character of a romantic play with the wit and beauty that make such plays delightful to us. Is insincerity such a terrible thing? I think not. It is merely a method by which we can multiply our personalities.

Such, at any rate, was Dorian Gray’s opinion. He used to wonder at the shallow psychology of those who conceive the ego in man as a thing simple, permanent, reliable, and of one essence. To him, man was a being with myriad lives and myriad sensations, a complex multiform creature that bore within itself strange legacies of thought and passion, and whose very flesh was tainted with the monstrous maladies of the dead. He loved to stroll through the gaunt cold picture-gallery of his country house and look at the various portraits of those whose blood flowed in his veins. Here was Philip Herbert, described by Francis Osborne, in his Memoires on the Reigns of Queen Elizabeth and King James, as one who was “caressed by the Court for his handsome face, which kept him not long company.” Was it young Herbert’s life that he sometimes led? Had some strange poisonous germ crept from body to body till it had reached his own? Was it some dim sense of that ruined grace that had made him so suddenly, and almost without cause, give utterance, in Basil Hallward’s studio, to the mad prayer that had so changed his life? Here, in gold-embroidered red doublet, jewelled surcoat, and gilt-edged ruff and wristbands, stood Sir Anthony Sherard, with his silver-and-black armour piled at his feet. What had this man’s legacy been? Had the lover of Giovanna of Naples bequeathed him some inheritance of sin and shame? Were his own actions merely the dreams that the dead man had not dared to realize? Here, from the fading canvas, smiled Lady Elizabeth Devereux, in her gauze hood, pearl stomacher, and pink slashed sleeves. A flower was in her right hand, and her left clasped an enamelled collar of white and damask roses. On a table by her side lay a mandolin and an apple. There were large green rosettes upon her little pointed shoes. He knew her life, and the strange stories that were told about her lovers. Had he something of her temperament in him? These oval, heavy-lidded eyes seemed to look curiously at him. What of George Willoughby, with his powdered hair and fantastic patches? How evil he looked! The face was saturnine and swarthy, and the sensual lips seemed to be twisted with disdain. Delicate lace ruffles fell over the lean yellow hands that were so overladen with rings. He had been a macaroni of the eighteenth century, and the friend, in his youth, of Lord Ferrars. What of the second Lord Beckenham, the companion of the Prince Regent in his wildest days, and one of the witnesses at the secret marriage with Mrs. Fitzherbert? How proud and handsome he was, with his chestnut curls and insolent pose! What passions had he bequeathed? The world had looked upon him as infamous. He had led the orgies at Carlton House. The star of the Garter glittered upon his breast. Beside him hung the portrait of his wife, a pallid, thin-lipped woman in black. Her blood, also, stirred within him. How curious it all seemed! And his mother with her Lady Hamilton face and her moist, wine-dashed lips—he knew what he had got from her. He had got from her his beauty, and his passion for the beauty of others. She laughed at him in her loose Bacchante dress. There were vine leaves in her hair. The purple spilled from the cup she was holding. The carnations of the painting had withered, but the eyes were still wonderful in their depth and brilliancy of colour. They seemed to follow him wherever he went.

Yet one had ancestors in literature as well as in one’s own race, nearer perhaps in type and temperament, many of them, and certainly with an influence of which one was more absolutely conscious. There were times when it appeared to Dorian Gray that the whole of history was merely the record of his own life, not as he had lived it in act and circumstance, but as his imagination had created it for him, as it had been in his brain and in his passions. He felt that he had known them all, those strange terrible figures that had passed across the stage of the world and made sin so marvellous and evil so full of subtlety. It seemed to him that in some mysterious way their lives had been his own.

The hero of the wonderful novel that had so influenced his life had himself known this curious fancy. In the seventh chapter he tells how, crowned with laurel, lest lightning might strike him, he had sat, as Tiberius, in a garden at Capri, reading the shameful books of Elephantis, while dwarfs and peacocks strutted round him and the flute-player mocked the swinger of the censer; and, as Caligula, had caroused with the green-shirted jockeys in their stables and supped in an ivory manger with a jewel-frontleted horse; and, as Domitian, had wandered through a corridor lined with marble mirrors, looking round with haggard eyes for the reflection of the dagger that was to end his days, and sick with that ennui, that terrible tædium vitæ, that comes on those to whom life denies nothing; and had peered through a clear emerald at the red shambles of the circus and then, in a litter of pearl and purple drawn by silver-shod mules, been carried through the Street of Pomegranates to a House of Gold and heard men cry on Nero Caesar as he passed by; and, as Elagabalus, had painted his face with colours, and plied the distaff among the women, and brought the Moon from Carthage and given her in mystic marriage to the Sun.

Over and over again Dorian used to read this fantastic chapter, and the two chapters immediately following, in which, as in some curious tapestries or cunningly wrought enamels, were pictured the awful and beautiful forms of those whom vice and blood and weariness had made monstrous or mad: Filippo, Duke of Milan, who slew his wife and painted her lips with a scarlet poison that her lover might suck death from the dead thing he fondled; Pietro Barbi, the Venetian, known as Paul the Second, who sought in his vanity to assume the title of Formosus, and whose tiara, valued at two hundred thousand florins, was bought at the price of a terrible sin; Gian Maria Visconti, who used hounds to chase living men and whose murdered body was covered with roses by a harlot who had loved him; the Borgia on his white horse, with Fratricide riding beside him and his mantle stained with the blood of Perotto; Pietro Riario, the young Cardinal Archbishop of Florence, child and minion of Sixtus IV., whose beauty was equalled only by his debauchery, and who received Leonora of Aragon in a pavilion of white and crimson silk, filled with nymphs and centaurs, and gilded a boy that he might serve at the feast as Ganymede or Hylas; Ezzelin, whose melancholy could be cured only by the spectacle of death, and who had a passion for red blood, as other men have for red wine—the son of the Fiend, as was reported, and one who had cheated his father at dice when gambling with him for his own soul; Giambattista Cibo, who in mockery took the name of Innocent and into whose torpid veins the blood of three lads was infused by a Jewish doctor; Sigismondo Malatesta, the lover of Isotta and the lord of Rimini, whose effigy was burned at Rome as the enemy of God and man, who strangled Polyssena with a napkin, and gave poison to Ginevra d’Este in a cup of emerald, and in honour of a shameful passion built a pagan church for Christian worship; Charles VI., who had so wildly adored his brother’s wife that a leper had warned him of the insanity that was coming on him, and who, when his brain had sickened and grown strange, could only be soothed by Saracen cards painted with the images of love and death and madness; and, in his trimmed jerkin and jewelled cap and acanthuslike curls, Grifonetto Baglioni, who slew Astorre with his bride, and Simonetto with his page, and whose comeliness was such that, as he lay dying in the yellow piazza of Perugia, those who had hated him could not choose but weep, and Atalanta, who had cursed him, blessed him.

There was a horrible fascination in them all. He saw them at night, and they troubled his imagination in the day. The Renaissance knew of strange manners of poisoning—poisoning by a helmet and a lighted torch, by an embroidered glove and a jewelled fan, by a gilded pomander and by an amber chain. Dorian Gray had been poisoned by a book. There were moments when he looked on evil simply as a mode through which he could realize his conception of the beautiful.$kitap$, 2940) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 11, $kitap$Chapter XII$kitap$, $kitap$It was on the ninth of November, the eve of his own thirty-eighth birthday, as he often remembered afterwards.

He was walking home about eleven o’clock from Lord Henry’s, where he had been dining, and was wrapped in heavy furs, as the night was cold and foggy. At the corner of Grosvenor Square and South Audley Street, a man passed him in the mist, walking very fast and with the collar of his grey ulster turned up. He had a bag in his hand. Dorian recognized him. It was Basil Hallward. A strange sense of fear, for which he could not account, came over him. He made no sign of recognition and went on quickly in the direction of his own house.

But Hallward had seen him. Dorian heard him first stopping on the pavement and then hurrying after him. In a few moments, his hand was on his arm.

“Dorian! What an extraordinary piece of luck! I have been waiting for you in your library ever since nine o’clock. Finally I took pity on your tired servant and told him to go to bed, as he let me out. I am off to Paris by the midnight train, and I particularly wanted to see you before I left. I thought it was you, or rather your fur coat, as you passed me. But I wasn’t quite sure. Didn’t you recognize me?”

“In this fog, my dear Basil? Why, I can’t even recognize Grosvenor Square. I believe my house is somewhere about here, but I don’t feel at all certain about it. I am sorry you are going away, as I have not seen you for ages. But I suppose you will be back soon?”

“No: I am going to be out of England for six months. I intend to take a studio in Paris and shut myself up till I have finished a great picture I have in my head. However, it wasn’t about myself I wanted to talk. Here we are at your door. Let me come in for a moment. I have something to say to you.”

“I shall be charmed. But won’t you miss your train?” said Dorian Gray languidly as he passed up the steps and opened the door with his latch-key.

The lamplight struggled out through the fog, and Hallward looked at his watch. “I have heaps of time,” he answered. “The train doesn’t go till twelve-fifteen, and it is only just eleven. In fact, I was on my way to the club to look for you, when I met you. You see, I shan’t have any delay about luggage, as I have sent on my heavy things. All I have with me is in this bag, and I can easily get to Victoria in twenty minutes.”

Dorian looked at him and smiled. “What a way for a fashionable painter to travel! A Gladstone bag and an ulster! Come in, or the fog will get into the house. And mind you don’t talk about anything serious. Nothing is serious nowadays. At least nothing should be.”

Hallward shook his head, as he entered, and followed Dorian into the library. There was a bright wood fire blazing in the large open hearth. The lamps were lit, and an open Dutch silver spirit-case stood, with some siphons of soda-water and large cut-glass tumblers, on a little marqueterie table.

“You see your servant made me quite at home, Dorian. He gave me everything I wanted, including your best gold-tipped cigarettes. He is a most hospitable creature. I like him much better than the Frenchman you used to have. What has become of the Frenchman, by the bye?”

Dorian shrugged his shoulders. “I believe he married Lady Radley’s maid, and has established her in Paris as an English dressmaker. Anglomanie is very fashionable over there now, I hear. It seems silly of the French, doesn’t it? But—do you know?—he was not at all a bad servant. I never liked him, but I had nothing to complain about. One often imagines things that are quite absurd. He was really very devoted to me and seemed quite sorry when he went away. Have another brandy-and-soda? Or would you like hock-and-seltzer? I always take hock-and-seltzer myself. There is sure to be some in the next room.”

“Thanks, I won’t have anything more,” said the painter, taking his cap and coat off and throwing them on the bag that he had placed in the corner. “And now, my dear fellow, I want to speak to you seriously. Don’t frown like that. You make it so much more difficult for me.”

“What is it all about?” cried Dorian in his petulant way, flinging himself down on the sofa. “I hope it is not about myself. I am tired of myself to-night. I should like to be somebody else.”

“It is about yourself,” answered Hallward in his grave deep voice, “and I must say it to you. I shall only keep you half an hour.”

Dorian sighed and lit a cigarette. “Half an hour!” he murmured.

“It is not much to ask of you, Dorian, and it is entirely for your own sake that I am speaking. I think it right that you should know that the most dreadful things are being said against you in London.”

“I don’t wish to know anything about them. I love scandals about other people, but scandals about myself don’t interest me. They have not got the charm of novelty.”

“They must interest you, Dorian. Every gentleman is interested in his good name. You don’t want people to talk of you as something vile and degraded. Of course, you have your position, and your wealth, and all that kind of thing. But position and wealth are not everything. Mind you, I don’t believe these rumours at all. At least, I can’t believe them when I see you. Sin is a thing that writes itself across a man’s face. It cannot be concealed. People talk sometimes of secret vices. There are no such things. If a wretched man has a vice, it shows itself in the lines of his mouth, the droop of his eyelids, the moulding of his hands even. Somebody—I won’t mention his name, but you know him—came to me last year to have his portrait done. I had never seen him before, and had never heard anything about him at the time, though I have heard a good deal since. He offered an extravagant price. I refused him. There was something in the shape of his fingers that I hated. I know now that I was quite right in what I fancied about him. His life is dreadful. But you, Dorian, with your pure, bright, innocent face, and your marvellous untroubled youth—I can’t believe anything against you. And yet I see you very seldom, and you never come down to the studio now, and when I am away from you, and I hear all these hideous things that people are whispering about you, I don’t know what to say. Why is it, Dorian, that a man like the Duke of Berwick leaves the room of a club when you enter it? Why is it that so many gentlemen in London will neither go to your house or invite you to theirs? You used to be a friend of Lord Staveley. I met him at dinner last week. Your name happened to come up in conversation, in connection with the miniatures you have lent to the exhibition at the Dudley. Staveley curled his lip and said that you might have the most artistic tastes, but that you were a man whom no pure-minded girl should be allowed to know, and whom no chaste woman should sit in the same room with. I reminded him that I was a friend of yours, and asked him what he meant. He told me. He told me right out before everybody. It was horrible! Why is your friendship so fatal to young men? There was that wretched boy in the Guards who committed suicide. You were his great friend. There was Sir Henry Ashton, who had to leave England with a tarnished name. You and he were inseparable. What about Adrian Singleton and his dreadful end? What about Lord Kent’s only son and his career? I met his father yesterday in St. James’s Street. He seemed broken with shame and sorrow. What about the young Duke of Perth? What sort of life has he got now? What gentleman would associate with him?”

“Stop, Basil. You are talking about things of which you know nothing,” said Dorian Gray, biting his lip, and with a note of infinite contempt in his voice. “You ask me why Berwick leaves a room when I enter it. It is because I know everything about his life, not because he knows anything about mine. With such blood as he has in his veins, how could his record be clean? You ask me about Henry Ashton and young Perth. Did I teach the one his vices, and the other his debauchery? If Kent’s silly son takes his wife from the streets, what is that to me? If Adrian Singleton writes his friend’s name across a bill, am I his keeper? I know how people chatter in England. The middle classes air their moral prejudices over their gross dinner-tables, and whisper about what they call the profligacies of their betters in order to try and pretend that they are in smart society and on intimate terms with the people they slander. In this country, it is enough for a man to have distinction and brains for every common tongue to wag against him. And what sort of lives do these people, who pose as being moral, lead themselves? My dear fellow, you forget that we are in the native land of the hypocrite.”

“Dorian,” cried Hallward, “that is not the question. England is bad enough I know, and English society is all wrong. That is the reason why I want you to be fine. You have not been fine. One has a right to judge of a man by the effect he has over his friends. Yours seem to lose all sense of honour, of goodness, of purity. You have filled them with a madness for pleasure. They have gone down into the depths. You led them there. Yes: you led them there, and yet you can smile, as you are smiling now. And there is worse behind. I know you and Harry are inseparable. Surely for that reason, if for none other, you should not have made his sister’s name a by-word.”

“Take care, Basil. You go too far.”

“I must speak, and you must listen. You shall listen. When you met Lady Gwendolen, not a breath of scandal had ever touched her. Is there a single decent woman in London now who would drive with her in the park? Why, even her children are not allowed to live with her. Then there are other stories—stories that you have been seen creeping at dawn out of dreadful houses and slinking in disguise into the foulest dens in London. Are they true? Can they be true? When I first heard them, I laughed. I hear them now, and they make me shudder. What about your country-house and the life that is led there? Dorian, you don’t know what is said about you. I won’t tell you that I don’t want to preach to you. I remember Harry saying once that every man who turned himself into an amateur curate for the moment always began by saying that, and then proceeded to break his word. I do want to preach to you. I want you to lead such a life as will make the world respect you. I want you to have a clean name and a fair record. I want you to get rid of the dreadful people you associate with. Don’t shrug your shoulders like that. Don’t be so indifferent. You have a wonderful influence. Let it be for good, not for evil. They say that you corrupt every one with whom you become intimate, and that it is quite sufficient for you to enter a house for shame of some kind to follow after. I don’t know whether it is so or not. How should I know? But it is said of you. I am told things that it seems impossible to doubt. Lord Gloucester was one of my greatest friends at Oxford. He showed me a letter that his wife had written to him when she was dying alone in her villa at Mentone. Your name was implicated in the most terrible confession I ever read. I told him that it was absurd—that I knew you thoroughly, and that you were incapable of anything of the kind. Know you? I wonder do I know you? Before I could answer that, I should have to see your soul.”

“To see my soul!” muttered Dorian Gray, starting up from the sofa and turning almost white from fear.

“Yes,” answered Hallward gravely, and with deep-toned sorrow in his voice, “to see your soul. But only God can do that.”

A bitter laugh of mockery broke from the lips of the younger man. “You shall see it yourself, to-night!” he cried, seizing a lamp from the table. “Come: it is your own handiwork. Why shouldn’t you look at it? You can tell the world all about it afterwards, if you choose. Nobody would believe you. If they did believe you, they would like me all the better for it. I know the age better than you do, though you will prate about it so tediously. Come, I tell you. You have chattered enough about corruption. Now you shall look on it face to face.”

There was the madness of pride in every word he uttered. He stamped his foot upon the ground in his boyish insolent manner. He felt a terrible joy at the thought that some one else was to share his secret, and that the man who had painted the portrait that was the origin of all his shame was to be burdened for the rest of his life with the hideous memory of what he had done.

“Yes,” he continued, coming closer to him and looking steadfastly into his stern eyes, “I shall show you my soul. You shall see the thing that you fancy only God can see.”

Hallward started back. “This is blasphemy, Dorian!” he cried. “You must not say things like that. They are horrible, and they don’t mean anything.”

“You think so?” He laughed again.

“I know so. As for what I said to you to-night, I said it for your good. You know I have been always a stanch friend to you.”

“Don’t touch me. Finish what you have to say.”

A twisted flash of pain shot across the painter’s face. He paused for a moment, and a wild feeling of pity came over him. After all, what right had he to pry into the life of Dorian Gray? If he had done a tithe of what was rumoured about him, how much he must have suffered! Then he straightened himself up, and walked over to the fire-place, and stood there, looking at the burning logs with their frostlike ashes and their throbbing cores of flame.

“I am waiting, Basil,” said the young man in a hard clear voice.

He turned round. “What I have to say is this,” he cried. “You must give me some answer to these horrible charges that are made against you. If you tell me that they are absolutely untrue from beginning to end, I shall believe you. Deny them, Dorian, deny them! Can’t you see what I am going through? My God! don’t tell me that you are bad, and corrupt, and shameful.”

Dorian Gray smiled. There was a curl of contempt in his lips. “Come upstairs, Basil,” he said quietly. “I keep a diary of my life from day to day, and it never leaves the room in which it is written. I shall show it to you if you come with me.”

“I shall come with you, Dorian, if you wish it. I see I have missed my train. That makes no matter. I can go to-morrow. But don’t ask me to read anything to-night. All I want is a plain answer to my question.”

“That shall be given to you upstairs. I could not give it here. You will not have to read long.”$kitap$, 1104) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 12, $kitap$Chapter XIII$kitap$, $kitap$He passed out of the room and began the ascent, Basil Hallward following close behind. They walked softly, as men do instinctively at night. The lamp cast fantastic shadows on the wall and staircase. A rising wind made some of the windows rattle.

When they reached the top landing, Dorian set the lamp down on the floor, and taking out the key, turned it in the lock. “You insist on knowing, Basil?” he asked in a low voice.

“Yes.”

“I am delighted,” he answered, smiling. Then he added, somewhat harshly, “You are the one man in the world who is entitled to know everything about me. You have had more to do with my life than you think”; and, taking up the lamp, he opened the door and went in. A cold current of air passed them, and the light shot up for a moment in a flame of murky orange. He shuddered. “Shut the door behind you,” he whispered, as he placed the lamp on the table.

Hallward glanced round him with a puzzled expression. The room looked as if it had not been lived in for years. A faded Flemish tapestry, a curtained picture, an old Italian cassone, and an almost empty book-case—that was all that it seemed to contain, besides a chair and a table. As Dorian Gray was lighting a half-burned candle that was standing on the mantelshelf, he saw that the whole place was covered with dust and that the carpet was in holes. A mouse ran scuffling behind the wainscoting. There was a damp odour of mildew.

“So you think that it is only God who sees the soul, Basil? Draw that curtain back, and you will see mine.”

The voice that spoke was cold and cruel. “You are mad, Dorian, or playing a part,” muttered Hallward, frowning.

“You won’t? Then I must do it myself,” said the young man, and he tore the curtain from its rod and flung it on the ground.

An exclamation of horror broke from the painter’s lips as he saw in the dim light the hideous face on the canvas grinning at him. There was something in its expression that filled him with disgust and loathing. Good heavens! it was Dorian Gray’s own face that he was looking at! The horror, whatever it was, had not yet entirely spoiled that marvellous beauty. There was still some gold in the thinning hair and some scarlet on the sensual mouth. The sodden eyes had kept something of the loveliness of their blue, the noble curves had not yet completely passed away from chiselled nostrils and from plastic throat. Yes, it was Dorian himself. But who had done it? He seemed to recognize his own brushwork, and the frame was his own design. The idea was monstrous, yet he felt afraid. He seized the lighted candle, and held it to the picture. In the left-hand corner was his own name, traced in long letters of bright vermilion.

It was some foul parody, some infamous ignoble satire. He had never done that. Still, it was his own picture. He knew it, and he felt as if his blood had changed in a moment from fire to sluggish ice. His own picture! What did it mean? Why had it altered? He turned and looked at Dorian Gray with the eyes of a sick man. His mouth twitched, and his parched tongue seemed unable to articulate. He passed his hand across his forehead. It was dank with clammy sweat.

The young man was leaning against the mantelshelf, watching him with that strange expression that one sees on the faces of those who are absorbed in a play when some great artist is acting. There was neither real sorrow in it nor real joy. There was simply the passion of the spectator, with perhaps a flicker of triumph in his eyes. He had taken the flower out of his coat, and was smelling it, or pretending to do so.

“What does this mean?” cried Hallward, at last. His own voice sounded shrill and curious in his ears.

“Years ago, when I was a boy,” said Dorian Gray, crushing the flower in his hand, “you met me, flattered me, and taught me to be vain of my good looks. One day you introduced me to a friend of yours, who explained to me the wonder of youth, and you finished a portrait of me that revealed to me the wonder of beauty. In a mad moment that, even now, I don’t know whether I regret or not, I made a wish, perhaps you would call it a prayer....”

“I remember it! Oh, how well I remember it! No! the thing is impossible. The room is damp. Mildew has got into the canvas. The paints I used had some wretched mineral poison in them. I tell you the thing is impossible.”

“Ah, what is impossible?” murmured the young man, going over to the window and leaning his forehead against the cold, mist-stained glass.

“You told me you had destroyed it.”

“I was wrong. It has destroyed me.”

“I don’t believe it is my picture.”

“Can’t you see your ideal in it?” said Dorian bitterly.

“My ideal, as you call it...”

“As you called it.”

“There was nothing evil in it, nothing shameful. You were to me such an ideal as I shall never meet again. This is the face of a satyr.”

“It is the face of my soul.”

“Christ! what a thing I must have worshipped! It has the eyes of a devil.”

“Each of us has heaven and hell in him, Basil,” cried Dorian with a wild gesture of despair.

Hallward turned again to the portrait and gazed at it. “My God! If it is true,” he exclaimed, “and this is what you have done with your life, why, you must be worse even than those who talk against you fancy you to be!” He held the light up again to the canvas and examined it. The surface seemed to be quite undisturbed and as he had left it. It was from within, apparently, that the foulness and horror had come. Through some strange quickening of inner life the leprosies of sin were slowly eating the thing away. The rotting of a corpse in a watery grave was not so fearful.

His hand shook, and the candle fell from its socket on the floor and lay there sputtering. He placed his foot on it and put it out. Then he flung himself into the rickety chair that was standing by the table and buried his face in his hands.

“Good God, Dorian, what a lesson! What an awful lesson!” There was no answer, but he could hear the young man sobbing at the window. “Pray, Dorian, pray,” he murmured. “What is it that one was taught to say in one’s boyhood? ‘Lead us not into temptation. Forgive us our sins. Wash away our iniquities.’ Let us say that together. The prayer of your pride has been answered. The prayer of your repentance will be answered also. I worshipped you too much. I am punished for it. You worshipped yourself too much. We are both punished.”

Dorian Gray turned slowly around and looked at him with tear-dimmed eyes. “It is too late, Basil,” he faltered.

“It is never too late, Dorian. Let us kneel down and try if we cannot remember a prayer. Isn’t there a verse somewhere, ‘Though your sins be as scarlet, yet I will make them as white as snow’?”

“Those words mean nothing to me now.”

“Hush! Don’t say that. You have done enough evil in your life. My God! Don’t you see that accursed thing leering at us?”

Dorian Gray glanced at the picture, and suddenly an uncontrollable feeling of hatred for Basil Hallward came over him, as though it had been suggested to him by the image on the canvas, whispered into his ear by those grinning lips. The mad passions of a hunted animal stirred within him, and he loathed the man who was seated at the table, more than in his whole life he had ever loathed anything. He glanced wildly around. Something glimmered on the top of the painted chest that faced him. His eye fell on it. He knew what it was. It was a knife that he had brought up, some days before, to cut a piece of cord, and had forgotten to take away with him. He moved slowly towards it, passing Hallward as he did so. As soon as he got behind him, he seized it and turned round. Hallward stirred in his chair as if he was going to rise. He rushed at him and dug the knife into the great vein that is behind the ear, crushing the man’s head down on the table and stabbing again and again.

There was a stifled groan and the horrible sound of some one choking with blood. Three times the outstretched arms shot up convulsively, waving grotesque, stiff-fingered hands in the air. He stabbed him twice more, but the man did not move. Something began to trickle on the floor. He waited for a moment, still pressing the head down. Then he threw the knife on the table, and listened.

He could hear nothing, but the drip, drip on the threadbare carpet. He opened the door and went out on the landing. The house was absolutely quiet. No one was about. For a few seconds he stood bending over the balustrade and peering down into the black seething well of darkness. Then he took out the key and returned to the room, locking himself in as he did so.

The thing was still seated in the chair, straining over the table with bowed head, and humped back, and long fantastic arms. Had it not been for the red jagged tear in the neck and the clotted black pool that was slowly widening on the table, one would have said that the man was simply asleep.

How quickly it had all been done! He felt strangely calm, and walking over to the window, opened it and stepped out on the balcony. The wind had blown the fog away, and the sky was like a monstrous peacock’s tail, starred with myriads of golden eyes. He looked down and saw the policeman going his rounds and flashing the long beam of his lantern on the doors of the silent houses. The crimson spot of a prowling hansom gleamed at the corner and then vanished. A woman in a fluttering shawl was creeping slowly by the railings, staggering as she went. Now and then she stopped and peered back. Once, she began to sing in a hoarse voice. The policeman strolled over and said something to her. She stumbled away, laughing. A bitter blast swept across the square. The gas-lamps flickered and became blue, and the leafless trees shook their black iron branches to and fro. He shivered and went back, closing the window behind him.

Having reached the door, he turned the key and opened it. He did not even glance at the murdered man. He felt that the secret of the whole thing was not to realize the situation. The friend who had painted the fatal portrait to which all his misery had been due had gone out of his life. That was enough.

Then he remembered the lamp. It was a rather curious one of Moorish workmanship, made of dull silver inlaid with arabesques of burnished steel, and studded with coarse turquoises. Perhaps it might be missed by his servant, and questions would be asked. He hesitated for a moment, then he turned back and took it from the table. He could not help seeing the dead thing. How still it was! How horribly white the long hands looked! It was like a dreadful wax image.

Having locked the door behind him, he crept quietly downstairs. The woodwork creaked and seemed to cry out as if in pain. He stopped several times and waited. No: everything was still. It was merely the sound of his own footsteps.

When he reached the library, he saw the bag and coat in the corner. They must be hidden away somewhere. He unlocked a secret press that was in the wainscoting, a press in which he kept his own curious disguises, and put them into it. He could easily burn them afterwards. Then he pulled out his watch. It was twenty minutes to two.

He sat down and began to think. Every year—every month, almost—men were strangled in England for what he had done. There had been a madness of murder in the air. Some red star had come too close to the earth.... And yet, what evidence was there against him? Basil Hallward had left the house at eleven. No one had seen him come in again. Most of the servants were at Selby Royal. His valet had gone to bed.... Paris! Yes. It was to Paris that Basil had gone, and by the midnight train, as he had intended. With his curious reserved habits, it would be months before any suspicions would be roused. Months! Everything could be destroyed long before then.

A sudden thought struck him. He put on his fur coat and hat and went out into the hall. There he paused, hearing the slow heavy tread of the policeman on the pavement outside and seeing the flash of the bull’s-eye reflected in the window. He waited and held his breath.

After a few moments he drew back the latch and slipped out, shutting the door very gently behind him. Then he began ringing the bell. In about five minutes his valet appeared, half-dressed and looking very drowsy.

“I am sorry to have had to wake you up, Francis,” he said, stepping in; “but I had forgotten my latch-key. What time is it?”

“Ten minutes past two, sir,” answered the man, looking at the clock and blinking.

“Ten minutes past two? How horribly late! You must wake me at nine to-morrow. I have some work to do.”

“All right, sir.”

“Did any one call this evening?”

“Mr. Hallward, sir. He stayed here till eleven, and then he went away to catch his train.”

“Oh! I am sorry I didn’t see him. Did he leave any message?”

“No, sir, except that he would write to you from Paris, if he did not find you at the club.”

“That will do, Francis. Don’t forget to call me at nine to-morrow.”

“No, sir.”

The man shambled down the passage in his slippers.

Dorian Gray threw his hat and coat upon the table and passed into the library. For a quarter of an hour he walked up and down the room, biting his lip and thinking. Then he took down the Blue Book from one of the shelves and began to turn over the leaves. “Alan Campbell, 152, Hertford Street, Mayfair.” Yes; that was the man he wanted.$kitap$, 1000) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 13, $kitap$Chapter XIV$kitap$, $kitap$At nine o’clock the next morning his servant came in with a cup of chocolate on a tray and opened the shutters. Dorian was sleeping quite peacefully, lying on his right side, with one hand underneath his cheek. He looked like a boy who had been tired out with play, or study.

The man had to touch him twice on the shoulder before he woke, and as he opened his eyes a faint smile passed across his lips, as though he had been lost in some delightful dream. Yet he had not dreamed at all. His night had been untroubled by any images of pleasure or of pain. But youth smiles without any reason. It is one of its chiefest charms.

He turned round, and leaning upon his elbow, began to sip his chocolate. The mellow November sun came streaming into the room. The sky was bright, and there was a genial warmth in the air. It was almost like a morning in May.

Gradually the events of the preceding night crept with silent, blood-stained feet into his brain and reconstructed themselves there with terrible distinctness. He winced at the memory of all that he had suffered, and for a moment the same curious feeling of loathing for Basil Hallward that had made him kill him as he sat in the chair came back to him, and he grew cold with passion. The dead man was still sitting there, too, and in the sunlight now. How horrible that was! Such hideous things were for the darkness, not for the day.

He felt that if he brooded on what he had gone through he would sicken or grow mad. There were sins whose fascination was more in the memory than in the doing of them, strange triumphs that gratified the pride more than the passions, and gave to the intellect a quickened sense of joy, greater than any joy they brought, or could ever bring, to the senses. But this was not one of them. It was a thing to be driven out of the mind, to be drugged with poppies, to be strangled lest it might strangle one itself.

When the half-hour struck, he passed his hand across his forehead, and then got up hastily and dressed himself with even more than his usual care, giving a good deal of attention to the choice of his necktie and scarf-pin and changing his rings more than once. He spent a long time also over breakfast, tasting the various dishes, talking to his valet about some new liveries that he was thinking of getting made for the servants at Selby, and going through his correspondence. At some of the letters, he smiled. Three of them bored him. One he read several times over and then tore up with a slight look of annoyance in his face. “That awful thing, a woman’s memory!” as Lord Henry had once said.

After he had drunk his cup of black coffee, he wiped his lips slowly with a napkin, motioned to his servant to wait, and going over to the table, sat down and wrote two letters. One he put in his pocket, the other he handed to the valet.

“Take this round to 152, Hertford Street, Francis, and if Mr. Campbell is out of town, get his address.”

As soon as he was alone, he lit a cigarette and began sketching upon a piece of paper, drawing first flowers and bits of architecture, and then human faces. Suddenly he remarked that every face that he drew seemed to have a fantastic likeness to Basil Hallward. He frowned, and getting up, went over to the book-case and took out a volume at hazard. He was determined that he would not think about what had happened until it became absolutely necessary that he should do so.

When he had stretched himself on the sofa, he looked at the title-page of the book. It was Gautier’s “Émaux et Camées”, Charpentier’s Japanese-paper edition, with the Jacquemart etching. The binding was of citron-green leather, with a design of gilt trellis-work and dotted pomegranates. It had been given to him by Adrian Singleton. As he turned over the pages, his eye fell on the poem about the hand of Lacenaire, the cold yellow hand “du supplice encore mal lavée,” with its downy red hairs and its “doigts de faune.” He glanced at his own white taper fingers, shuddering slightly in spite of himself, and passed on, till he came to those lovely stanzas upon Venice:

Sur une gamme chromatique, Le sein de perles ruisselant, La Vénus de l’Adriatique Sort de l’eau son corps rose et blanc.

Les dômes, sur l’azur des ondes Suivant la phrase au pur contour, S’enflent comme des gorges rondes Que soulève un soupir d’amour.

L’esquif aborde et me dépose, Jetant son amarre au pilier, Devant une façade rose, Sur le marbre d’un escalier.

How exquisite they were! As one read them, one seemed to be floating down the green water-ways of the pink and pearl city, seated in a black gondola with silver prow and trailing curtains. The mere lines looked to him like those straight lines of turquoise-blue that follow one as one pushes out to the Lido. The sudden flashes of colour reminded him of the gleam of the opal-and-iris-throated birds that flutter round the tall honeycombed Campanile, or stalk, with such stately grace, through the dim, dust-stained arcades. Leaning back with half-closed eyes, he kept saying over and over to himself:

“Devant une façade rose, Sur le marbre d’un escalier.”

The whole of Venice was in those two lines. He remembered the autumn that he had passed there, and a wonderful love that had stirred him to mad delightful follies. There was romance in every place. But Venice, like Oxford, had kept the background for romance, and, to the true romantic, background was everything, or almost everything. Basil had been with him part of the time, and had gone wild over Tintoret. Poor Basil! What a horrible way for a man to die!

He sighed, and took up the volume again, and tried to forget. He read of the swallows that fly in and out of the little café at Smyrna where the Hadjis sit counting their amber beads and the turbaned merchants smoke their long tasselled pipes and talk gravely to each other; he read of the Obelisk in the Place de la Concorde that weeps tears of granite in its lonely sunless exile and longs to be back by the hot, lotus-covered Nile, where there are Sphinxes, and rose-red ibises, and white vultures with gilded claws, and crocodiles with small beryl eyes that crawl over the green steaming mud; he began to brood over those verses which, drawing music from kiss-stained marble, tell of that curious statue that Gautier compares to a contralto voice, the “monstre charmant” that couches in the porphyry-room of the Louvre. But after a time the book fell from his hand. He grew nervous, and a horrible fit of terror came over him. What if Alan Campbell should be out of England? Days would elapse before he could come back. Perhaps he might refuse to come. What could he do then? Every moment was of vital importance.

They had been great friends once, five years before—almost inseparable, indeed. Then the intimacy had come suddenly to an end. When they met in society now, it was only Dorian Gray who smiled: Alan Campbell never did.

He was an extremely clever young man, though he had no real appreciation of the visible arts, and whatever little sense of the beauty of poetry he possessed he had gained entirely from Dorian. His dominant intellectual passion was for science. At Cambridge he had spent a great deal of his time working in the laboratory, and had taken a good class in the Natural Science Tripos of his year. Indeed, he was still devoted to the study of chemistry, and had a laboratory of his own in which he used to shut himself up all day long, greatly to the annoyance of his mother, who had set her heart on his standing for Parliament and had a vague idea that a chemist was a person who made up prescriptions. He was an excellent musician, however, as well, and played both the violin and the piano better than most amateurs. In fact, it was music that had first brought him and Dorian Gray together—music and that indefinable attraction that Dorian seemed to be able to exercise whenever he wished—and, indeed, exercised often without being conscious of it. They had met at Lady Berkshire’s the night that Rubinstein played there, and after that used to be always seen together at the opera and wherever good music was going on. For eighteen months their intimacy lasted. Campbell was always either at Selby Royal or in Grosvenor Square. To him, as to many others, Dorian Gray was the type of everything that is wonderful and fascinating in life. Whether or not a quarrel had taken place between them no one ever knew. But suddenly people remarked that they scarcely spoke when they met and that Campbell seemed always to go away early from any party at which Dorian Gray was present. He had changed, too—was strangely melancholy at times, appeared almost to dislike hearing music, and would never himself play, giving as his excuse, when he was called upon, that he was so absorbed in science that he had no time left in which to practise. And this was certainly true. Every day he seemed to become more interested in biology, and his name appeared once or twice in some of the scientific reviews in connection with certain curious experiments.

This was the man Dorian Gray was waiting for. Every second he kept glancing at the clock. As the minutes went by he became horribly agitated. At last he got up and began to pace up and down the room, looking like a beautiful caged thing. He took long stealthy strides. His hands were curiously cold.

The suspense became unbearable. Time seemed to him to be crawling with feet of lead, while he by monstrous winds was being swept towards the jagged edge of some black cleft of precipice. He knew what was waiting for him there; saw it, indeed, and, shuddering, crushed with dank hands his burning lids as though he would have robbed the very brain of sight and driven the eyeballs back into their cave. It was useless. The brain had its own food on which it battened, and the imagination, made grotesque by terror, twisted and distorted as a living thing by pain, danced like some foul puppet on a stand and grinned through moving masks. Then, suddenly, time stopped for him. Yes: that blind, slow-breathing thing crawled no more, and horrible thoughts, time being dead, raced nimbly on in front, and dragged a hideous future from its grave, and showed it to him. He stared at it. Its very horror made him stone.

At last the door opened and his servant entered. He turned glazed eyes upon him.

“Mr. Campbell, sir,” said the man.

A sigh of relief broke from his parched lips, and the colour came back to his cheeks.

“Ask him to come in at once, Francis.” He felt that he was himself again. His mood of cowardice had passed away.

The man bowed and retired. In a few moments, Alan Campbell walked in, looking very stern and rather pale, his pallor being intensified by his coal-black hair and dark eyebrows.

“Alan! This is kind of you. I thank you for coming.”

“I had intended never to enter your house again, Gray. But you said it was a matter of life and death.” His voice was hard and cold. He spoke with slow deliberation. There was a look of contempt in the steady searching gaze that he turned on Dorian. He kept his hands in the pockets of his Astrakhan coat, and seemed not to have noticed the gesture with which he had been greeted.

“Yes: it is a matter of life and death, Alan, and to more than one person. Sit down.”

Campbell took a chair by the table, and Dorian sat opposite to him. The two men’s eyes met. In Dorian’s there was infinite pity. He knew that what he was going to do was dreadful.

After a strained moment of silence, he leaned across and said, very quietly, but watching the effect of each word upon the face of him he had sent for, “Alan, in a locked room at the top of this house, a room to which nobody but myself has access, a dead man is seated at a table. He has been dead ten hours now. Don’t stir, and don’t look at me like that. Who the man is, why he died, how he died, are matters that do not concern you. What you have to do is this—”

“Stop, Gray. I don’t want to know anything further. Whether what you have told me is true or not true doesn’t concern me. I entirely decline to be mixed up in your life. Keep your horrible secrets to yourself. They don’t interest me any more.”

“Alan, they will have to interest you. This one will have to interest you. I am awfully sorry for you, Alan. But I can’t help myself. You are the one man who is able to save me. I am forced to bring you into the matter. I have no option. Alan, you are scientific. You know about chemistry and things of that kind. You have made experiments. What you have got to do is to destroy the thing that is upstairs—to destroy it so that not a vestige of it will be left. Nobody saw this person come into the house. Indeed, at the present moment he is supposed to be in Paris. He will not be missed for months. When he is missed, there must be no trace of him found here. You, Alan, you must change him, and everything that belongs to him, into a handful of ashes that I may scatter in the air.”

“You are mad, Dorian.”

“Ah! I was waiting for you to call me Dorian.”

“You are mad, I tell you—mad to imagine that I would raise a finger to help you, mad to make this monstrous confession. I will have nothing to do with this matter, whatever it is. Do you think I am going to peril my reputation for you? What is it to me what devil’s work you are up to?”

“It was suicide, Alan.”

“I am glad of that. But who drove him to it? You, I should fancy.”

“Do you still refuse to do this for me?”

“Of course I refuse. I will have absolutely nothing to do with it. I don’t care what shame comes on you. You deserve it all. I should not be sorry to see you disgraced, publicly disgraced. How dare you ask me, of all men in the world, to mix myself up in this horror? I should have thought you knew more about people’s characters. Your friend Lord Henry Wotton can’t have taught you much about psychology, whatever else he has taught you. Nothing will induce me to stir a step to help you. You have come to the wrong man. Go to some of your friends. Don’t come to me.”

“Alan, it was murder. I killed him. You don’t know what he had made me suffer. Whatever my life is, he had more to do with the making or the marring of it than poor Harry has had. He may not have intended it, the result was the same.”

“Murder! Good God, Dorian, is that what you have come to? I shall not inform upon you. It is not my business. Besides, without my stirring in the matter, you are certain to be arrested. Nobody ever commits a crime without doing something stupid. But I will have nothing to do with it.”

“You must have something to do with it. Wait, wait a moment; listen to me. Only listen, Alan. All I ask of you is to perform a certain scientific experiment. You go to hospitals and dead-houses, and the horrors that you do there don’t affect you. If in some hideous dissecting-room or fetid laboratory you found this man lying on a leaden table with red gutters scooped out in it for the blood to flow through, you would simply look upon him as an admirable subject. You would not turn a hair. You would not believe that you were doing anything wrong. On the contrary, you would probably feel that you were benefiting the human race, or increasing the sum of knowledge in the world, or gratifying intellectual curiosity, or something of that kind. What I want you to do is merely what you have often done before. Indeed, to destroy a body must be far less horrible than what you are accustomed to work at. And, remember, it is the only piece of evidence against me. If it is discovered, I am lost; and it is sure to be discovered unless you help me.”

“I have no desire to help you. You forget that. I am simply indifferent to the whole thing. It has nothing to do with me.”

“Alan, I entreat you. Think of the position I am in. Just before you came I almost fainted with terror. You may know terror yourself some day. No! don’t think of that. Look at the matter purely from the scientific point of view. You don’t inquire where the dead things on which you experiment come from. Don’t inquire now. I have told you too much as it is. But I beg of you to do this. We were friends once, Alan.”

“Don’t speak about those days, Dorian—they are dead.”

“The dead linger sometimes. The man upstairs will not go away. He is sitting at the table with bowed head and outstretched arms. Alan! Alan! If you don’t come to my assistance, I am ruined. Why, they will hang me, Alan! Don’t you understand? They will hang me for what I have done.”

“There is no good in prolonging this scene. I absolutely refuse to do anything in the matter. It is insane of you to ask me.”

“You refuse?”

“Yes.”

“I entreat you, Alan.”

“It is useless.”

The same look of pity came into Dorian Gray’s eyes. Then he stretched out his hand, took a piece of paper, and wrote something on it. He read it over twice, folded it carefully, and pushed it across the table. Having done this, he got up and went over to the window.

Campbell looked at him in surprise, and then took up the paper, and opened it. As he read it, his face became ghastly pale and he fell back in his chair. A horrible sense of sickness came over him. He felt as if his heart was beating itself to death in some empty hollow.

After two or three minutes of terrible silence, Dorian turned round and came and stood behind him, putting his hand upon his shoulder.

“I am so sorry for you, Alan,” he murmured, “but you leave me no alternative. I have a letter written already. Here it is. You see the address. If you don’t help me, I must send it. If you don’t help me, I will send it. You know what the result will be. But you are going to help me. It is impossible for you to refuse now. I tried to spare you. You will do me the justice to admit that. You were stern, harsh, offensive. You treated me as no man has ever dared to treat me—no living man, at any rate. I bore it all. Now it is for me to dictate terms.”

Campbell buried his face in his hands, and a shudder passed through him.

“Yes, it is my turn to dictate terms, Alan. You know what they are. The thing is quite simple. Come, don’t work yourself into this fever. The thing has to be done. Face it, and do it.”

A groan broke from Campbell’s lips and he shivered all over. The ticking of the clock on the mantelpiece seemed to him to be dividing time into separate atoms of agony, each of which was too terrible to be borne. He felt as if an iron ring was being slowly tightened round his forehead, as if the disgrace with which he was threatened had already come upon him. The hand upon his shoulder weighed like a hand of lead. It was intolerable. It seemed to crush him.

“Come, Alan, you must decide at once.”

“I cannot do it,” he said, mechanically, as though words could alter things.

“You must. You have no choice. Don’t delay.”

He hesitated a moment. “Is there a fire in the room upstairs?”

“Yes, there is a gas-fire with asbestos.”

“I shall have to go home and get some things from the laboratory.”

“No, Alan, you must not leave the house. Write out on a sheet of notepaper what you want and my servant will take a cab and bring the things back to you.”

Campbell scrawled a few lines, blotted them, and addressed an envelope to his assistant. Dorian took the note up and read it carefully. Then he rang the bell and gave it to his valet, with orders to return as soon as possible and to bring the things with him.

As the hall door shut, Campbell started nervously, and having got up from the chair, went over to the chimney-piece. He was shivering with a kind of ague. For nearly twenty minutes, neither of the men spoke. A fly buzzed noisily about the room, and the ticking of the clock was like the beat of a hammer.

As the chime struck one, Campbell turned round, and looking at Dorian Gray, saw that his eyes were filled with tears. There was something in the purity and refinement of that sad face that seemed to enrage him. “You are infamous, absolutely infamous!” he muttered.

“Hush, Alan. You have saved my life,” said Dorian.

“Your life? Good heavens! what a life that is! You have gone from corruption to corruption, and now you have culminated in crime. In doing what I am going to do—what you force me to do—it is not of your life that I am thinking.”

“Ah, Alan,” murmured Dorian with a sigh, “I wish you had a thousandth part of the pity for me that I have for you.” He turned away as he spoke and stood looking out at the garden. Campbell made no answer.

After about ten minutes a knock came to the door, and the servant entered, carrying a large mahogany chest of chemicals, with a long coil of steel and platinum wire and two rather curiously shaped iron clamps.

“Shall I leave the things here, sir?” he asked Campbell.

“Yes,” said Dorian. “And I am afraid, Francis, that I have another errand for you. What is the name of the man at Richmond who supplies Selby with orchids?”

“Harden, sir.”

“Yes—Harden. You must go down to Richmond at once, see Harden personally, and tell him to send twice as many orchids as I ordered, and to have as few white ones as possible. In fact, I don’t want any white ones. It is a lovely day, Francis, and Richmond is a very pretty place—otherwise I wouldn’t bother you about it.”

“No trouble, sir. At what time shall I be back?”

Dorian looked at Campbell. “How long will your experiment take, Alan?” he said in a calm indifferent voice. The presence of a third person in the room seemed to give him extraordinary courage.

Campbell frowned and bit his lip. “It will take about five hours,” he answered.

“It will be time enough, then, if you are back at half-past seven, Francis. Or stay: just leave my things out for dressing. You can have the evening to yourself. I am not dining at home, so I shall not want you.”

“Thank you, sir,” said the man, leaving the room.

“Now, Alan, there is not a moment to be lost. How heavy this chest is! I’ll take it for you. You bring the other things.” He spoke rapidly and in an authoritative manner. Campbell felt dominated by him. They left the room together.

When they reached the top landing, Dorian took out the key and turned it in the lock. Then he stopped, and a troubled look came into his eyes. He shuddered. “I don’t think I can go in, Alan,” he murmured.

“It is nothing to me. I don’t require you,” said Campbell coldly.

Dorian half opened the door. As he did so, he saw the face of his portrait leering in the sunlight. On the floor in front of it the torn curtain was lying. He remembered that the night before he had forgotten, for the first time in his life, to hide the fatal canvas, and was about to rush forward, when he drew back with a shudder.

What was that loathsome red dew that gleamed, wet and glistening, on one of the hands, as though the canvas had sweated blood? How horrible it was!—more horrible, it seemed to him for the moment, than the silent thing that he knew was stretched across the table, the thing whose grotesque misshapen shadow on the spotted carpet showed him that it had not stirred, but was still there, as he had left it.

He heaved a deep breath, opened the door a little wider, and with half-closed eyes and averted head, walked quickly in, determined that he would not look even once upon the dead man. Then, stooping down and taking up the gold-and-purple hanging, he flung it right over the picture.

There he stopped, feeling afraid to turn round, and his eyes fixed themselves on the intricacies of the pattern before him. He heard Campbell bringing in the heavy chest, and the irons, and the other things that he had required for his dreadful work. He began to wonder if he and Basil Hallward had ever met, and, if so, what they had thought of each other.

“Leave me now,” said a stern voice behind him.

He turned and hurried out, just conscious that the dead man had been thrust back into the chair and that Campbell was gazing into a glistening yellow face. As he was going downstairs, he heard the key being turned in the lock.

It was long after seven when Campbell came back into the library. He was pale, but absolutely calm. “I have done what you asked me to do,” he muttered. “And now, good-bye. Let us never see each other again.”

“You have saved me from ruin, Alan. I cannot forget that,” said Dorian simply.

As soon as Campbell had left, he went upstairs. There was a horrible smell of nitric acid in the room. But the thing that had been sitting at the table was gone.$kitap$, 1811) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 14, $kitap$Chapter XV$kitap$, $kitap$That evening, at eight-thirty, exquisitely dressed and wearing a large button-hole of Parma violets, Dorian Gray was ushered into Lady Narborough’s drawing-room by bowing servants. His forehead was throbbing with maddened nerves, and he felt wildly excited, but his manner as he bent over his hostess’s hand was as easy and graceful as ever. Perhaps one never seems so much at one’s ease as when one has to play a part. Certainly no one looking at Dorian Gray that night could have believed that he had passed through a tragedy as horrible as any tragedy of our age. Those finely shaped fingers could never have clutched a knife for sin, nor those smiling lips have cried out on God and goodness. He himself could not help wondering at the calm of his demeanour, and for a moment felt keenly the terrible pleasure of a double life.

It was a small party, got up rather in a hurry by Lady Narborough, who was a very clever woman with what Lord Henry used to describe as the remains of really remarkable ugliness. She had proved an excellent wife to one of our most tedious ambassadors, and having buried her husband properly in a marble mausoleum, which she had herself designed, and married off her daughters to some rich, rather elderly men, she devoted herself now to the pleasures of French fiction, French cookery, and French esprit when she could get it.

Dorian was one of her especial favourites, and she always told him that she was extremely glad she had not met him in early life. “I know, my dear, I should have fallen madly in love with you,” she used to say, “and thrown my bonnet right over the mills for your sake. It is most fortunate that you were not thought of at the time. As it was, our bonnets were so unbecoming, and the mills were so occupied in trying to raise the wind, that I never had even a flirtation with anybody. However, that was all Narborough’s fault. He was dreadfully short-sighted, and there is no pleasure in taking in a husband who never sees anything.”

Her guests this evening were rather tedious. The fact was, as she explained to Dorian, behind a very shabby fan, one of her married daughters had come up quite suddenly to stay with her, and, to make matters worse, had actually brought her husband with her. “I think it is most unkind of her, my dear,” she whispered. “Of course I go and stay with them every summer after I come from Homburg, but then an old woman like me must have fresh air sometimes, and besides, I really wake them up. You don’t know what an existence they lead down there. It is pure unadulterated country life. They get up early, because they have so much to do, and go to bed early, because they have so little to think about. There has not been a scandal in the neighbourhood since the time of Queen Elizabeth, and consequently they all fall asleep after dinner. You shan’t sit next either of them. You shall sit by me and amuse me.”

Dorian murmured a graceful compliment and looked round the room. Yes: it was certainly a tedious party. Two of the people he had never seen before, and the others consisted of Ernest Harrowden, one of those middle-aged mediocrities so common in London clubs who have no enemies, but are thoroughly disliked by their friends; Lady Ruxton, an overdressed woman of forty-seven, with a hooked nose, who was always trying to get herself compromised, but was so peculiarly plain that to her great disappointment no one would ever believe anything against her; Mrs. Erlynne, a pushing nobody, with a delightful lisp and Venetian-red hair; Lady Alice Chapman, his hostess’s daughter, a dowdy dull girl, with one of those characteristic British faces that, once seen, are never remembered; and her husband, a red-cheeked, white-whiskered creature who, like so many of his class, was under the impression that inordinate joviality can atone for an entire lack of ideas.

He was rather sorry he had come, till Lady Narborough, looking at the great ormolu gilt clock that sprawled in gaudy curves on the mauve-draped mantelshelf, exclaimed: “How horrid of Henry Wotton to be so late! I sent round to him this morning on chance and he promised faithfully not to disappoint me.”

It was some consolation that Harry was to be there, and when the door opened and he heard his slow musical voice lending charm to some insincere apology, he ceased to feel bored.

But at dinner he could not eat anything. Plate after plate went away untasted. Lady Narborough kept scolding him for what she called “an insult to poor Adolphe, who invented the menu specially for you,” and now and then Lord Henry looked across at him, wondering at his silence and abstracted manner. From time to time the butler filled his glass with champagne. He drank eagerly, and his thirst seemed to increase.

“Dorian,” said Lord Henry at last, as the chaud-froid was being handed round, “what is the matter with you to-night? You are quite out of sorts.”

“I believe he is in love,” cried Lady Narborough, “and that he is afraid to tell me for fear I should be jealous. He is quite right. I certainly should.”

“Dear Lady Narborough,” murmured Dorian, smiling, “I have not been in love for a whole week—not, in fact, since Madame de Ferrol left town.”

“How you men can fall in love with that woman!” exclaimed the old lady. “I really cannot understand it.”

“It is simply because she remembers you when you were a little girl, Lady Narborough,” said Lord Henry. “She is the one link between us and your short frocks.”

“She does not remember my short frocks at all, Lord Henry. But I remember her very well at Vienna thirty years ago, and how décolletée she was then.”

“She is still décolletée,” he answered, taking an olive in his long fingers; “and when she is in a very smart gown she looks like an édition de luxe of a bad French novel. She is really wonderful, and full of surprises. Her capacity for family affection is extraordinary. When her third husband died, her hair turned quite gold from grief.”

“How can you, Harry!” cried Dorian.

“It is a most romantic explanation,” laughed the hostess. “But her third husband, Lord Henry! You don’t mean to say Ferrol is the fourth?”

“Certainly, Lady Narborough.”

“I don’t believe a word of it.”

“Well, ask Mr. Gray. He is one of her most intimate friends.”

“Is it true, Mr. Gray?”

“She assures me so, Lady Narborough,” said Dorian. “I asked her whether, like Marguerite de Navarre, she had their hearts embalmed and hung at her girdle. She told me she didn’t, because none of them had had any hearts at all.”

“Four husbands! Upon my word that is trop de zêle.”

“Trop d’audace, I tell her,” said Dorian.

“Oh! she is audacious enough for anything, my dear. And what is Ferrol like? I don’t know him.”

“The husbands of very beautiful women belong to the criminal classes,” said Lord Henry, sipping his wine.

Lady Narborough hit him with her fan. “Lord Henry, I am not at all surprised that the world says that you are extremely wicked.”

“But what world says that?” asked Lord Henry, elevating his eyebrows. “It can only be the next world. This world and I are on excellent terms.”

“Everybody I know says you are very wicked,” cried the old lady, shaking her head.

Lord Henry looked serious for some moments. “It is perfectly monstrous,” he said, at last, “the way people go about nowadays saying things against one behind one’s back that are absolutely and entirely true.”

“Isn’t he incorrigible?” cried Dorian, leaning forward in his chair.

“I hope so,” said his hostess, laughing. “But really, if you all worship Madame de Ferrol in this ridiculous way, I shall have to marry again so as to be in the fashion.”

“You will never marry again, Lady Narborough,” broke in Lord Henry. “You were far too happy. When a woman marries again, it is because she detested her first husband. When a man marries again, it is because he adored his first wife. Women try their luck; men risk theirs.”

“Narborough wasn’t perfect,” cried the old lady.

“If he had been, you would not have loved him, my dear lady,” was the rejoinder. “Women love us for our defects. If we have enough of them, they will forgive us everything, even our intellects. You will never ask me to dinner again after saying this, I am afraid, Lady Narborough, but it is quite true.”

“Of course it is true, Lord Henry. If we women did not love you for your defects, where would you all be? Not one of you would ever be married. You would be a set of unfortunate bachelors. Not, however, that that would alter you much. Nowadays all the married men live like bachelors, and all the bachelors like married men.”

“Fin de siêcle,” murmured Lord Henry.

“Fin du globe,” answered his hostess.

“I wish it were fin du globe,” said Dorian with a sigh. “Life is a great disappointment.”

“Ah, my dear,” cried Lady Narborough, putting on her gloves, “don’t tell me that you have exhausted life. When a man says that one knows that life has exhausted him. Lord Henry is very wicked, and I sometimes wish that I had been; but you are made to be good—you look so good. I must find you a nice wife. Lord Henry, don’t you think that Mr. Gray should get married?”

“I am always telling him so, Lady Narborough,” said Lord Henry with a bow.

“Well, we must look out for a suitable match for him. I shall go through Debrett carefully to-night and draw out a list of all the eligible young ladies.”

“With their ages, Lady Narborough?” asked Dorian.

“Of course, with their ages, slightly edited. But nothing must be done in a hurry. I want it to be what The Morning Post calls a suitable alliance, and I want you both to be happy.”

“What nonsense people talk about happy marriages!” exclaimed Lord Henry. “A man can be happy with any woman, as long as he does not love her.”

“Ah! what a cynic you are!” cried the old lady, pushing back her chair and nodding to Lady Ruxton. “You must come and dine with me soon again. You are really an admirable tonic, much better than what Sir Andrew prescribes for me. You must tell me what people you would like to meet, though. I want it to be a delightful gathering.”

“I like men who have a future and women who have a past,” he answered. “Or do you think that would make it a petticoat party?”

“I fear so,” she said, laughing, as she stood up. “A thousand pardons, my dear Lady Ruxton,” she added, “I didn’t see you hadn’t finished your cigarette.”

“Never mind, Lady Narborough. I smoke a great deal too much. I am going to limit myself, for the future.”

“Pray don’t, Lady Ruxton,” said Lord Henry. “Moderation is a fatal thing. Enough is as bad as a meal. More than enough is as good as a feast.”

Lady Ruxton glanced at him curiously. “You must come and explain that to me some afternoon, Lord Henry. It sounds a fascinating theory,” she murmured, as she swept out of the room.

“Now, mind you don’t stay too long over your politics and scandal,” cried Lady Narborough from the door. “If you do, we are sure to squabble upstairs.”

The men laughed, and Mr. Chapman got up solemnly from the foot of the table and came up to the top. Dorian Gray changed his seat and went and sat by Lord Henry. Mr. Chapman began to talk in a loud voice about the situation in the House of Commons. He guffawed at his adversaries. The word doctrinaire—word full of terror to the British mind—reappeared from time to time between his explosions. An alliterative prefix served as an ornament of oratory. He hoisted the Union Jack on the pinnacles of thought. The inherited stupidity of the race—sound English common sense he jovially termed it—was shown to be the proper bulwark for society.

A smile curved Lord Henry’s lips, and he turned round and looked at Dorian.

“Are you better, my dear fellow?” he asked. “You seemed rather out of sorts at dinner.”

“I am quite well, Harry. I am tired. That is all.”

“You were charming last night. The little duchess is quite devoted to you. She tells me she is going down to Selby.”

“She has promised to come on the twentieth.”

“Is Monmouth to be there, too?”

“Oh, yes, Harry.”

“He bores me dreadfully, almost as much as he bores her. She is very clever, too clever for a woman. She lacks the indefinable charm of weakness. It is the feet of clay that make the gold of the image precious. Her feet are very pretty, but they are not feet of clay. White porcelain feet, if you like. They have been through the fire, and what fire does not destroy, it hardens. She has had experiences.”

“How long has she been married?” asked Dorian.

“An eternity, she tells me. I believe, according to the peerage, it is ten years, but ten years with Monmouth must have been like eternity, with time thrown in. Who else is coming?”

“Oh, the Willoughbys, Lord Rugby and his wife, our hostess, Geoffrey Clouston, the usual set. I have asked Lord Grotrian.”

“I like him,” said Lord Henry. “A great many people don’t, but I find him charming. He atones for being occasionally somewhat overdressed by being always absolutely over-educated. He is a very modern type.”

“I don’t know if he will be able to come, Harry. He may have to go to Monte Carlo with his father.”

“Ah! what a nuisance people’s people are! Try and make him come. By the way, Dorian, you ran off very early last night. You left before eleven. What did you do afterwards? Did you go straight home?”

Dorian glanced at him hurriedly and frowned.

“No, Harry,” he said at last, “I did not get home till nearly three.”

“Did you go to the club?”

“Yes,” he answered. Then he bit his lip. “No, I don’t mean that. I didn’t go to the club. I walked about. I forget what I did.... How inquisitive you are, Harry! You always want to know what one has been doing. I always want to forget what I have been doing. I came in at half-past two, if you wish to know the exact time. I had left my latch-key at home, and my servant had to let me in. If you want any corroborative evidence on the subject, you can ask him.”

Lord Henry shrugged his shoulders. “My dear fellow, as if I cared! Let us go up to the drawing-room. No sherry, thank you, Mr. Chapman. Something has happened to you, Dorian. Tell me what it is. You are not yourself to-night.”

“Don’t mind me, Harry. I am irritable, and out of temper. I shall come round and see you to-morrow, or next day. Make my excuses to Lady Narborough. I shan’t go upstairs. I shall go home. I must go home.”

“All right, Dorian. I dare say I shall see you to-morrow at tea-time. The duchess is coming.”

“I will try to be there, Harry,” he said, leaving the room. As he drove back to his own house, he was conscious that the sense of terror he thought he had strangled had come back to him. Lord Henry’s casual questioning had made him lose his nerve for the moment, and he wanted his nerve still. Things that were dangerous had to be destroyed. He winced. He hated the idea of even touching them.

Yet it had to be done. He realized that, and when he had locked the door of his library, he opened the secret press into which he had thrust Basil Hallward’s coat and bag. A huge fire was blazing. He piled another log on it. The smell of the singeing clothes and burning leather was horrible. It took him three-quarters of an hour to consume everything. At the end he felt faint and sick, and having lit some Algerian pastilles in a pierced copper brazier, he bathed his hands and forehead with a cool musk-scented vinegar.

Suddenly he started. His eyes grew strangely bright, and he gnawed nervously at his underlip. Between two of the windows stood a large Florentine cabinet, made out of ebony and inlaid with ivory and blue lapis. He watched it as though it were a thing that could fascinate and make afraid, as though it held something that he longed for and yet almost loathed. His breath quickened. A mad craving came over him. He lit a cigarette and then threw it away. His eyelids drooped till the long fringed lashes almost touched his cheek. But he still watched the cabinet. At last he got up from the sofa on which he had been lying, went over to it, and having unlocked it, touched some hidden spring. A triangular drawer passed slowly out. His fingers moved instinctively towards it, dipped in, and closed on something. It was a small Chinese box of black and gold-dust lacquer, elaborately wrought, the sides patterned with curved waves, and the silken cords hung with round crystals and tasselled in plaited metal threads. He opened it. Inside was a green paste, waxy in lustre, the odour curiously heavy and persistent.

He hesitated for some moments, with a strangely immobile smile upon his face. Then shivering, though the atmosphere of the room was terribly hot, he drew himself up and glanced at the clock. It was twenty minutes to twelve. He put the box back, shutting the cabinet doors as he did so, and went into his bedroom.

As midnight was striking bronze blows upon the dusky air, Dorian Gray, dressed commonly, and with a muffler wrapped round his throat, crept quietly out of his house. In Bond Street he found a hansom with a good horse. He hailed it and in a low voice gave the driver an address.

The man shook his head. “It is too far for me,” he muttered.

“Here is a sovereign for you,” said Dorian. “You shall have another if you drive fast.”

“All right, sir,” answered the man, “you will be there in an hour,” and after his fare had got in he turned his horse round and drove rapidly towards the river.$kitap$, 1254) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 15, $kitap$Chapter XVI$kitap$, $kitap$A cold rain began to fall, and the blurred street-lamps looked ghastly in the dripping mist. The public-houses were just closing, and dim men and women were clustering in broken groups round their doors. From some of the bars came the sound of horrible laughter. In others, drunkards brawled and screamed.

Lying back in the hansom, with his hat pulled over his forehead, Dorian Gray watched with listless eyes the sordid shame of the great city, and now and then he repeated to himself the words that Lord Henry had said to him on the first day they had met, “To cure the soul by means of the senses, and the senses by means of the soul.” Yes, that was the secret. He had often tried it, and would try it again now. There were opium dens where one could buy oblivion, dens of horror where the memory of old sins could be destroyed by the madness of sins that were new.

The moon hung low in the sky like a yellow skull. From time to time a huge misshapen cloud stretched a long arm across and hid it. The gas-lamps grew fewer, and the streets more narrow and gloomy. Once the man lost his way and had to drive back half a mile. A steam rose from the horse as it splashed up the puddles. The sidewindows of the hansom were clogged with a grey-flannel mist.

“To cure the soul by means of the senses, and the senses by means of the soul!” How the words rang in his ears! His soul, certainly, was sick to death. Was it true that the senses could cure it? Innocent blood had been spilled. What could atone for that? Ah! for that there was no atonement; but though forgiveness was impossible, forgetfulness was possible still, and he was determined to forget, to stamp the thing out, to crush it as one would crush the adder that had stung one. Indeed, what right had Basil to have spoken to him as he had done? Who had made him a judge over others? He had said things that were dreadful, horrible, not to be endured.

On and on plodded the hansom, going slower, it seemed to him, at each step. He thrust up the trap and called to the man to drive faster. The hideous hunger for opium began to gnaw at him. His throat burned and his delicate hands twitched nervously together. He struck at the horse madly with his stick. The driver laughed and whipped up. He laughed in answer, and the man was silent.

The way seemed interminable, and the streets like the black web of some sprawling spider. The monotony became unbearable, and as the mist thickened, he felt afraid.

Then they passed by lonely brickfields. The fog was lighter here, and he could see the strange, bottle-shaped kilns with their orange, fanlike tongues of fire. A dog barked as they went by, and far away in the darkness some wandering sea-gull screamed. The horse stumbled in a rut, then swerved aside and broke into a gallop.

After some time they left the clay road and rattled again over rough-paven streets. Most of the windows were dark, but now and then fantastic shadows were silhouetted against some lamplit blind. He watched them curiously. They moved like monstrous marionettes and made gestures like live things. He hated them. A dull rage was in his heart. As they turned a corner, a woman yelled something at them from an open door, and two men ran after the hansom for about a hundred yards. The driver beat at them with his whip.

It is said that passion makes one think in a circle. Certainly with hideous iteration the bitten lips of Dorian Gray shaped and reshaped those subtle words that dealt with soul and sense, till he had found in them the full expression, as it were, of his mood, and justified, by intellectual approval, passions that without such justification would still have dominated his temper. From cell to cell of his brain crept the one thought; and the wild desire to live, most terrible of all man’s appetites, quickened into force each trembling nerve and fibre. Ugliness that had once been hateful to him because it made things real, became dear to him now for that very reason. Ugliness was the one reality. The coarse brawl, the loathsome den, the crude violence of disordered life, the very vileness of thief and outcast, were more vivid, in their intense actuality of impression, than all the gracious shapes of art, the dreamy shadows of song. They were what he needed for forgetfulness. In three days he would be free.

Suddenly the man drew up with a jerk at the top of a dark lane. Over the low roofs and jagged chimney-stacks of the houses rose the black masts of ships. Wreaths of white mist clung like ghostly sails to the yards.

“Somewhere about here, sir, ain’t it?” he asked huskily through the trap.

Dorian started and peered round. “This will do,” he answered, and having got out hastily and given the driver the extra fare he had promised him, he walked quickly in the direction of the quay. Here and there a lantern gleamed at the stern of some huge merchantman. The light shook and splintered in the puddles. A red glare came from an outward-bound steamer that was coaling. The slimy pavement looked like a wet mackintosh.

He hurried on towards the left, glancing back now and then to see if he was being followed. In about seven or eight minutes he reached a small shabby house that was wedged in between two gaunt factories. In one of the top-windows stood a lamp. He stopped and gave a peculiar knock.

After a little time he heard steps in the passage and the chain being unhooked. The door opened quietly, and he went in without saying a word to the squat misshapen figure that flattened itself into the shadow as he passed. At the end of the hall hung a tattered green curtain that swayed and shook in the gusty wind which had followed him in from the street. He dragged it aside and entered a long low room which looked as if it had once been a third-rate dancing-saloon. Shrill flaring gas-jets, dulled and distorted in the fly-blown mirrors that faced them, were ranged round the walls. Greasy reflectors of ribbed tin backed them, making quivering disks of light. The floor was covered with ochre-coloured sawdust, trampled here and there into mud, and stained with dark rings of spilled liquor. Some Malays were crouching by a little charcoal stove, playing with bone counters and showing their white teeth as they chattered. In one corner, with his head buried in his arms, a sailor sprawled over a table, and by the tawdrily painted bar that ran across one complete side stood two haggard women, mocking an old man who was brushing the sleeves of his coat with an expression of disgust. “He thinks he’s got red ants on him,” laughed one of them, as Dorian passed by. The man looked at her in terror and began to whimper.

At the end of the room there was a little staircase, leading to a darkened chamber. As Dorian hurried up its three rickety steps, the heavy odour of opium met him. He heaved a deep breath, and his nostrils quivered with pleasure. When he entered, a young man with smooth yellow hair, who was bending over a lamp lighting a long thin pipe, looked up at him and nodded in a hesitating manner.

“You here, Adrian?” muttered Dorian.

“Where else should I be?” he answered, listlessly. “None of the chaps will speak to me now.”

“I thought you had left England.”

“Darlington is not going to do anything. My brother paid the bill at last. George doesn’t speak to me either.... I don’t care,” he added with a sigh. “As long as one has this stuff, one doesn’t want friends. I think I have had too many friends.”

Dorian winced and looked round at the grotesque things that lay in such fantastic postures on the ragged mattresses. The twisted limbs, the gaping mouths, the staring lustreless eyes, fascinated him. He knew in what strange heavens they were suffering, and what dull hells were teaching them the secret of some new joy. They were better off than he was. He was prisoned in thought. Memory, like a horrible malady, was eating his soul away. From time to time he seemed to see the eyes of Basil Hallward looking at him. Yet he felt he could not stay. The presence of Adrian Singleton troubled him. He wanted to be where no one would know who he was. He wanted to escape from himself.

“I am going on to the other place,” he said after a pause.

“On the wharf?”

“Yes.”

“That mad-cat is sure to be there. They won’t have her in this place now.”

Dorian shrugged his shoulders. “I am sick of women who love one. Women who hate one are much more interesting. Besides, the stuff is better.”

“Much the same.”

“I like it better. Come and have something to drink. I must have something.”

“I don’t want anything,” murmured the young man.

“Never mind.”

Adrian Singleton rose up wearily and followed Dorian to the bar. A half-caste, in a ragged turban and a shabby ulster, grinned a hideous greeting as he thrust a bottle of brandy and two tumblers in front of them. The women sidled up and began to chatter. Dorian turned his back on them and said something in a low voice to Adrian Singleton.

A crooked smile, like a Malay crease, writhed across the face of one of the women. “We are very proud to-night,” she sneered.

“For God’s sake don’t talk to me,” cried Dorian, stamping his foot on the ground. “What do you want? Money? Here it is. Don’t ever talk to me again.”

Two red sparks flashed for a moment in the woman’s sodden eyes, then flickered out and left them dull and glazed. She tossed her head and raked the coins off the counter with greedy fingers. Her companion watched her enviously.

“It’s no use,” sighed Adrian Singleton. “I don’t care to go back. What does it matter? I am quite happy here.”

“You will write to me if you want anything, won’t you?” said Dorian, after a pause.

“Perhaps.”

“Good night, then.”

“Good night,” answered the young man, passing up the steps and wiping his parched mouth with a handkerchief.

Dorian walked to the door with a look of pain in his face. As he drew the curtain aside, a hideous laugh broke from the painted lips of the woman who had taken his money. “There goes the devil’s bargain!” she hiccoughed, in a hoarse voice.

“Curse you!” he answered, “don’t call me that.”

She snapped her fingers. “Prince Charming is what you like to be called, ain’t it?” she yelled after him.

The drowsy sailor leaped to his feet as she spoke, and looked wildly round. The sound of the shutting of the hall door fell on his ear. He rushed out as if in pursuit.

Dorian Gray hurried along the quay through the drizzling rain. His meeting with Adrian Singleton had strangely moved him, and he wondered if the ruin of that young life was really to be laid at his door, as Basil Hallward had said to him with such infamy of insult. He bit his lip, and for a few seconds his eyes grew sad. Yet, after all, what did it matter to him? One’s days were too brief to take the burden of another’s errors on one’s shoulders. Each man lived his own life and paid his own price for living it. The only pity was one had to pay so often for a single fault. One had to pay over and over again, indeed. In her dealings with man, destiny never closed her accounts.

There are moments, psychologists tell us, when the passion for sin, or for what the world calls sin, so dominates a nature that every fibre of the body, as every cell of the brain, seems to be instinct with fearful impulses. Men and women at such moments lose the freedom of their will. They move to their terrible end as automatons move. Choice is taken from them, and conscience is either killed, or, if it lives at all, lives but to give rebellion its fascination and disobedience its charm. For all sins, as theologians weary not of reminding us, are sins of disobedience. When that high spirit, that morning star of evil, fell from heaven, it was as a rebel that he fell.

Callous, concentrated on evil, with stained mind, and soul hungry for rebellion, Dorian Gray hastened on, quickening his step as he went, but as he darted aside into a dim archway, that had served him often as a short cut to the ill-famed place where he was going, he felt himself suddenly seized from behind, and before he had time to defend himself, he was thrust back against the wall, with a brutal hand round his throat.

He struggled madly for life, and by a terrible effort wrenched the tightening fingers away. In a second he heard the click of a revolver, and saw the gleam of a polished barrel, pointing straight at his head, and the dusky form of a short, thick-set man facing him.

“What do you want?” he gasped.

“Keep quiet,” said the man. “If you stir, I shoot you.”

“You are mad. What have I done to you?”

“You wrecked the life of Sibyl Vane,” was the answer, “and Sibyl Vane was my sister. She killed herself. I know it. Her death is at your door. I swore I would kill you in return. For years I have sought you. I had no clue, no trace. The two people who could have described you were dead. I knew nothing of you but the pet name she used to call you. I heard it to-night by chance. Make your peace with God, for to-night you are going to die.”

Dorian Gray grew sick with fear. “I never knew her,” he stammered. “I never heard of her. You are mad.”

“You had better confess your sin, for as sure as I am James Vane, you are going to die.” There was a horrible moment. Dorian did not know what to say or do. “Down on your knees!” growled the man. “I give you one minute to make your peace—no more. I go on board to-night for India, and I must do my job first. One minute. That’s all.”

Dorian’s arms fell to his side. Paralysed with terror, he did not know what to do. Suddenly a wild hope flashed across his brain. “Stop,” he cried. “How long ago is it since your sister died? Quick, tell me!”

“Eighteen years,” said the man. “Why do you ask me? What do years matter?”

“Eighteen years,” laughed Dorian Gray, with a touch of triumph in his voice. “Eighteen years! Set me under the lamp and look at my face!”

James Vane hesitated for a moment, not understanding what was meant. Then he seized Dorian Gray and dragged him from the archway.

Dim and wavering as was the wind-blown light, yet it served to show him the hideous error, as it seemed, into which he had fallen, for the face of the man he had sought to kill had all the bloom of boyhood, all the unstained purity of youth. He seemed little more than a lad of twenty summers, hardly older, if older indeed at all, than his sister had been when they had parted so many years ago. It was obvious that this was not the man who had destroyed her life.

He loosened his hold and reeled back. “My God! my God!” he cried, “and I would have murdered you!”

Dorian Gray drew a long breath. “You have been on the brink of committing a terrible crime, my man,” he said, looking at him sternly. “Let this be a warning to you not to take vengeance into your own hands.”

“Forgive me, sir,” muttered James Vane. “I was deceived. A chance word I heard in that damned den set me on the wrong track.”

“You had better go home and put that pistol away, or you may get into trouble,” said Dorian, turning on his heel and going slowly down the street.

James Vane stood on the pavement in horror. He was trembling from head to foot. After a little while, a black shadow that had been creeping along the dripping wall moved out into the light and came close to him with stealthy footsteps. He felt a hand laid on his arm and looked round with a start. It was one of the women who had been drinking at the bar.

“Why didn’t you kill him?” she hissed out, putting haggard face quite close to his. “I knew you were following him when you rushed out from Daly’s. You fool! You should have killed him. He has lots of money, and he’s as bad as bad.”

“He is not the man I am looking for,” he answered, “and I want no man’s money. I want a man’s life. The man whose life I want must be nearly forty now. This one is little more than a boy. Thank God, I have not got his blood upon my hands.”

The woman gave a bitter laugh. “Little more than a boy!” she sneered. “Why, man, it’s nigh on eighteen years since Prince Charming made me what I am.”

“You lie!” cried James Vane.

She raised her hand up to heaven. “Before God I am telling the truth,” she cried.

“Before God?”

“Strike me dumb if it ain’t so. He is the worst one that comes here. They say he has sold himself to the devil for a pretty face. It’s nigh on eighteen years since I met him. He hasn’t changed much since then. I have, though,” she added, with a sickly leer.

“You swear this?”

“I swear it,” came in hoarse echo from her flat mouth. “But don’t give me away to him,” she whined; “I am afraid of him. Let me have some money for my night’s lodging.”

He broke from her with an oath and rushed to the corner of the street, but Dorian Gray had disappeared. When he looked back, the woman had vanished also.$kitap$, 1242) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 16, $kitap$Chapter XVII$kitap$, $kitap$A week later Dorian Gray was sitting in the conservatory at Selby Royal, talking to the pretty Duchess of Monmouth, who with her husband, a jaded-looking man of sixty, was amongst his guests. It was tea-time, and the mellow light of the huge, lace-covered lamp that stood on the table lit up the delicate china and hammered silver of the service at which the duchess was presiding. Her white hands were moving daintily among the cups, and her full red lips were smiling at something that Dorian had whispered to her. Lord Henry was lying back in a silk-draped wicker chair, looking at them. On a peach-coloured divan sat Lady Narborough, pretending to listen to the duke’s description of the last Brazilian beetle that he had added to his collection. Three young men in elaborate smoking-suits were handing tea-cakes to some of the women. The house-party consisted of twelve people, and there were more expected to arrive on the next day.

“What are you two talking about?” said Lord Henry, strolling over to the table and putting his cup down. “I hope Dorian has told you about my plan for rechristening everything, Gladys. It is a delightful idea.”

“But I don’t want to be rechristened, Harry,” rejoined the duchess, looking up at him with her wonderful eyes. “I am quite satisfied with my own name, and I am sure Mr. Gray should be satisfied with his.”

“My dear Gladys, I would not alter either name for the world. They are both perfect. I was thinking chiefly of flowers. Yesterday I cut an orchid, for my button-hole. It was a marvellous spotted thing, as effective as the seven deadly sins. In a thoughtless moment I asked one of the gardeners what it was called. He told me it was a fine specimen of Robinsoniana, or something dreadful of that kind. It is a sad truth, but we have lost the faculty of giving lovely names to things. Names are everything. I never quarrel with actions. My one quarrel is with words. That is the reason I hate vulgar realism in literature. The man who could call a spade a spade should be compelled to use one. It is the only thing he is fit for.”

“Then what should we call you, Harry?” she asked.

“His name is Prince Paradox,” said Dorian.

“I recognize him in a flash,” exclaimed the duchess.

“I won’t hear of it,” laughed Lord Henry, sinking into a chair. “From a label there is no escape! I refuse the title.”

“Royalties may not abdicate,” fell as a warning from pretty lips.

“You wish me to defend my throne, then?”

“Yes.”

“I give the truths of to-morrow.”

“I prefer the mistakes of to-day,” she answered.

“You disarm me, Gladys,” he cried, catching the wilfulness of her mood.

“Of your shield, Harry, not of your spear.”

“I never tilt against beauty,” he said, with a wave of his hand.

“That is your error, Harry, believe me. You value beauty far too much.”

“How can you say that? I admit that I think that it is better to be beautiful than to be good. But on the other hand, no one is more ready than I am to acknowledge that it is better to be good than to be ugly.”

“Ugliness is one of the seven deadly sins, then?” cried the duchess. “What becomes of your simile about the orchid?”

“Ugliness is one of the seven deadly virtues, Gladys. You, as a good Tory, must not underrate them. Beer, the Bible, and the seven deadly virtues have made our England what she is.”

“You don’t like your country, then?” she asked.

“I live in it.”

“That you may censure it the better.”

“Would you have me take the verdict of Europe on it?” he inquired.

“What do they say of us?”

“That Tartuffe has emigrated to England and opened a shop.”

“Is that yours, Harry?”

“I give it to you.”

“I could not use it. It is too true.”

“You need not be afraid. Our countrymen never recognize a description.”

“They are practical.”

“They are more cunning than practical. When they make up their ledger, they balance stupidity by wealth, and vice by hypocrisy.”

“Still, we have done great things.”

“Great things have been thrust on us, Gladys.”

“We have carried their burden.”

“Only as far as the Stock Exchange.”

She shook her head. “I believe in the race,” she cried.

“It represents the survival of the pushing.”

“It has development.”

“Decay fascinates me more.”

“What of art?” she asked.

“It is a malady.”

“Love?”

“An illusion.”

“Religion?”

“The fashionable substitute for belief.”

“You are a sceptic.”

“Never! Scepticism is the beginning of faith.”

“What are you?”

“To define is to limit.”

“Give me a clue.”

“Threads snap. You would lose your way in the labyrinth.”

“You bewilder me. Let us talk of some one else.”

“Our host is a delightful topic. Years ago he was christened Prince Charming.”

“Ah! don’t remind me of that,” cried Dorian Gray.

“Our host is rather horrid this evening,” answered the duchess, colouring. “I believe he thinks that Monmouth married me on purely scientific principles as the best specimen he could find of a modern butterfly.”

“Well, I hope he won’t stick pins into you, Duchess,” laughed Dorian.

“Oh! my maid does that already, Mr. Gray, when she is annoyed with me.”

“And what does she get annoyed with you about, Duchess?”

“For the most trivial things, Mr. Gray, I assure you. Usually because I come in at ten minutes to nine and tell her that I must be dressed by half-past eight.”

“How unreasonable of her! You should give her warning.”

“I daren’t, Mr. Gray. Why, she invents hats for me. You remember the one I wore at Lady Hilstone’s garden-party? You don’t, but it is nice of you to pretend that you do. Well, she made it out of nothing. All good hats are made out of nothing.”

“Like all good reputations, Gladys,” interrupted Lord Henry. “Every effect that one produces gives one an enemy. To be popular one must be a mediocrity.”

“Not with women,” said the duchess, shaking her head; “and women rule the world. I assure you we can’t bear mediocrities. We women, as some one says, love with our ears, just as you men love with your eyes, if you ever love at all.”

“It seems to me that we never do anything else,” murmured Dorian.

“Ah! then, you never really love, Mr. Gray,” answered the duchess with mock sadness.

“My dear Gladys!” cried Lord Henry. “How can you say that? Romance lives by repetition, and repetition converts an appetite into an art. Besides, each time that one loves is the only time one has ever loved. Difference of object does not alter singleness of passion. It merely intensifies it. We can have in life but one great experience at best, and the secret of life is to reproduce that experience as often as possible.”

“Even when one has been wounded by it, Harry?” asked the duchess after a pause.

“Especially when one has been wounded by it,” answered Lord Henry.

The duchess turned and looked at Dorian Gray with a curious expression in her eyes. “What do you say to that, Mr. Gray?” she inquired.

Dorian hesitated for a moment. Then he threw his head back and laughed. “I always agree with Harry, Duchess.”

“Even when he is wrong?”

“Harry is never wrong, Duchess.”

“And does his philosophy make you happy?”

“I have never searched for happiness. Who wants happiness? I have searched for pleasure.”

“And found it, Mr. Gray?”

“Often. Too often.”

The duchess sighed. “I am searching for peace,” she said, “and if I don’t go and dress, I shall have none this evening.”

“Let me get you some orchids, Duchess,” cried Dorian, starting to his feet and walking down the conservatory.

“You are flirting disgracefully with him,” said Lord Henry to his cousin. “You had better take care. He is very fascinating.”

“If he were not, there would be no battle.”

“Greek meets Greek, then?”

“I am on the side of the Trojans. They fought for a woman.”

“They were defeated.”

“There are worse things than capture,” she answered.

“You gallop with a loose rein.”

“Pace gives life,” was the riposte.

“I shall write it in my diary to-night.”

“What?”

“That a burnt child loves the fire.”

“I am not even singed. My wings are untouched.”

“You use them for everything, except flight.”

“Courage has passed from men to women. It is a new experience for us.”

“You have a rival.”

“Who?”

He laughed. “Lady Narborough,” he whispered. “She perfectly adores him.”

“You fill me with apprehension. The appeal to antiquity is fatal to us who are romanticists.”

“Romanticists! You have all the methods of science.”

“Men have educated us.”

“But not explained you.”

“Describe us as a sex,” was her challenge.

“Sphinxes without secrets.”

She looked at him, smiling. “How long Mr. Gray is!” she said. “Let us go and help him. I have not yet told him the colour of my frock.”

“Ah! you must suit your frock to his flowers, Gladys.”

“That would be a premature surrender.”

“Romantic art begins with its climax.”

“I must keep an opportunity for retreat.”

“In the Parthian manner?”

“They found safety in the desert. I could not do that.”

“Women are not always allowed a choice,” he answered, but hardly had he finished the sentence before from the far end of the conservatory came a stifled groan, followed by the dull sound of a heavy fall. Everybody started up. The duchess stood motionless in horror. And with fear in his eyes, Lord Henry rushed through the flapping palms to find Dorian Gray lying face downwards on the tiled floor in a deathlike swoon.

He was carried at once into the blue drawing-room and laid upon one of the sofas. After a short time, he came to himself and looked round with a dazed expression.

“What has happened?” he asked. “Oh! I remember. Am I safe here, Harry?” He began to tremble.

“My dear Dorian,” answered Lord Henry, “you merely fainted. That was all. You must have overtired yourself. You had better not come down to dinner. I will take your place.”

“No, I will come down,” he said, struggling to his feet. “I would rather come down. I must not be alone.”

He went to his room and dressed. There was a wild recklessness of gaiety in his manner as he sat at table, but now and then a thrill of terror ran through him when he remembered that, pressed against the window of the conservatory, like a white handkerchief, he had seen the face of James Vane watching him.$kitap$, 718) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 17, $kitap$Chapter XVIII$kitap$, $kitap$The next day he did not leave the house, and, indeed, spent most of the time in his own room, sick with a wild terror of dying, and yet indifferent to life itself. The consciousness of being hunted, snared, tracked down, had begun to dominate him. If the tapestry did but tremble in the wind, he shook. The dead leaves that were blown against the leaded panes seemed to him like his own wasted resolutions and wild regrets. When he closed his eyes, he saw again the sailor’s face peering through the mist-stained glass, and horror seemed once more to lay its hand upon his heart.

But perhaps it had been only his fancy that had called vengeance out of the night and set the hideous shapes of punishment before him. Actual life was chaos, but there was something terribly logical in the imagination. It was the imagination that set remorse to dog the feet of sin. It was the imagination that made each crime bear its misshapen brood. In the common world of fact the wicked were not punished, nor the good rewarded. Success was given to the strong, failure thrust upon the weak. That was all. Besides, had any stranger been prowling round the house, he would have been seen by the servants or the keepers. Had any foot-marks been found on the flower-beds, the gardeners would have reported it. Yes, it had been merely fancy. Sibyl Vane’s brother had not come back to kill him. He had sailed away in his ship to founder in some winter sea. From him, at any rate, he was safe. Why, the man did not know who he was, could not know who he was. The mask of youth had saved him.

And yet if it had been merely an illusion, how terrible it was to think that conscience could raise such fearful phantoms, and give them visible form, and make them move before one! What sort of life would his be if, day and night, shadows of his crime were to peer at him from silent corners, to mock him from secret places, to whisper in his ear as he sat at the feast, to wake him with icy fingers as he lay asleep! As the thought crept through his brain, he grew pale with terror, and the air seemed to him to have become suddenly colder. Oh! in what a wild hour of madness he had killed his friend! How ghastly the mere memory of the scene! He saw it all again. Each hideous detail came back to him with added horror. Out of the black cave of time, terrible and swathed in scarlet, rose the image of his sin. When Lord Henry came in at six o’clock, he found him crying as one whose heart will break.

It was not till the third day that he ventured to go out. There was something in the clear, pine-scented air of that winter morning that seemed to bring him back his joyousness and his ardour for life. But it was not merely the physical conditions of environment that had caused the change. His own nature had revolted against the excess of anguish that had sought to maim and mar the perfection of its calm. With subtle and finely wrought temperaments it is always so. Their strong passions must either bruise or bend. They either slay the man, or themselves die. Shallow sorrows and shallow loves live on. The loves and sorrows that are great are destroyed by their own plenitude. Besides, he had convinced himself that he had been the victim of a terror-stricken imagination, and looked back now on his fears with something of pity and not a little of contempt.

After breakfast, he walked with the duchess for an hour in the garden and then drove across the park to join the shooting-party. The crisp frost lay like salt upon the grass. The sky was an inverted cup of blue metal. A thin film of ice bordered the flat, reed-grown lake.

At the corner of the pine-wood he caught sight of Sir Geoffrey Clouston, the duchess’s brother, jerking two spent cartridges out of his gun. He jumped from the cart, and having told the groom to take the mare home, made his way towards his guest through the withered bracken and rough undergrowth.

“Have you had good sport, Geoffrey?” he asked.

“Not very good, Dorian. I think most of the birds have gone to the open. I dare say it will be better after lunch, when we get to new ground.”

Dorian strolled along by his side. The keen aromatic air, the brown and red lights that glimmered in the wood, the hoarse cries of the beaters ringing out from time to time, and the sharp snaps of the guns that followed, fascinated him and filled him with a sense of delightful freedom. He was dominated by the carelessness of happiness, by the high indifference of joy.

Suddenly from a lumpy tussock of old grass some twenty yards in front of them, with black-tipped ears erect and long hinder limbs throwing it forward, started a hare. It bolted for a thicket of alders. Sir Geoffrey put his gun to his shoulder, but there was something in the animal’s grace of movement that strangely charmed Dorian Gray, and he cried out at once, “Don’t shoot it, Geoffrey. Let it live.”

“What nonsense, Dorian!” laughed his companion, and as the hare bounded into the thicket, he fired. There were two cries heard, the cry of a hare in pain, which is dreadful, the cry of a man in agony, which is worse.

“Good heavens! I have hit a beater!” exclaimed Sir Geoffrey. “What an ass the man was to get in front of the guns! Stop shooting there!” he called out at the top of his voice. “A man is hurt.”

The head-keeper came running up with a stick in his hand.

“Where, sir? Where is he?” he shouted. At the same time, the firing ceased along the line.

“Here,” answered Sir Geoffrey angrily, hurrying towards the thicket. “Why on earth don’t you keep your men back? Spoiled my shooting for the day.”

Dorian watched them as they plunged into the alder-clump, brushing the lithe swinging branches aside. In a few moments they emerged, dragging a body after them into the sunlight. He turned away in horror. It seemed to him that misfortune followed wherever he went. He heard Sir Geoffrey ask if the man was really dead, and the affirmative answer of the keeper. The wood seemed to him to have become suddenly alive with faces. There was the trampling of myriad feet and the low buzz of voices. A great copper-breasted pheasant came beating through the boughs overhead.

After a few moments—that were to him, in his perturbed state, like endless hours of pain—he felt a hand laid on his shoulder. He started and looked round.

“Dorian,” said Lord Henry, “I had better tell them that the shooting is stopped for to-day. It would not look well to go on.”

“I wish it were stopped for ever, Harry,” he answered bitterly. “The whole thing is hideous and cruel. Is the man ...?”

He could not finish the sentence.

“I am afraid so,” rejoined Lord Henry. “He got the whole charge of shot in his chest. He must have died almost instantaneously. Come; let us go home.”

They walked side by side in the direction of the avenue for nearly fifty yards without speaking. Then Dorian looked at Lord Henry and said, with a heavy sigh, “It is a bad omen, Harry, a very bad omen.”

“What is?” asked Lord Henry. “Oh! this accident, I suppose. My dear fellow, it can’t be helped. It was the man’s own fault. Why did he get in front of the guns? Besides, it is nothing to us. It is rather awkward for Geoffrey, of course. It does not do to pepper beaters. It makes people think that one is a wild shot. And Geoffrey is not; he shoots very straight. But there is no use talking about the matter.”

Dorian shook his head. “It is a bad omen, Harry. I feel as if something horrible were going to happen to some of us. To myself, perhaps,” he added, passing his hand over his eyes, with a gesture of pain.

The elder man laughed. “The only horrible thing in the world is ennui, Dorian. That is the one sin for which there is no forgiveness. But we are not likely to suffer from it unless these fellows keep chattering about this thing at dinner. I must tell them that the subject is to be tabooed. As for omens, there is no such thing as an omen. Destiny does not send us heralds. She is too wise or too cruel for that. Besides, what on earth could happen to you, Dorian? You have everything in the world that a man can want. There is no one who would not be delighted to change places with you.”

“There is no one with whom I would not change places, Harry. Don’t laugh like that. I am telling you the truth. The wretched peasant who has just died is better off than I am. I have no terror of death. It is the coming of death that terrifies me. Its monstrous wings seem to wheel in the leaden air around me. Good heavens! don’t you see a man moving behind the trees there, watching me, waiting for me?”

Lord Henry looked in the direction in which the trembling gloved hand was pointing. “Yes,” he said, smiling, “I see the gardener waiting for you. I suppose he wants to ask you what flowers you wish to have on the table to-night. How absurdly nervous you are, my dear fellow! You must come and see my doctor, when we get back to town.”

Dorian heaved a sigh of relief as he saw the gardener approaching. The man touched his hat, glanced for a moment at Lord Henry in a hesitating manner, and then produced a letter, which he handed to his master. “Her Grace told me to wait for an answer,” he murmured.

Dorian put the letter into his pocket. “Tell her Grace that I am coming in,” he said, coldly. The man turned round and went rapidly in the direction of the house.

“How fond women are of doing dangerous things!” laughed Lord Henry. “It is one of the qualities in them that I admire most. A woman will flirt with anybody in the world as long as other people are looking on.”

“How fond you are of saying dangerous things, Harry! In the present instance, you are quite astray. I like the duchess very much, but I don’t love her.”

“And the duchess loves you very much, but she likes you less, so you are excellently matched.”

“You are talking scandal, Harry, and there is never any basis for scandal.”

“The basis of every scandal is an immoral certainty,” said Lord Henry, lighting a cigarette.

“You would sacrifice anybody, Harry, for the sake of an epigram.”

“The world goes to the altar of its own accord,” was the answer.

“I wish I could love,” cried Dorian Gray with a deep note of pathos in his voice. “But I seem to have lost the passion and forgotten the desire. I am too much concentrated on myself. My own personality has become a burden to me. I want to escape, to go away, to forget. It was silly of me to come down here at all. I think I shall send a wire to Harvey to have the yacht got ready. On a yacht one is safe.”

“Safe from what, Dorian? You are in some trouble. Why not tell me what it is? You know I would help you.”

“I can’t tell you, Harry,” he answered sadly. “And I dare say it is only a fancy of mine. This unfortunate accident has upset me. I have a horrible presentiment that something of the kind may happen to me.”

“What nonsense!”

“I hope it is, but I can’t help feeling it. Ah! here is the duchess, looking like Artemis in a tailor-made gown. You see we have come back, Duchess.”

“I have heard all about it, Mr. Gray,” she answered. “Poor Geoffrey is terribly upset. And it seems that you asked him not to shoot the hare. How curious!”

“Yes, it was very curious. I don’t know what made me say it. Some whim, I suppose. It looked the loveliest of little live things. But I am sorry they told you about the man. It is a hideous subject.”

“It is an annoying subject,” broke in Lord Henry. “It has no psychological value at all. Now if Geoffrey had done the thing on purpose, how interesting he would be! I should like to know some one who had committed a real murder.”

“How horrid of you, Harry!” cried the duchess. “Isn’t it, Mr. Gray? Harry, Mr. Gray is ill again. He is going to faint.”

Dorian drew himself up with an effort and smiled. “It is nothing, Duchess,” he murmured; “my nerves are dreadfully out of order. That is all. I am afraid I walked too far this morning. I didn’t hear what Harry said. Was it very bad? You must tell me some other time. I think I must go and lie down. You will excuse me, won’t you?”

They had reached the great flight of steps that led from the conservatory on to the terrace. As the glass door closed behind Dorian, Lord Henry turned and looked at the duchess with his slumberous eyes. “Are you very much in love with him?” he asked.

She did not answer for some time, but stood gazing at the landscape. “I wish I knew,” she said at last.

He shook his head. “Knowledge would be fatal. It is the uncertainty that charms one. A mist makes things wonderful.”

“One may lose one’s way.”

“All ways end at the same point, my dear Gladys.”

“What is that?”

“Disillusion.”

“It was my début in life,” she sighed.

“It came to you crowned.”

“I am tired of strawberry leaves.”

“They become you.”

“Only in public.”

“You would miss them,” said Lord Henry.

“I will not part with a petal.”

“Monmouth has ears.”

“Old age is dull of hearing.”

“Has he never been jealous?”

“I wish he had been.”

He glanced about as if in search of something. “What are you looking for?” she inquired.

“The button from your foil,” he answered. “You have dropped it.”

She laughed. “I have still the mask.”

“It makes your eyes lovelier,” was his reply.

She laughed again. Her teeth showed like white seeds in a scarlet fruit.

Upstairs, in his own room, Dorian Gray was lying on a sofa, with terror in every tingling fibre of his body. Life had suddenly become too hideous a burden for him to bear. The dreadful death of the unlucky beater, shot in the thicket like a wild animal, had seemed to him to pre-figure death for himself also. He had nearly swooned at what Lord Henry had said in a chance mood of cynical jesting.

At five o’clock he rang his bell for his servant and gave him orders to pack his things for the night-express to town, and to have the brougham at the door by eight-thirty. He was determined not to sleep another night at Selby Royal. It was an ill-omened place. Death walked there in the sunlight. The grass of the forest had been spotted with blood.

Then he wrote a note to Lord Henry, telling him that he was going up to town to consult his doctor and asking him to entertain his guests in his absence. As he was putting it into the envelope, a knock came to the door, and his valet informed him that the head-keeper wished to see him. He frowned and bit his lip. “Send him in,” he muttered, after some moments’ hesitation.

As soon as the man entered, Dorian pulled his chequebook out of a drawer and spread it out before him.

“I suppose you have come about the unfortunate accident of this morning, Thornton?” he said, taking up a pen.

“Yes, sir,” answered the gamekeeper.

“Was the poor fellow married? Had he any people dependent on him?” asked Dorian, looking bored. “If so, I should not like them to be left in want, and will send them any sum of money you may think necessary.”

“We don’t know who he is, sir. That is what I took the liberty of coming to you about.”

“Don’t know who he is?” said Dorian, listlessly. “What do you mean? Wasn’t he one of your men?”

“No, sir. Never saw him before. Seems like a sailor, sir.”

The pen dropped from Dorian Gray’s hand, and he felt as if his heart had suddenly stopped beating. “A sailor?” he cried out. “Did you say a sailor?”

“Yes, sir. He looks as if he had been a sort of sailor; tattooed on both arms, and that kind of thing.”

“Was there anything found on him?” said Dorian, leaning forward and looking at the man with startled eyes. “Anything that would tell his name?”

“Some money, sir—not much, and a six-shooter. There was no name of any kind. A decent-looking man, sir, but rough-like. A sort of sailor we think.”

Dorian started to his feet. A terrible hope fluttered past him. He clutched at it madly. “Where is the body?” he exclaimed. “Quick! I must see it at once.”

“It is in an empty stable in the Home Farm, sir. The folk don’t like to have that sort of thing in their houses. They say a corpse brings bad luck.”

“The Home Farm! Go there at once and meet me. Tell one of the grooms to bring my horse round. No. Never mind. I’ll go to the stables myself. It will save time.”

In less than a quarter of an hour, Dorian Gray was galloping down the long avenue as hard as he could go. The trees seemed to sweep past him in spectral procession, and wild shadows to fling themselves across his path. Once the mare swerved at a white gate-post and nearly threw him. He lashed her across the neck with his crop. She cleft the dusky air like an arrow. The stones flew from her hoofs.

At last he reached the Home Farm. Two men were loitering in the yard. He leaped from the saddle and threw the reins to one of them. In the farthest stable a light was glimmering. Something seemed to tell him that the body was there, and he hurried to the door and put his hand upon the latch.

There he paused for a moment, feeling that he was on the brink of a discovery that would either make or mar his life. Then he thrust the door open and entered.

On a heap of sacking in the far corner was lying the dead body of a man dressed in a coarse shirt and a pair of blue trousers. A spotted handkerchief had been placed over the face. A coarse candle, stuck in a bottle, sputtered beside it.

Dorian Gray shuddered. He felt that his could not be the hand to take the handkerchief away, and called out to one of the farm-servants to come to him.

“Take that thing off the face. I wish to see it,” he said, clutching at the door-post for support.

When the farm-servant had done so, he stepped forward. A cry of joy broke from his lips. The man who had been shot in the thicket was James Vane.

He stood there for some minutes looking at the dead body. As he rode home, his eyes were full of tears, for he knew he was safe.$kitap$, 1329) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 18, $kitap$Chapter XIX$kitap$, $kitap$“There is no use your telling me that you are going to be good,” cried Lord Henry, dipping his white fingers into a red copper bowl filled with rose-water. “You are quite perfect. Pray, don’t change.”

Dorian Gray shook his head. “No, Harry, I have done too many dreadful things in my life. I am not going to do any more. I began my good actions yesterday.”

“Where were you yesterday?”

“In the country, Harry. I was staying at a little inn by myself.”

“My dear boy,” said Lord Henry, smiling, “anybody can be good in the country. There are no temptations there. That is the reason why people who live out of town are so absolutely uncivilized. Civilization is not by any means an easy thing to attain to. There are only two ways by which man can reach it. One is by being cultured, the other by being corrupt. Country people have no opportunity of being either, so they stagnate.”

“Culture and corruption,” echoed Dorian. “I have known something of both. It seems terrible to me now that they should ever be found together. For I have a new ideal, Harry. I am going to alter. I think I have altered.”

“You have not yet told me what your good action was. Or did you say you had done more than one?” asked his companion as he spilled into his plate a little crimson pyramid of seeded strawberries and, through a perforated, shell-shaped spoon, snowed white sugar upon them.

“I can tell you, Harry. It is not a story I could tell to any one else. I spared somebody. It sounds vain, but you understand what I mean. She was quite beautiful and wonderfully like Sibyl Vane. I think it was that which first attracted me to her. You remember Sibyl, don’t you? How long ago that seems! Well, Hetty was not one of our own class, of course. She was simply a girl in a village. But I really loved her. I am quite sure that I loved her. All during this wonderful May that we have been having, I used to run down and see her two or three times a week. Yesterday she met me in a little orchard. The apple-blossoms kept tumbling down on her hair, and she was laughing. We were to have gone away together this morning at dawn. Suddenly I determined to leave her as flowerlike as I had found her.”

“I should think the novelty of the emotion must have given you a thrill of real pleasure, Dorian,” interrupted Lord Henry. “But I can finish your idyll for you. You gave her good advice and broke her heart. That was the beginning of your reformation.”

“Harry, you are horrible! You mustn’t say these dreadful things. Hetty’s heart is not broken. Of course, she cried and all that. But there is no disgrace upon her. She can live, like Perdita, in her garden of mint and marigold.”

“And weep over a faithless Florizel,” said Lord Henry, laughing, as he leaned back in his chair. “My dear Dorian, you have the most curiously boyish moods. Do you think this girl will ever be really content now with any one of her own rank? I suppose she will be married some day to a rough carter or a grinning ploughman. Well, the fact of having met you, and loved you, will teach her to despise her husband, and she will be wretched. From a moral point of view, I cannot say that I think much of your great renunciation. Even as a beginning, it is poor. Besides, how do you know that Hetty isn’t floating at the present moment in some starlit mill-pond, with lovely water-lilies round her, like Ophelia?”

“I can’t bear this, Harry! You mock at everything, and then suggest the most serious tragedies. I am sorry I told you now. I don’t care what you say to me. I know I was right in acting as I did. Poor Hetty! As I rode past the farm this morning, I saw her white face at the window, like a spray of jasmine. Don’t let us talk about it any more, and don’t try to persuade me that the first good action I have done for years, the first little bit of self-sacrifice I have ever known, is really a sort of sin. I want to be better. I am going to be better. Tell me something about yourself. What is going on in town? I have not been to the club for days.”

“The people are still discussing poor Basil’s disappearance.”

“I should have thought they had got tired of that by this time,” said Dorian, pouring himself out some wine and frowning slightly.

“My dear boy, they have only been talking about it for six weeks, and the British public are really not equal to the mental strain of having more than one topic every three months. They have been very fortunate lately, however. They have had my own divorce-case and Alan Campbell’s suicide. Now they have got the mysterious disappearance of an artist. Scotland Yard still insists that the man in the grey ulster who left for Paris by the midnight train on the ninth of November was poor Basil, and the French police declare that Basil never arrived in Paris at all. I suppose in about a fortnight we shall be told that he has been seen in San Francisco. It is an odd thing, but every one who disappears is said to be seen at San Francisco. It must be a delightful city, and possess all the attractions of the next world.”

“What do you think has happened to Basil?” asked Dorian, holding up his Burgundy against the light and wondering how it was that he could discuss the matter so calmly.

“I have not the slightest idea. If Basil chooses to hide himself, it is no business of mine. If he is dead, I don’t want to think about him. Death is the only thing that ever terrifies me. I hate it.”

“Why?” said the younger man wearily.

“Because,” said Lord Henry, passing beneath his nostrils the gilt trellis of an open vinaigrette box, “one can survive everything nowadays except that. Death and vulgarity are the only two facts in the nineteenth century that one cannot explain away. Let us have our coffee in the music-room, Dorian. You must play Chopin to me. The man with whom my wife ran away played Chopin exquisitely. Poor Victoria! I was very fond of her. The house is rather lonely without her. Of course, married life is merely a habit, a bad habit. But then one regrets the loss even of one’s worst habits. Perhaps one regrets them the most. They are such an essential part of one’s personality.”

Dorian said nothing, but rose from the table, and passing into the next room, sat down to the piano and let his fingers stray across the white and black ivory of the keys. After the coffee had been brought in, he stopped, and looking over at Lord Henry, said, “Harry, did it ever occur to you that Basil was murdered?”

Lord Henry yawned. “Basil was very popular, and always wore a Waterbury watch. Why should he have been murdered? He was not clever enough to have enemies. Of course, he had a wonderful genius for painting. But a man can paint like Velasquez and yet be as dull as possible. Basil was really rather dull. He only interested me once, and that was when he told me, years ago, that he had a wild adoration for you and that you were the dominant motive of his art.”

“I was very fond of Basil,” said Dorian with a note of sadness in his voice. “But don’t people say that he was murdered?”

“Oh, some of the papers do. It does not seem to me to be at all probable. I know there are dreadful places in Paris, but Basil was not the sort of man to have gone to them. He had no curiosity. It was his chief defect.”

“What would you say, Harry, if I told you that I had murdered Basil?” said the younger man. He watched him intently after he had spoken.

“I would say, my dear fellow, that you were posing for a character that doesn’t suit you. All crime is vulgar, just as all vulgarity is crime. It is not in you, Dorian, to commit a murder. I am sorry if I hurt your vanity by saying so, but I assure you it is true. Crime belongs exclusively to the lower orders. I don’t blame them in the smallest degree. I should fancy that crime was to them what art is to us, simply a method of procuring extraordinary sensations.”

“A method of procuring sensations? Do you think, then, that a man who has once committed a murder could possibly do the same crime again? Don’t tell me that.”

“Oh! anything becomes a pleasure if one does it too often,” cried Lord Henry, laughing. “That is one of the most important secrets of life. I should fancy, however, that murder is always a mistake. One should never do anything that one cannot talk about after dinner. But let us pass from poor Basil. I wish I could believe that he had come to such a really romantic end as you suggest, but I can’t. I dare say he fell into the Seine off an omnibus and that the conductor hushed up the scandal. Yes: I should fancy that was his end. I see him lying now on his back under those dull-green waters, with the heavy barges floating over him and long weeds catching in his hair. Do you know, I don’t think he would have done much more good work. During the last ten years his painting had gone off very much.”

Dorian heaved a sigh, and Lord Henry strolled across the room and began to stroke the head of a curious Java parrot, a large, grey-plumaged bird with pink crest and tail, that was balancing itself upon a bamboo perch. As his pointed fingers touched it, it dropped the white scurf of crinkled lids over black, glasslike eyes and began to sway backwards and forwards.

“Yes,” he continued, turning round and taking his handkerchief out of his pocket; “his painting had quite gone off. It seemed to me to have lost something. It had lost an ideal. When you and he ceased to be great friends, he ceased to be a great artist. What was it separated you? I suppose he bored you. If so, he never forgave you. It’s a habit bores have. By the way, what has become of that wonderful portrait he did of you? I don’t think I have ever seen it since he finished it. Oh! I remember your telling me years ago that you had sent it down to Selby, and that it had got mislaid or stolen on the way. You never got it back? What a pity! it was really a masterpiece. I remember I wanted to buy it. I wish I had now. It belonged to Basil’s best period. Since then, his work was that curious mixture of bad painting and good intentions that always entitles a man to be called a representative British artist. Did you advertise for it? You should.”

“I forget,” said Dorian. “I suppose I did. But I never really liked it. I am sorry I sat for it. The memory of the thing is hateful to me. Why do you talk of it? It used to remind me of those curious lines in some play—Hamlet, I think—how do they run?—

“Like the painting of a sorrow, A face without a heart.”

Yes: that is what it was like.”

Lord Henry laughed. “If a man treats life artistically, his brain is his heart,” he answered, sinking into an arm-chair.

Dorian Gray shook his head and struck some soft chords on the piano. “‘Like the painting of a sorrow,’” he repeated, “‘a face without a heart.’”

The elder man lay back and looked at him with half-closed eyes. “By the way, Dorian,” he said after a pause, “‘what does it profit a man if he gain the whole world and lose—how does the quotation run?—his own soul’?”

The music jarred, and Dorian Gray started and stared at his friend. “Why do you ask me that, Harry?”

“My dear fellow,” said Lord Henry, elevating his eyebrows in surprise, “I asked you because I thought you might be able to give me an answer. That is all. I was going through the park last Sunday, and close by the Marble Arch there stood a little crowd of shabby-looking people listening to some vulgar street-preacher. As I passed by, I heard the man yelling out that question to his audience. It struck me as being rather dramatic. London is very rich in curious effects of that kind. A wet Sunday, an uncouth Christian in a mackintosh, a ring of sickly white faces under a broken roof of dripping umbrellas, and a wonderful phrase flung into the air by shrill hysterical lips—it was really very good in its way, quite a suggestion. I thought of telling the prophet that art had a soul, but that man had not. I am afraid, however, he would not have understood me.”

“Don’t, Harry. The soul is a terrible reality. It can be bought, and sold, and bartered away. It can be poisoned, or made perfect. There is a soul in each one of us. I know it.”

“Do you feel quite sure of that, Dorian?”

“Quite sure.”

“Ah! then it must be an illusion. The things one feels absolutely certain about are never true. That is the fatality of faith, and the lesson of romance. How grave you are! Don’t be so serious. What have you or I to do with the superstitions of our age? No: we have given up our belief in the soul. Play me something. Play me a nocturne, Dorian, and, as you play, tell me, in a low voice, how you have kept your youth. You must have some secret. I am only ten years older than you are, and I am wrinkled, and worn, and yellow. You are really wonderful, Dorian. You have never looked more charming than you do to-night. You remind me of the day I saw you first. You were rather cheeky, very shy, and absolutely extraordinary. You have changed, of course, but not in appearance. I wish you would tell me your secret. To get back my youth I would do anything in the world, except take exercise, get up early, or be respectable. Youth! There is nothing like it. It’s absurd to talk of the ignorance of youth. The only people to whose opinions I listen now with any respect are people much younger than myself. They seem in front of me. Life has revealed to them her latest wonder. As for the aged, I always contradict the aged. I do it on principle. If you ask them their opinion on something that happened yesterday, they solemnly give you the opinions current in 1820, when people wore high stocks, believed in everything, and knew absolutely nothing. How lovely that thing you are playing is! I wonder, did Chopin write it at Majorca, with the sea weeping round the villa and the salt spray dashing against the panes? It is marvellously romantic. What a blessing it is that there is one art left to us that is not imitative! Don’t stop. I want music to-night. It seems to me that you are the young Apollo and that I am Marsyas listening to you. I have sorrows, Dorian, of my own, that even you know nothing of. The tragedy of old age is not that one is old, but that one is young. I am amazed sometimes at my own sincerity. Ah, Dorian, how happy you are! What an exquisite life you have had! You have drunk deeply of everything. You have crushed the grapes against your palate. Nothing has been hidden from you. And it has all been to you no more than the sound of music. It has not marred you. You are still the same.”

“I am not the same, Harry.”

“Yes, you are the same. I wonder what the rest of your life will be. Don’t spoil it by renunciations. At present you are a perfect type. Don’t make yourself incomplete. You are quite flawless now. You need not shake your head: you know you are. Besides, Dorian, don’t deceive yourself. Life is not governed by will or intention. Life is a question of nerves, and fibres, and slowly built-up cells in which thought hides itself and passion has its dreams. You may fancy yourself safe and think yourself strong. But a chance tone of colour in a room or a morning sky, a particular perfume that you had once loved and that brings subtle memories with it, a line from a forgotten poem that you had come across again, a cadence from a piece of music that you had ceased to play—I tell you, Dorian, that it is on things like these that our lives depend. Browning writes about that somewhere; but our own senses will imagine them for us. There are moments when the odour of lilas blanc passes suddenly across me, and I have to live the strangest month of my life over again. I wish I could change places with you, Dorian. The world has cried out against us both, but it has always worshipped you. It always will worship you. You are the type of what the age is searching for, and what it is afraid it has found. I am so glad that you have never done anything, never carved a statue, or painted a picture, or produced anything outside of yourself! Life has been your art. You have set yourself to music. Your days are your sonnets.”

Dorian rose up from the piano and passed his hand through his hair. “Yes, life has been exquisite,” he murmured, “but I am not going to have the same life, Harry. And you must not say these extravagant things to me. You don’t know everything about me. I think that if you did, even you would turn from me. You laugh. Don’t laugh.”

“Why have you stopped playing, Dorian? Go back and give me the nocturne over again. Look at that great, honey-coloured moon that hangs in the dusky air. She is waiting for you to charm her, and if you play she will come closer to the earth. You won’t? Let us go to the club, then. It has been a charming evening, and we must end it charmingly. There is some one at White’s who wants immensely to know you—young Lord Poole, Bournemouth’s eldest son. He has already copied your neckties, and has begged me to introduce him to you. He is quite delightful and rather reminds me of you.”

“I hope not,” said Dorian with a sad look in his eyes. “But I am tired to-night, Harry. I shan’t go to the club. It is nearly eleven, and I want to go to bed early.”

“Do stay. You have never played so well as to-night. There was something in your touch that was wonderful. It had more expression than I had ever heard from it before.”

“It is because I am going to be good,” he answered, smiling. “I am a little changed already.”

“You cannot change to me, Dorian,” said Lord Henry. “You and I will always be friends.”

“Yet you poisoned me with a book once. I should not forgive that. Harry, promise me that you will never lend that book to any one. It does harm.”

“My dear boy, you are really beginning to moralize. You will soon be going about like the converted, and the revivalist, warning people against all the sins of which you have grown tired. You are much too delightful to do that. Besides, it is no use. You and I are what we are, and will be what we will be. As for being poisoned by a book, there is no such thing as that. Art has no influence upon action. It annihilates the desire to act. It is superbly sterile. The books that the world calls immoral are books that show the world its own shame. That is all. But we won’t discuss literature. Come round to-morrow. I am going to ride at eleven. We might go together, and I will take you to lunch afterwards with Lady Branksome. She is a charming woman, and wants to consult you about some tapestries she is thinking of buying. Mind you come. Or shall we lunch with our little duchess? She says she never sees you now. Perhaps you are tired of Gladys? I thought you would be. Her clever tongue gets on one’s nerves. Well, in any case, be here at eleven.”

“Must I really come, Harry?”

“Certainly. The park is quite lovely now. I don’t think there have been such lilacs since the year I met you.”

“Very well. I shall be here at eleven,” said Dorian. “Good night, Harry.” As he reached the door, he hesitated for a moment, as if he had something more to say. Then he sighed and went out.$kitap$, 1434) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dorian-gray', 'en', 19, $kitap$Chapter XX$kitap$, $kitap$It was a lovely night, so warm that he threw his coat over his arm and did not even put his silk scarf round his throat. As he strolled home, smoking his cigarette, two young men in evening dress passed him. He heard one of them whisper to the other, “That is Dorian Gray.” He remembered how pleased he used to be when he was pointed out, or stared at, or talked about. He was tired of hearing his own name now. Half the charm of the little village where he had been so often lately was that no one knew who he was. He had often told the girl whom he had lured to love him that he was poor, and she had believed him. He had told her once that he was wicked, and she had laughed at him and answered that wicked people were always very old and very ugly. What a laugh she had!—just like a thrush singing. And how pretty she had been in her cotton dresses and her large hats! She knew nothing, but she had everything that he had lost.

When he reached home, he found his servant waiting up for him. He sent him to bed, and threw himself down on the sofa in the library, and began to think over some of the things that Lord Henry had said to him.

Was it really true that one could never change? He felt a wild longing for the unstained purity of his boyhood—his rose-white boyhood, as Lord Henry had once called it. He knew that he had tarnished himself, filled his mind with corruption and given horror to his fancy; that he had been an evil influence to others, and had experienced a terrible joy in being so; and that of the lives that had crossed his own, it had been the fairest and the most full of promise that he had brought to shame. But was it all irretrievable? Was there no hope for him?

Ah! in what a monstrous moment of pride and passion he had prayed that the portrait should bear the burden of his days, and he keep the unsullied splendour of eternal youth! All his failure had been due to that. Better for him that each sin of his life had brought its sure swift penalty along with it. There was purification in punishment. Not “Forgive us our sins” but “Smite us for our iniquities” should be the prayer of man to a most just God.

The curiously carved mirror that Lord Henry had given to him, so many years ago now, was standing on the table, and the white-limbed Cupids laughed round it as of old. He took it up, as he had done on that night of horror when he had first noted the change in the fatal picture, and with wild, tear-dimmed eyes looked into its polished shield. Once, some one who had terribly loved him had written to him a mad letter, ending with these idolatrous words: “The world is changed because you are made of ivory and gold. The curves of your lips rewrite history.” The phrases came back to his memory, and he repeated them over and over to himself. Then he loathed his own beauty, and flinging the mirror on the floor, crushed it into silver splinters beneath his heel. It was his beauty that had ruined him, his beauty and the youth that he had prayed for. But for those two things, his life might have been free from stain. His beauty had been to him but a mask, his youth but a mockery. What was youth at best? A green, an unripe time, a time of shallow moods, and sickly thoughts. Why had he worn its livery? Youth had spoiled him.

It was better not to think of the past. Nothing could alter that. It was of himself, and of his own future, that he had to think. James Vane was hidden in a nameless grave in Selby churchyard. Alan Campbell had shot himself one night in his laboratory, but had not revealed the secret that he had been forced to know. The excitement, such as it was, over Basil Hallward’s disappearance would soon pass away. It was already waning. He was perfectly safe there. Nor, indeed, was it the death of Basil Hallward that weighed most upon his mind. It was the living death of his own soul that troubled him. Basil had painted the portrait that had marred his life. He could not forgive him that. It was the portrait that had done everything. Basil had said things to him that were unbearable, and that he had yet borne with patience. The murder had been simply the madness of a moment. As for Alan Campbell, his suicide had been his own act. He had chosen to do it. It was nothing to him.

A new life! That was what he wanted. That was what he was waiting for. Surely he had begun it already. He had spared one innocent thing, at any rate. He would never again tempt innocence. He would be good.

As he thought of Hetty Merton, he began to wonder if the portrait in the locked room had changed. Surely it was not still so horrible as it had been? Perhaps if his life became pure, he would be able to expel every sign of evil passion from the face. Perhaps the signs of evil had already gone away. He would go and look.

He took the lamp from the table and crept upstairs. As he unbarred the door, a smile of joy flitted across his strangely young-looking face and lingered for a moment about his lips. Yes, he would be good, and the hideous thing that he had hidden away would no longer be a terror to him. He felt as if the load had been lifted from him already.

He went in quietly, locking the door behind him, as was his custom, and dragged the purple hanging from the portrait. A cry of pain and indignation broke from him. He could see no change, save that in the eyes there was a look of cunning and in the mouth the curved wrinkle of the hypocrite. The thing was still loathsome—more loathsome, if possible, than before—and the scarlet dew that spotted the hand seemed brighter, and more like blood newly spilled. Then he trembled. Had it been merely vanity that had made him do his one good deed? Or the desire for a new sensation, as Lord Henry had hinted, with his mocking laugh? Or that passion to act a part that sometimes makes us do things finer than we are ourselves? Or, perhaps, all these? And why was the red stain larger than it had been? It seemed to have crept like a horrible disease over the wrinkled fingers. There was blood on the painted feet, as though the thing had dripped—blood even on the hand that had not held the knife. Confess? Did it mean that he was to confess? To give himself up and be put to death? He laughed. He felt that the idea was monstrous. Besides, even if he did confess, who would believe him? There was no trace of the murdered man anywhere. Everything belonging to him had been destroyed. He himself had burned what had been below-stairs. The world would simply say that he was mad. They would shut him up if he persisted in his story.... Yet it was his duty to confess, to suffer public shame, and to make public atonement. There was a God who called upon men to tell their sins to earth as well as to heaven. Nothing that he could do would cleanse him till he had told his own sin. His sin? He shrugged his shoulders. The death of Basil Hallward seemed very little to him. He was thinking of Hetty Merton. For it was an unjust mirror, this mirror of his soul that he was looking at. Vanity? Curiosity? Hypocrisy? Had there been nothing more in his renunciation than that? There had been something more. At least he thought so. But who could tell? ... No. There had been nothing more. Through vanity he had spared her. In hypocrisy he had worn the mask of goodness. For curiosity’s sake he had tried the denial of self. He recognized that now.

But this murder—was it to dog him all his life? Was he always to be burdened by his past? Was he really to confess? Never. There was only one bit of evidence left against him. The picture itself—that was evidence. He would destroy it. Why had he kept it so long? Once it had given him pleasure to watch it changing and growing old. Of late he had felt no such pleasure. It had kept him awake at night. When he had been away, he had been filled with terror lest other eyes should look upon it. It had brought melancholy across his passions. Its mere memory had marred many moments of joy. It had been like conscience to him. Yes, it had been conscience. He would destroy it.

He looked round and saw the knife that had stabbed Basil Hallward. He had cleaned it many times, till there was no stain left upon it. It was bright, and glistened. As it had killed the painter, so it would kill the painter’s work, and all that that meant. It would kill the past, and when that was dead, he would be free. It would kill this monstrous soul-life, and without its hideous warnings, he would be at peace. He seized the thing, and stabbed the picture with it.

There was a cry heard, and a crash. The cry was so horrible in its agony that the frightened servants woke and crept out of their rooms. Two gentlemen, who were passing in the square below, stopped and looked up at the great house. They walked on till they met a policeman and brought him back. The man rang the bell several times, but there was no answer. Except for a light in one of the top windows, the house was all dark. After a time, he went away and stood in an adjoining portico and watched.

“Whose house is that, Constable?” asked the elder of the two gentlemen.

“Mr. Dorian Gray’s, sir,” answered the policeman.

They looked at each other, as they walked away, and sneered. One of them was Sir Henry Ashton’s uncle.

Inside, in the servants’ part of the house, the half-clad domestics were talking in low whispers to each other. Old Mrs. Leaf was crying and wringing her hands. Francis was as pale as death.

After about a quarter of an hour, he got the coachman and one of the footmen and crept upstairs. They knocked, but there was no reply. They called out. Everything was still. Finally, after vainly trying to force the door, they got on the roof and dropped down on to the balcony. The windows yielded easily—their bolts were old.

When they entered, they found hanging upon the wall a splendid portrait of their master as they had last seen him, in all the wonder of his exquisite youth and beauty. Lying on the floor was a dead man, in evening dress, with a knife in his heart. He was withered, wrinkled, and loathsome of visage. It was not till they had examined the rings that they recognized who it was.

THE END$kitap$, 769) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- dracula (27 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('dracula', $kitap$Bram Stoker$kitap$, array['fantastik', 'klasik']::text[], '#4A1418', '#F6E0DC', null, $kitap${"tr": "Transilvanya'daki şatosundan Londra'ya gelen Kont Drakula ve onu durdurmaya çalışanlar. Mektuplar ve günlüklerle anlatılan, korku edebiyatının en ünlü romanı.", "en": "Count Dracula travels from his Transylvanian castle to London, and a small band sets out to stop him. The most famous horror novel, told in letters and diaries.", "uz": "Transilvaniyadagi qasridan Londonga kelgan graf Drakula va uni to‘xtatishga uringanlar. Maktublar va kundaliklar orqali hikoya qilingan eng mashhur dahshat romani."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('dracula', 'en', $kitap$Dracula$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'dracula' and lang = 'en' and idx >= 27;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dracula', 'en', 0, $kitap$Chapter I$kitap$, $kitap$JONATHAN HARKER’S JOURNAL

(Kept in shorthand.)

3 May. Bistritz.—Left Munich at 8:35 P. M., on 1st May, arriving at Vienna early next morning; should have arrived at 6:46, but train was an hour late. Buda-Pesth seems a wonderful place, from the glimpse which I got of it from the train and the little I could walk through the streets. I feared to go very far from the station, as we had arrived late and would start as near the correct time as possible. The impression I had was that we were leaving the West and entering the East; the most western of splendid bridges over the Danube, which is here of noble width and depth, took us among the traditions of Turkish rule.

We left in pretty good time, and came after nightfall to Klausenburgh. Here I stopped for the night at the Hotel Royale. I had for dinner, or rather supper, a chicken done up some way with red pepper, which was very good but thirsty. (Mem., get recipe for Mina.) I asked the waiter, and he said it was called “paprika hendl,” and that, as it was a national dish, I should be able to get it anywhere along the Carpathians. I found my smattering of German very useful here; indeed, I don’t know how I should be able to get on without it.

Having had some time at my disposal when in London, I had visited the British Museum, and made search among the books and maps in the library regarding Transylvania; it had struck me that some foreknowledge of the country could hardly fail to have some importance in dealing with a nobleman of that country. I find that the district he named is in the extreme east of the country, just on the borders of three states, Transylvania, Moldavia and Bukovina, in the midst of the Carpathian mountains; one of the wildest and least known portions of Europe. I was not able to light on any map or work giving the exact locality of the Castle Dracula, as there are no maps of this country as yet to compare with our own Ordnance Survey maps; but I found that Bistritz, the post town named by Count Dracula, is a fairly well-known place. I shall enter here some of my notes, as they may refresh my memory when I talk over my travels with Mina.

In the population of Transylvania there are four distinct nationalities: Saxons in the South, and mixed with them the Wallachs, who are the descendants of the Dacians; Magyars in the West, and Szekelys in the East and North. I am going among the latter, who claim to be descended from Attila and the Huns. This may be so, for when the Magyars conquered the country in the eleventh century they found the Huns settled in it. I read that every known superstition in the world is gathered into the horseshoe of the Carpathians, as if it were the centre of some sort of imaginative whirlpool; if so my stay may be very interesting. (Mem., I must ask the Count all about them.)

I did not sleep well, though my bed was comfortable enough, for I had all sorts of queer dreams. There was a dog howling all night under my window, which may have had something to do with it; or it may have been the paprika, for I had to drink up all the water in my carafe, and was still thirsty. Towards morning I slept and was wakened by the continuous knocking at my door, so I guess I must have been sleeping soundly then. I had for breakfast more paprika, and a sort of porridge of maize flour which they said was “mamaliga,” and egg-plant stuffed with forcemeat, a very excellent dish, which they call “impletata.” (Mem., get recipe for this also.) I had to hurry breakfast, for the train started a little before eight, or rather it ought to have done so, for after rushing to the station at 7:30 I had to sit in the carriage for more than an hour before we began to move. It seems to me that the further east you go the more unpunctual are the trains. What ought they to be in China?

All day long we seemed to dawdle through a country which was full of beauty of every kind. Sometimes we saw little towns or castles on the top of steep hills such as we see in old missals; sometimes we ran by rivers and streams which seemed from the wide stony margin on each side of them to be subject to great floods. It takes a lot of water, and running strong, to sweep the outside edge of a river clear. At every station there were groups of people, sometimes crowds, and in all sorts of attire. Some of them were just like the peasants at home or those I saw coming through France and Germany, with short jackets and round hats and home-made trousers; but others were very picturesque. The women looked pretty, except when you got near them, but they were very clumsy about the waist. They had all full white sleeves of some kind or other, and most of them had big belts with a lot of strips of something fluttering from them like the dresses in a ballet, but of course there were petticoats under them. The strangest figures we saw were the Slovaks, who were more barbarian than the rest, with their big cow-boy hats, great baggy dirty-white trousers, white linen shirts, and enormous heavy leather belts, nearly a foot wide, all studded over with brass nails. They wore high boots, with their trousers tucked into them, and had long black hair and heavy black moustaches. They are very picturesque, but do not look prepossessing. On the stage they would be set down at once as some old Oriental band of brigands. They are, however, I am told, very harmless and rather wanting in natural self-assertion.

It was on the dark side of twilight when we got to Bistritz, which is a very interesting old place. Being practically on the frontier—for the Borgo Pass leads from it into Bukovina—it has had a very stormy existence, and it certainly shows marks of it. Fifty years ago a series of great fires took place, which made terrible havoc on five separate occasions. At the very beginning of the seventeenth century it underwent a siege of three weeks and lost 13,000 people, the casualties of war proper being assisted by famine and disease.

Count Dracula had directed me to go to the Golden Krone Hotel, which I found, to my great delight, to be thoroughly old-fashioned, for of course I wanted to see all I could of the ways of the country. I was evidently expected, for when I got near the door I faced a cheery-looking elderly woman in the usual peasant dress—white undergarment with long double apron, front, and back, of coloured stuff fitting almost too tight for modesty. When I came close she bowed and said, “The Herr Englishman?” “Yes,” I said, “Jonathan Harker.” She smiled, and gave some message to an elderly man in white shirt-sleeves, who had followed her to the door. He went, but immediately returned with a letter:—

“My Friend.—Welcome to the Carpathians. I am anxiously expecting
you. Sleep well to-night. At three to-morrow the diligence will
start for Bukovina; a place on it is kept for you. At the Borgo
Pass my carriage will await you and will bring you to me. I trust
that your journey from London has been a happy one, and that you
will enjoy your stay in my beautiful land.

“Your friend,

“DRACULA.”

4 May.—I found that my landlord had got a letter from the Count, directing him to secure the best place on the coach for me; but on making inquiries as to details he seemed somewhat reticent, and pretended that he could not understand my German. This could not be true, because up to then he had understood it perfectly; at least, he answered my questions exactly as if he did. He and his wife, the old lady who had received me, looked at each other in a frightened sort of way. He mumbled out that the money had been sent in a letter, and that was all he knew. When I asked him if he knew Count Dracula, and could tell me anything of his castle, both he and his wife crossed themselves, and, saying that they knew nothing at all, simply refused to speak further. It was so near the time of starting that I had no time to ask any one else, for it was all very mysterious and not by any means comforting.

Just before I was leaving, the old lady came up to my room and said in a very hysterical way:

“Must you go? Oh! young Herr, must you go?” She was in such an excited state that she seemed to have lost her grip of what German she knew, and mixed it all up with some other language which I did not know at all. I was just able to follow her by asking many questions. When I told her that I must go at once, and that I was engaged on important business, she asked again:

“Do you know what day it is?” I answered that it was the fourth of May. She shook her head as she said again:

“Oh, yes! I know that! I know that, but do you know what day it is?” On my saying that I did not understand, she went on:

“It is the eve of St. George’s Day. Do you not know that to-night, when the clock strikes midnight, all the evil things in the world will have full sway? Do you know where you are going, and what you are going to?” She was in such evident distress that I tried to comfort her, but without effect. Finally she went down on her knees and implored me not to go; at least to wait a day or two before starting. It was all very ridiculous but I did not feel comfortable. However, there was business to be done, and I could allow nothing to interfere with it. I therefore tried to raise her up, and said, as gravely as I could, that I thanked her, but my duty was imperative, and that I must go. She then rose and dried her eyes, and taking a crucifix from her neck offered it to me. I did not know what to do, for, as an English Churchman, I have been taught to regard such things as in some measure idolatrous, and yet it seemed so ungracious to refuse an old lady meaning so well and in such a state of mind. She saw, I suppose, the doubt in my face, for she put the rosary round my neck, and said, “For your mother’s sake,” and went out of the room. I am writing up this part of the diary whilst I am waiting for the coach, which is, of course, late; and the crucifix is still round my neck. Whether it is the old lady’s fear, or the many ghostly traditions of this place, or the crucifix itself, I do not know, but I am not feeling nearly as easy in my mind as usual. If this book should ever reach Mina before I do, let it bring my good-bye. Here comes the coach!

* * * * *

5 May. The Castle.—The grey of the morning has passed, and the sun is high over the distant horizon, which seems jagged, whether with trees or hills I know not, for it is so far off that big things and little are mixed. I am not sleepy, and, as I am not to be called till I awake, naturally I write till sleep comes. There are many odd things to put down, and, lest who reads them may fancy that I dined too well before I left Bistritz, let me put down my dinner exactly. I dined on what they called “robber steak”—bits of bacon, onion, and beef, seasoned with red pepper, and strung on sticks and roasted over the fire, in the simple style of the London cat’s meat! The wine was Golden Mediasch, which produces a queer sting on the tongue, which is, however, not disagreeable. I had only a couple of glasses of this, and nothing else.

When I got on the coach the driver had not taken his seat, and I saw him talking with the landlady. They were evidently talking of me, for every now and then they looked at me, and some of the people who were sitting on the bench outside the door—which they call by a name meaning “word-bearer”—came and listened, and then looked at me, most of them pityingly. I could hear a lot of words often repeated, queer words, for there were many nationalities in the crowd; so I quietly got my polyglot dictionary from my bag and looked them out. I must say they were not cheering to me, for amongst them were “Ordog”—Satan, “pokol”—hell, “stregoica”—witch, “vrolok” and “vlkoslak”—both of which mean the same thing, one being Slovak and the other Servian for something that is either were-wolf or vampire. (Mem., I must ask the Count about these superstitions)

When we started, the crowd round the inn door, which had by this time swelled to a considerable size, all made the sign of the cross and pointed two fingers towards me. With some difficulty I got a fellow-passenger to tell me what they meant; he would not answer at first, but on learning that I was English, he explained that it was a charm or guard against the evil eye. This was not very pleasant for me, just starting for an unknown place to meet an unknown man; but every one seemed so kind-hearted, and so sorrowful, and so sympathetic that I could not but be touched. I shall never forget the last glimpse which I had of the inn-yard and its crowd of picturesque figures, all crossing themselves, as they stood round the wide archway, with its background of rich foliage of oleander and orange trees in green tubs clustered in the centre of the yard. Then our driver, whose wide linen drawers covered the whole front of the box-seat—“gotza” they call them—cracked his big whip over his four small horses, which ran abreast, and we set off on our journey.

I soon lost sight and recollection of ghostly fears in the beauty of the scene as we drove along, although had I known the language, or rather languages, which my fellow-passengers were speaking, I might not have been able to throw them off so easily. Before us lay a green sloping land full of forests and woods, with here and there steep hills, crowned with clumps of trees or with farmhouses, the blank gable end to the road. There was everywhere a bewildering mass of fruit blossom—apple, plum, pear, cherry; and as we drove by I could see the green grass under the trees spangled with the fallen petals. In and out amongst these green hills of what they call here the “Mittel Land” ran the road, losing itself as it swept round the grassy curve, or was shut out by the straggling ends of pine woods, which here and there ran down the hillsides like tongues of flame. The road was rugged, but still we seemed to fly over it with a feverish haste. I could not understand then what the haste meant, but the driver was evidently bent on losing no time in reaching Borgo Prund. I was told that this road is in summertime excellent, but that it had not yet been put in order after the winter snows. In this respect it is different from the general run of roads in the Carpathians, for it is an old tradition that they are not to be kept in too good order. Of old the Hospadars would not repair them, lest the Turk should think that they were preparing to bring in foreign troops, and so hasten the war which was always really at loading point.

Beyond the green swelling hills of the Mittel Land rose mighty slopes of forest up to the lofty steeps of the Carpathians themselves. Right and left of us they towered, with the afternoon sun falling full upon them and bringing out all the glorious colours of this beautiful range, deep blue and purple in the shadows of the peaks, green and brown where grass and rock mingled, and an endless perspective of jagged rock and pointed crags, till these were themselves lost in the distance, where the snowy peaks rose grandly. Here and there seemed mighty rifts in the mountains, through which, as the sun began to sink, we saw now and again the white gleam of falling water. One of my companions touched my arm as we swept round the base of a hill and opened up the lofty, snow-covered peak of a mountain, which seemed, as we wound on our serpentine way, to be right before us:—

“Look! Isten szek!”—“God’s seat!”—and he crossed himself reverently.

As we wound on our endless way, and the sun sank lower and lower behind us, the shadows of the evening began to creep round us. This was emphasised by the fact that the snowy mountain-top still held the sunset, and seemed to glow out with a delicate cool pink. Here and there we passed Cszeks and Slovaks, all in picturesque attire, but I noticed that goitre was painfully prevalent. By the roadside were many crosses, and as we swept by, my companions all crossed themselves. Here and there was a peasant man or woman kneeling before a shrine, who did not even turn round as we approached, but seemed in the self-surrender of devotion to have neither eyes nor ears for the outer world. There were many things new to me: for instance, hay-ricks in the trees, and here and there very beautiful masses of weeping birch, their white stems shining like silver through the delicate green of the leaves. Now and again we passed a leiter-wagon—the ordinary peasant’s cart—with its long, snake-like vertebra, calculated to suit the inequalities of the road. On this were sure to be seated quite a group of home-coming peasants, the Cszeks with their white, and the Slovaks with their coloured, sheepskins, the latter carrying lance-fashion their long staves, with axe at end. As the evening fell it began to get very cold, and the growing twilight seemed to merge into one dark mistiness the gloom of the trees, oak, beech, and pine, though in the valleys which ran deep between the spurs of the hills, as we ascended through the Pass, the dark firs stood out here and there against the background of late-lying snow. Sometimes, as the road was cut through the pine woods that seemed in the darkness to be closing down upon us, great masses of greyness, which here and there bestrewed the trees, produced a peculiarly weird and solemn effect, which carried on the thoughts and grim fancies engendered earlier in the evening, when the falling sunset threw into strange relief the ghost-like clouds which amongst the Carpathians seem to wind ceaselessly through the valleys. Sometimes the hills were so steep that, despite our driver’s haste, the horses could only go slowly. I wished to get down and walk up them, as we do at home, but the driver would not hear of it. “No, no,” he said; “you must not walk here; the dogs are too fierce”; and then he added, with what he evidently meant for grim pleasantry—for he looked round to catch the approving smile of the rest—“and you may have enough of such matters before you go to sleep.” The only stop he would make was a moment’s pause to light his lamps.

When it grew dark there seemed to be some excitement amongst the passengers, and they kept speaking to him, one after the other, as though urging him to further speed. He lashed the horses unmercifully with his long whip, and with wild cries of encouragement urged them on to further exertions. Then through the darkness I could see a sort of patch of grey light ahead of us, as though there were a cleft in the hills. The excitement of the passengers grew greater; the crazy coach rocked on its great leather springs, and swayed like a boat tossed on a stormy sea. I had to hold on. The road grew more level, and we appeared to fly along. Then the mountains seemed to come nearer to us on each side and to frown down upon us; we were entering on the Borgo Pass. One by one several of the passengers offered me gifts, which they pressed upon me with an earnestness which would take no denial; these were certainly of an odd and varied kind, but each was given in simple good faith, with a kindly word, and a blessing, and that strange mixture of fear-meaning movements which I had seen outside the hotel at Bistritz—the sign of the cross and the guard against the evil eye. Then, as we flew along, the driver leaned forward, and on each side the passengers, craning over the edge of the coach, peered eagerly into the darkness. It was evident that something very exciting was either happening or expected, but though I asked each passenger, no one would give me the slightest explanation. This state of excitement kept on for some little time; and at last we saw before us the Pass opening out on the eastern side. There were dark, rolling clouds overhead, and in the air the heavy, oppressive sense of thunder. It seemed as though the mountain range had separated two atmospheres, and that now we had got into the thunderous one. I was now myself looking out for the conveyance which was to take me to the Count. Each moment I expected to see the glare of lamps through the blackness; but all was dark. The only light was the flickering rays of our own lamps, in which the steam from our hard-driven horses rose in a white cloud. We could see now the sandy road lying white before us, but there was on it no sign of a vehicle. The passengers drew back with a sigh of gladness, which seemed to mock my own disappointment. I was already thinking what I had best do, when the driver, looking at his watch, said to the others something which I could hardly hear, it was spoken so quietly and in so low a tone; I thought it was “An hour less than the time.” Then turning to me, he said in German worse than my own:—

“There is no carriage here. The Herr is not expected after all. He will now come on to Bukovina, and return to-morrow or the next day; better the next day.” Whilst he was speaking the horses began to neigh and snort and plunge wildly, so that the driver had to hold them up. Then, amongst a chorus of screams from the peasants and a universal crossing of themselves, a calèche, with four horses, drove up behind us, overtook us, and drew up beside the coach. I could see from the flash of our lamps, as the rays fell on them, that the horses were coal-black and splendid animals. They were driven by a tall man, with a long brown beard and a great black hat, which seemed to hide his face from us. I could only see the gleam of a pair of very bright eyes, which seemed red in the lamplight, as he turned to us. He said to the driver:—

“You are early to-night, my friend.” The man stammered in reply:—

“The English Herr was in a hurry,” to which the stranger replied:—

“That is why, I suppose, you wished him to go on to Bukovina. You cannot deceive me, my friend; I know too much, and my horses are swift.” As he spoke he smiled, and the lamplight fell on a hard-looking mouth, with very red lips and sharp-looking teeth, as white as ivory. One of my companions whispered to another the line from Burger’s “Lenore”:—

“Denn die Todten reiten schnell”—
(“For the dead travel fast.”)

The strange driver evidently heard the words, for he looked up with a gleaming smile. The passenger turned his face away, at the same time putting out his two fingers and crossing himself. “Give me the Herr’s luggage,” said the driver; and with exceeding alacrity my bags were handed out and put in the calèche. Then I descended from the side of the coach, as the calèche was close alongside, the driver helping me with a hand which caught my arm in a grip of steel; his strength must have been prodigious. Without a word he shook his reins, the horses turned, and we swept into the darkness of the Pass. As I looked back I saw the steam from the horses of the coach by the light of the lamps, and projected against it the figures of my late companions crossing themselves. Then the driver cracked his whip and called to his horses, and off they swept on their way to Bukovina. As they sank into the darkness I felt a strange chill, and a lonely feeling came over me; but a cloak was thrown over my shoulders, and a rug across my knees, and the driver said in excellent German:—

“The night is chill, mein Herr, and my master the Count bade me take all care of you. There is a flask of slivovitz (the plum brandy of the country) underneath the seat, if you should require it.” I did not take any, but it was a comfort to know it was there all the same. I felt a little strangely, and not a little frightened. I think had there been any alternative I should have taken it, instead of prosecuting that unknown night journey. The carriage went at a hard pace straight along, then we made a complete turn and went along another straight road. It seemed to me that we were simply going over and over the same ground again; and so I took note of some salient point, and found that this was so. I would have liked to have asked the driver what this all meant, but I really feared to do so, for I thought that, placed as I was, any protest would have had no effect in case there had been an intention to delay. By-and-by, however, as I was curious to know how time was passing, I struck a match, and by its flame looked at my watch; it was within a few minutes of midnight. This gave me a sort of shock, for I suppose the general superstition about midnight was increased by my recent experiences. I waited with a sick feeling of suspense.

Then a dog began to howl somewhere in a farmhouse far down the road—a long, agonised wailing, as if from fear. The sound was taken up by another dog, and then another and another, till, borne on the wind which now sighed softly through the Pass, a wild howling began, which seemed to come from all over the country, as far as the imagination could grasp it through the gloom of the night. At the first howl the horses began to strain and rear, but the driver spoke to them soothingly, and they quieted down, but shivered and sweated as though after a runaway from sudden fright. Then, far off in the distance, from the mountains on each side of us began a louder and a sharper howling—that of wolves—which affected both the horses and myself in the same way—for I was minded to jump from the calèche and run, whilst they reared again and plunged madly, so that the driver had to use all his great strength to keep them from bolting. In a few minutes, however, my own ears got accustomed to the sound, and the horses so far became quiet that the driver was able to descend and to stand before them. He petted and soothed them, and whispered something in their ears, as I have heard of horse-tamers doing, and with extraordinary effect, for under his caresses they became quite manageable again, though they still trembled. The driver again took his seat, and shaking his reins, started off at a great pace. This time, after going to the far side of the Pass, he suddenly turned down a narrow roadway which ran sharply to the right.

Soon we were hemmed in with trees, which in places arched right over the roadway till we passed as through a tunnel; and again great frowning rocks guarded us boldly on either side. Though we were in shelter, we could hear the rising wind, for it moaned and whistled through the rocks, and the branches of the trees crashed together as we swept along. It grew colder and colder still, and fine, powdery snow began to fall, so that soon we and all around us were covered with a white blanket. The keen wind still carried the howling of the dogs, though this grew fainter as we went on our way. The baying of the wolves sounded nearer and nearer, as though they were closing round on us from every side. I grew dreadfully afraid, and the horses shared my fear. The driver, however, was not in the least disturbed; he kept turning his head to left and right, but I could not see anything through the darkness.

Suddenly, away on our left, I saw a faint flickering blue flame. The driver saw it at the same moment; he at once checked the horses, and, jumping to the ground, disappeared into the darkness. I did not know what to do, the less as the howling of the wolves grew closer; but while I wondered the driver suddenly appeared again, and without a word took his seat, and we resumed our journey. I think I must have fallen asleep and kept dreaming of the incident, for it seemed to be repeated endlessly, and now looking back, it is like a sort of awful nightmare. Once the flame appeared so near the road, that even in the darkness around us I could watch the driver’s motions. He went rapidly to where the blue flame arose—it must have been very faint, for it did not seem to illumine the place around it at all—and gathering a few stones, formed them into some device. Once there appeared a strange optical effect: when he stood between me and the flame he did not obstruct it, for I could see its ghostly flicker all the same. This startled me, but as the effect was only momentary, I took it that my eyes deceived me straining through the darkness. Then for a time there were no blue flames, and we sped onwards through the gloom, with the howling of the wolves around us, as though they were following in a moving circle.

At last there came a time when the driver went further afield than he had yet gone, and during his absence, the horses began to tremble worse than ever and to snort and scream with fright. I could not see any cause for it, for the howling of the wolves had ceased altogether; but just then the moon, sailing through the black clouds, appeared behind the jagged crest of a beetling, pine-clad rock, and by its light I saw around us a ring of wolves, with white teeth and lolling red tongues, with long, sinewy limbs and shaggy hair. They were a hundred times more terrible in the grim silence which held them than even when they howled. For myself, I felt a sort of paralysis of fear. It is only when a man feels himself face to face with such horrors that he can understand their true import.

All at once the wolves began to howl as though the moonlight had had some peculiar effect on them. The horses jumped about and reared, and looked helplessly round with eyes that rolled in a way painful to see; but the living ring of terror encompassed them on every side; and they had perforce to remain within it. I called to the coachman to come, for it seemed to me that our only chance was to try to break out through the ring and to aid his approach. I shouted and beat the side of the calèche, hoping by the noise to scare the wolves from that side, so as to give him a chance of reaching the trap. How he came there, I know not, but I heard his voice raised in a tone of imperious command, and looking towards the sound, saw him stand in the roadway. As he swept his long arms, as though brushing aside some impalpable obstacle, the wolves fell back and back further still. Just then a heavy cloud passed across the face of the moon, so that we were again in darkness.

When I could see again the driver was climbing into the calèche, and the wolves had disappeared. This was all so strange and uncanny that a dreadful fear came upon me, and I was afraid to speak or move. The time seemed interminable as we swept on our way, now in almost complete darkness, for the rolling clouds obscured the moon. We kept on ascending, with occasional periods of quick descent, but in the main always ascending. Suddenly, I became conscious of the fact that the driver was in the act of pulling up the horses in the courtyard of a vast ruined castle, from whose tall black windows came no ray of light, and whose broken battlements showed a jagged line against the moonlit sky.$kitap$, 2279) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dracula', 'en', 1, $kitap$Chapter II$kitap$, $kitap$JONATHAN HARKER’S JOURNAL—continued

5 May.—I must have been asleep, for certainly if I had been fully awake I must have noticed the approach of such a remarkable place. In the gloom the courtyard looked of considerable size, and as several dark ways led from it under great round arches, it perhaps seemed bigger than it really is. I have not yet been able to see it by daylight.

When the calèche stopped, the driver jumped down and held out his hand to assist me to alight. Again I could not but notice his prodigious strength. His hand actually seemed like a steel vice that could have crushed mine if he had chosen. Then he took out my traps, and placed them on the ground beside me as I stood close to a great door, old and studded with large iron nails, and set in a projecting doorway of massive stone. I could see even in the dim light that the stone was massively carved, but that the carving had been much worn by time and weather. As I stood, the driver jumped again into his seat and shook the reins; the horses started forward, and trap and all disappeared down one of the dark openings.

I stood in silence where I was, for I did not know what to do. Of bell or knocker there was no sign; through these frowning walls and dark window openings it was not likely that my voice could penetrate. The time I waited seemed endless, and I felt doubts and fears crowding upon me. What sort of place had I come to, and among what kind of people? What sort of grim adventure was it on which I had embarked? Was this a customary incident in the life of a solicitor’s clerk sent out to explain the purchase of a London estate to a foreigner? Solicitor’s clerk! Mina would not like that. Solicitor—for just before leaving London I got word that my examination was successful; and I am now a full-blown solicitor! I began to rub my eyes and pinch myself to see if I were awake. It all seemed like a horrible nightmare to me, and I expected that I should suddenly awake, and find myself at home, with the dawn struggling in through the windows, as I had now and again felt in the morning after a day of overwork. But my flesh answered the pinching test, and my eyes were not to be deceived. I was indeed awake and among the Carpathians. All I could do now was to be patient, and to wait the coming of the morning.

Just as I had come to this conclusion I heard a heavy step approaching behind the great door, and saw through the chinks the gleam of a coming light. Then there was the sound of rattling chains and the clanking of massive bolts drawn back. A key was turned with the loud grating noise of long disuse, and the great door swung back.

Within, stood a tall old man, clean shaven save for a long white moustache, and clad in black from head to foot, without a single speck of colour about him anywhere. He held in his hand an antique silver lamp, in which the flame burned without chimney or globe of any kind, throwing long quivering shadows as it flickered in the draught of the open door. The old man motioned me in with his right hand with a courtly gesture, saying in excellent English, but with a strange intonation:—

“Welcome to my house! Enter freely and of your own will!” He made no motion of stepping to meet me, but stood like a statue, as though his gesture of welcome had fixed him into stone. The instant, however, that I had stepped over the threshold, he moved impulsively forward, and holding out his hand grasped mine with a strength which made me wince, an effect which was not lessened by the fact that it seemed as cold as ice—more like the hand of a dead than a living man. Again he said:—

“Welcome to my house. Come freely. Go safely; and leave something of the happiness you bring!” The strength of the handshake was so much akin to that which I had noticed in the driver, whose face I had not seen, that for a moment I doubted if it were not the same person to whom I was speaking; so to make sure, I said interrogatively:—

“Count Dracula?” He bowed in a courtly way as he replied:—

“I am Dracula; and I bid you welcome, Mr. Harker, to my house. Come in; the night air is chill, and you must need to eat and rest.” As he was speaking, he put the lamp on a bracket on the wall, and stepping out, took my luggage; he had carried it in before I could forestall him. I protested but he insisted:—

“Nay, sir, you are my guest. It is late, and my people are not available. Let me see to your comfort myself.” He insisted on carrying my traps along the passage, and then up a great winding stair, and along another great passage, on whose stone floor our steps rang heavily. At the end of this he threw open a heavy door, and I rejoiced to see within a well-lit room in which a table was spread for supper, and on whose mighty hearth a great fire of logs, freshly replenished, flamed and flared.

The Count halted, putting down my bags, closed the door, and crossing the room, opened another door, which led into a small octagonal room lit by a single lamp, and seemingly without a window of any sort. Passing through this, he opened another door, and motioned me to enter. It was a welcome sight; for here was a great bedroom well lighted and warmed with another log fire,—also added to but lately, for the top logs were fresh—which sent a hollow roar up the wide chimney. The Count himself left my luggage inside and withdrew, saying, before he closed the door:—

“You will need, after your journey, to refresh yourself by making your toilet. I trust you will find all you wish. When you are ready, come into the other room, where you will find your supper prepared.”

The light and warmth and the Count’s courteous welcome seemed to have dissipated all my doubts and fears. Having then reached my normal state, I discovered that I was half famished with hunger; so making a hasty toilet, I went into the other room.

I found supper already laid out. My host, who stood on one side of the great fireplace, leaning against the stonework, made a graceful wave of his hand to the table, and said:—

“I pray you, be seated and sup how you please. You will, I trust, excuse me that I do not join you; but I have dined already, and I do not sup.”

I handed to him the sealed letter which Mr. Hawkins had entrusted to me. He opened it and read it gravely; then, with a charming smile, he handed it to me to read. One passage of it, at least, gave me a thrill of pleasure.

“I must regret that an attack of gout, from which malady I am a constant sufferer, forbids absolutely any travelling on my part for some time to come; but I am happy to say I can send a sufficient substitute, one in whom I have every possible confidence. He is a young man, full of energy and talent in his own way, and of a very faithful disposition. He is discreet and silent, and has grown into manhood in my service. He shall be ready to attend on you when you will during his stay, and shall take your instructions in all matters.”

The Count himself came forward and took off the cover of a dish, and I fell to at once on an excellent roast chicken. This, with some cheese and a salad and a bottle of old Tokay, of which I had two glasses, was my supper. During the time I was eating it the Count asked me many questions as to my journey, and I told him by degrees all I had experienced.

By this time I had finished my supper, and by my host’s desire had drawn up a chair by the fire and begun to smoke a cigar which he offered me, at the same time excusing himself that he did not smoke. I had now an opportunity of observing him, and found him of a very marked physiognomy.

His face was a strong—a very strong—aquiline, with high bridge of the thin nose and peculiarly arched nostrils; with lofty domed forehead, and hair growing scantily round the temples but profusely elsewhere. His eyebrows were very massive, almost meeting over the nose, and with bushy hair that seemed to curl in its own profusion. The mouth, so far as I could see it under the heavy moustache, was fixed and rather cruel-looking, with peculiarly sharp white teeth; these protruded over the lips, whose remarkable ruddiness showed astonishing vitality in a man of his years. For the rest, his ears were pale, and at the tops extremely pointed; the chin was broad and strong, and the cheeks firm though thin. The general effect was one of extraordinary pallor.

Hitherto I had noticed the backs of his hands as they lay on his knees in the firelight, and they had seemed rather white and fine; but seeing them now close to me, I could not but notice that they were rather coarse—broad, with squat fingers. Strange to say, there were hairs in the centre of the palm. The nails were long and fine, and cut to a sharp point. As the Count leaned over me and his hands touched me, I could not repress a shudder. It may have been that his breath was rank, but a horrible feeling of nausea came over me, which, do what I would, I could not conceal. The Count, evidently noticing it, drew back; and with a grim sort of smile, which showed more than he had yet done his protuberant teeth, sat himself down again on his own side of the fireplace. We were both silent for a while; and as I looked towards the window I saw the first dim streak of the coming dawn. There seemed a strange stillness over everything; but as I listened I heard as if from down below in the valley the howling of many wolves. The Count’s eyes gleamed, and he said:—

“Listen to them—the children of the night. What music they make!” Seeing, I suppose, some expression in my face strange to him, he added:—

“Ah, sir, you dwellers in the city cannot enter into the feelings of the hunter.” Then he rose and said:—

“But you must be tired. Your bedroom is all ready, and to-morrow you shall sleep as late as you will. I have to be away till the afternoon; so sleep well and dream well!” With a courteous bow, he opened for me himself the door to the octagonal room, and I entered my bedroom....

I am all in a sea of wonders. I doubt; I fear; I think strange things, which I dare not confess to my own soul. God keep me, if only for the sake of those dear to me!

* * * * *

7 May.—It is again early morning, but I have rested and enjoyed the last twenty-four hours. I slept till late in the day, and awoke of my own accord. When I had dressed myself I went into the room where we had supped, and found a cold breakfast laid out, with coffee kept hot by the pot being placed on the hearth. There was a card on the table, on which was written:—

“I have to be absent for a while. Do not wait for me.—D.” I set to and enjoyed a hearty meal. When I had done, I looked for a bell, so that I might let the servants know I had finished; but I could not find one. There are certainly odd deficiencies in the house, considering the extraordinary evidences of wealth which are round me. The table service is of gold, and so beautifully wrought that it must be of immense value. The curtains and upholstery of the chairs and sofas and the hangings of my bed are of the costliest and most beautiful fabrics, and must have been of fabulous value when they were made, for they are centuries old, though in excellent order. I saw something like them in Hampton Court, but there they were worn and frayed and moth-eaten. But still in none of the rooms is there a mirror. There is not even a toilet glass on my table, and I had to get the little shaving glass from my bag before I could either shave or brush my hair. I have not yet seen a servant anywhere, or heard a sound near the castle except the howling of wolves. Some time after I had finished my meal—I do not know whether to call it breakfast or dinner, for it was between five and six o’clock when I had it—I looked about for something to read, for I did not like to go about the castle until I had asked the Count’s permission. There was absolutely nothing in the room, book, newspaper, or even writing materials; so I opened another door in the room and found a sort of library. The door opposite mine I tried, but found it locked.

In the library I found, to my great delight, a vast number of English books, whole shelves full of them, and bound volumes of magazines and newspapers. A table in the centre was littered with English magazines and newspapers, though none of them were of very recent date. The books were of the most varied kind—history, geography, politics, political economy, botany, geology, law—all relating to England and English life and customs and manners. There were even such books of reference as the London Directory, the “Red” and “Blue” books, Whitaker’s Almanac, the Army and Navy Lists, and—it somehow gladdened my heart to see it—the Law List.

Whilst I was looking at the books, the door opened, and the Count entered. He saluted me in a hearty way, and hoped that I had had a good night’s rest. Then he went on:—

“I am glad you found your way in here, for I am sure there is much that will interest you. These companions”—and he laid his hand on some of the books—“have been good friends to me, and for some years past, ever since I had the idea of going to London, have given me many, many hours of pleasure. Through them I have come to know your great England; and to know her is to love her. I long to go through the crowded streets of your mighty London, to be in the midst of the whirl and rush of humanity, to share its life, its change, its death, and all that makes it what it is. But alas! as yet I only know your tongue through books. To you, my friend, I look that I know it to speak.”

“But, Count,” I said, “you know and speak English thoroughly!” He bowed gravely.

“I thank you, my friend, for your all too-flattering estimate, but yet I fear that I am but a little way on the road I would travel. True, I know the grammar and the words, but yet I know not how to speak them.”

“Indeed,” I said, “you speak excellently.”

“Not so,” he answered. “Well, I know that, did I move and speak in your London, none there are who would not know me for a stranger. That is not enough for me. Here I am noble; I am boyar; the common people know me, and I am master. But a stranger in a strange land, he is no one; men know him not—and to know not is to care not for. I am content if I am like the rest, so that no man stops if he see me, or pause in his speaking if he hear my words, ‘Ha, ha! a stranger!’ I have been so long master that I would be master still—or at least that none other should be master of me. You come to me not alone as agent of my friend Peter Hawkins, of Exeter, to tell me all about my new estate in London. You shall, I trust, rest here with me awhile, so that by our talking I may learn the English intonation; and I would that you tell me when I make error, even of the smallest, in my speaking. I am sorry that I had to be away so long to-day; but you will, I know, forgive one who has so many important affairs in hand.”

Of course I said all I could about being willing, and asked if I might come into that room when I chose. He answered: “Yes, certainly,” and added:—

“You may go anywhere you wish in the castle, except where the doors are locked, where of course you will not wish to go. There is reason that all things are as they are, and did you see with my eyes and know with my knowledge, you would perhaps better understand.” I said I was sure of this, and then he went on:—

“We are in Transylvania; and Transylvania is not England. Our ways are not your ways, and there shall be to you many strange things. Nay, from what you have told me of your experiences already, you know something of what strange things there may be.”

This led to much conversation; and as it was evident that he wanted to talk, if only for talking’s sake, I asked him many questions regarding things that had already happened to me or come within my notice. Sometimes he sheered off the subject, or turned the conversation by pretending not to understand; but generally he answered all I asked most frankly. Then as time went on, and I had got somewhat bolder, I asked him of some of the strange things of the preceding night, as, for instance, why the coachman went to the places where he had seen the blue flames. He then explained to me that it was commonly believed that on a certain night of the year—last night, in fact, when all evil spirits are supposed to have unchecked sway—a blue flame is seen over any place where treasure has been concealed. “That treasure has been hidden,” he went on, “in the region through which you came last night, there can be but little doubt; for it was the ground fought over for centuries by the Wallachian, the Saxon, and the Turk. Why, there is hardly a foot of soil in all this region that has not been enriched by the blood of men, patriots or invaders. In old days there were stirring times, when the Austrian and the Hungarian came up in hordes, and the patriots went out to meet them—men and women, the aged and the children too—and waited their coming on the rocks above the passes, that they might sweep destruction on them with their artificial avalanches. When the invader was triumphant he found but little, for whatever there was had been sheltered in the friendly soil.”

“But how,” said I, “can it have remained so long undiscovered, when there is a sure index to it if men will but take the trouble to look?” The Count smiled, and as his lips ran back over his gums, the long, sharp, canine teeth showed out strangely; he answered:—

“Because your peasant is at heart a coward and a fool! Those flames only appear on one night; and on that night no man of this land will, if he can help it, stir without his doors. And, dear sir, even if he did he would not know what to do. Why, even the peasant that you tell me of who marked the place of the flame would not know where to look in daylight even for his own work. Even you would not, I dare be sworn, be able to find these places again?”

“There you are right,” I said. “I know no more than the dead where even to look for them.” Then we drifted into other matters.

“Come,” he said at last, “tell me of London and of the house which you have procured for me.” With an apology for my remissness, I went into my own room to get the papers from my bag. Whilst I was placing them in order I heard a rattling of china and silver in the next room, and as I passed through, noticed that the table had been cleared and the lamp lit, for it was by this time deep into the dark. The lamps were also lit in the study or library, and I found the Count lying on the sofa, reading, of all things in the world, an English Bradshaw’s Guide. When I came in he cleared the books and papers from the table; and with him I went into plans and deeds and figures of all sorts. He was interested in everything, and asked me a myriad questions about the place and its surroundings. He clearly had studied beforehand all he could get on the subject of the neighbourhood, for he evidently at the end knew very much more than I did. When I remarked this, he answered:—

“Well, but, my friend, is it not needful that I should? When I go there I shall be all alone, and my friend Harker Jonathan—nay, pardon me, I fall into my country’s habit of putting your patronymic first—my friend Jonathan Harker will not be by my side to correct and aid me. He will be in Exeter, miles away, probably working at papers of the law with my other friend, Peter Hawkins. So!”

We went thoroughly into the business of the purchase of the estate at Purfleet. When I had told him the facts and got his signature to the necessary papers, and had written a letter with them ready to post to Mr. Hawkins, he began to ask me how I had come across so suitable a place. I read to him the notes which I had made at the time, and which I inscribe here:—

“At Purfleet, on a by-road, I came across just such a place as seemed to be required, and where was displayed a dilapidated notice that the place was for sale. It is surrounded by a high wall, of ancient structure, built of heavy stones, and has not been repaired for a large number of years. The closed gates are of heavy old oak and iron, all eaten with rust.

“The estate is called Carfax, no doubt a corruption of the old Quatre Face, as the house is four-sided, agreeing with the cardinal points of the compass. It contains in all some twenty acres, quite surrounded by the solid stone wall above mentioned. There are many trees on it, which make it in places gloomy, and there is a deep, dark-looking pond or small lake, evidently fed by some springs, as the water is clear and flows away in a fair-sized stream. The house is very large and of all periods back, I should say, to mediæval times, for one part is of stone immensely thick, with only a few windows high up and heavily barred with iron. It looks like part of a keep, and is close to an old chapel or church. I could not enter it, as I had not the key of the door leading to it from the house, but I have taken with my kodak views of it from various points. The house has been added to, but in a very straggling way, and I can only guess at the amount of ground it covers, which must be very great. There are but few houses close at hand, one being a very large house only recently added to and formed into a private lunatic asylum. It is not, however, visible from the grounds.”

When I had finished, he said:—

“I am glad that it is old and big. I myself am of an old family, and to live in a new house would kill me. A house cannot be made habitable in a day; and, after all, how few days go to make up a century. I rejoice also that there is a chapel of old times. We Transylvanian nobles love not to think that our bones may lie amongst the common dead. I seek not gaiety nor mirth, not the bright voluptuousness of much sunshine and sparkling waters which please the young and gay. I am no longer young; and my heart, through weary years of mourning over the dead, is not attuned to mirth. Moreover, the walls of my castle are broken; the shadows are many, and the wind breathes cold through the broken battlements and casements. I love the shade and the shadow, and would be alone with my thoughts when I may.” Somehow his words and his look did not seem to accord, or else it was that his cast of face made his smile look malignant and saturnine.

Presently, with an excuse, he left me, asking me to put all my papers together. He was some little time away, and I began to look at some of the books around me. One was an atlas, which I found opened naturally at England, as if that map had been much used. On looking at it I found in certain places little rings marked, and on examining these I noticed that one was near London on the east side, manifestly where his new estate was situated; the other two were Exeter, and Whitby on the Yorkshire coast.

It was the better part of an hour when the Count returned. “Aha!” he said; “still at your books? Good! But you must not work always. Come; I am informed that your supper is ready.” He took my arm, and we went into the next room, where I found an excellent supper ready on the table. The Count again excused himself, as he had dined out on his being away from home. But he sat as on the previous night, and chatted whilst I ate. After supper I smoked, as on the last evening, and the Count stayed with me, chatting and asking questions on every conceivable subject, hour after hour. I felt that it was getting very late indeed, but I did not say anything, for I felt under obligation to meet my host’s wishes in every way. I was not sleepy, as the long sleep yesterday had fortified me; but I could not help experiencing that chill which comes over one at the coming of the dawn, which is like, in its way, the turn of the tide. They say that people who are near death die generally at the change to the dawn or at the turn of the tide; any one who has when tired, and tied as it were to his post, experienced this change in the atmosphere can well believe it. All at once we heard the crow of a cock coming up with preternatural shrillness through the clear morning air; Count Dracula, jumping to his feet, said:—

“Why, there is the morning again! How remiss I am to let you stay up so long. You must make your conversation regarding my dear new country of England less interesting, so that I may not forget how time flies by us,” and, with a courtly bow, he quickly left me.

I went into my own room and drew the curtains, but there was little to notice; my window opened into the courtyard, all I could see was the warm grey of quickening sky. So I pulled the curtains again, and have written of this day.

* * * * *

8 May.—I began to fear as I wrote in this book that I was getting too diffuse; but now I am glad that I went into detail from the first, for there is something so strange about this place and all in it that I cannot but feel uneasy. I wish I were safe out of it, or that I had never come. It may be that this strange night-existence is telling on me; but would that that were all! If there were any one to talk to I could bear it, but there is no one. I have only the Count to speak with, and he!—I fear I am myself the only living soul within the place. Let me be prosaic so far as facts can be; it will help me to bear up, and imagination must not run riot with me. If it does I am lost. Let me say at once how I stand—or seem to.

I only slept a few hours when I went to bed, and feeling that I could not sleep any more, got up. I had hung my shaving glass by the window, and was just beginning to shave. Suddenly I felt a hand on my shoulder, and heard the Count’s voice saying to me, “Good-morning.” I started, for it amazed me that I had not seen him, since the reflection of the glass covered the whole room behind me. In starting I had cut myself slightly, but did not notice it at the moment. Having answered the Count’s salutation, I turned to the glass again to see how I had been mistaken. This time there could be no error, for the man was close to me, and I could see him over my shoulder. But there was no reflection of him in the mirror! The whole room behind me was displayed; but there was no sign of a man in it, except myself. This was startling, and, coming on the top of so many strange things, was beginning to increase that vague feeling of uneasiness which I always have when the Count is near; but at the instant I saw that the cut had bled a little, and the blood was trickling over my chin. I laid down the razor, turning as I did so half round to look for some sticking plaster. When the Count saw my face, his eyes blazed with a sort of demoniac fury, and he suddenly made a grab at my throat. I drew away, and his hand touched the string of beads which held the crucifix. It made an instant change in him, for the fury passed so quickly that I could hardly believe that it was ever there.

“Take care,” he said, “take care how you cut yourself. It is more dangerous than you think in this country.” Then seizing the shaving glass, he went on: “And this is the wretched thing that has done the mischief. It is a foul bauble of man’s vanity. Away with it!” and opening the heavy window with one wrench of his terrible hand, he flung out the glass, which was shattered into a thousand pieces on the stones of the courtyard far below. Then he withdrew without a word. It is very annoying, for I do not see how I am to shave, unless in my watch-case or the bottom of the shaving-pot, which is fortunately of metal.

When I went into the dining-room, breakfast was prepared; but I could not find the Count anywhere. So I breakfasted alone. It is strange that as yet I have not seen the Count eat or drink. He must be a very peculiar man! After breakfast I did a little exploring in the castle. I went out on the stairs, and found a room looking towards the South. The view was magnificent, and from where I stood there was every opportunity of seeing it. The castle is on the very edge of a terrible precipice. A stone falling from the window would fall a thousand feet without touching anything! As far as the eye can reach is a sea of green tree tops, with occasionally a deep rift where there is a chasm. Here and there are silver threads where the rivers wind in deep gorges through the forests.

But I am not in heart to describe beauty, for when I had seen the view I explored further; doors, doors, doors everywhere, and all locked and bolted. In no place save from the windows in the castle walls is there an available exit.

The castle is a veritable prison, and I am a prisoner!$kitap$, 2194) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dracula', 'en', 2, $kitap$Chapter III$kitap$, $kitap$JONATHAN HARKER’S JOURNAL—continued

When I found that I was a prisoner a sort of wild feeling came over me. I rushed up and down the stairs, trying every door and peering out of every window I could find; but after a little the conviction of my helplessness overpowered all other feelings. When I look back after a few hours I think I must have been mad for the time, for I behaved much as a rat does in a trap. When, however, the conviction had come to me that I was helpless I sat down quietly—as quietly as I have ever done anything in my life—and began to think over what was best to be done. I am thinking still, and as yet have come to no definite conclusion. Of one thing only am I certain; that it is no use making my ideas known to the Count. He knows well that I am imprisoned; and as he has done it himself, and has doubtless his own motives for it, he would only deceive me if I trusted him fully with the facts. So far as I can see, my only plan will be to keep my knowledge and my fears to myself, and my eyes open. I am, I know, either being deceived, like a baby, by my own fears, or else I am in desperate straits; and if the latter be so, I need, and shall need, all my brains to get through.

I had hardly come to this conclusion when I heard the great door below shut, and knew that the Count had returned. He did not come at once into the library, so I went cautiously to my own room and found him making the bed. This was odd, but only confirmed what I had all along thought—that there were no servants in the house. When later I saw him through the chink of the hinges of the door laying the table in the dining-room, I was assured of it; for if he does himself all these menial offices, surely it is proof that there is no one else to do them. This gave me a fright, for if there is no one else in the castle, it must have been the Count himself who was the driver of the coach that brought me here. This is a terrible thought; for if so, what does it mean that he could control the wolves, as he did, by only holding up his hand in silence. How was it that all the people at Bistritz and on the coach had some terrible fear for me? What meant the giving of the crucifix, of the garlic, of the wild rose, of the mountain ash? Bless that good, good woman who hung the crucifix round my neck! for it is a comfort and a strength to me whenever I touch it. It is odd that a thing which I have been taught to regard with disfavour and as idolatrous should in a time of loneliness and trouble be of help. Is it that there is something in the essence of the thing itself, or that it is a medium, a tangible help, in conveying memories of sympathy and comfort? Some time, if it may be, I must examine this matter and try to make up my mind about it. In the meantime I must find out all I can about Count Dracula, as it may help me to understand. To-night he may talk of himself, if I turn the conversation that way. I must be very careful, however, not to awake his suspicion.

* * * * *

Midnight.—I have had a long talk with the Count. I asked him a few questions on Transylvania history, and he warmed up to the subject wonderfully. In his speaking of things and people, and especially of battles, he spoke as if he had been present at them all. This he afterwards explained by saying that to a boyar the pride of his house and name is his own pride, that their glory is his glory, that their fate is his fate. Whenever he spoke of his house he always said “we,” and spoke almost in the plural, like a king speaking. I wish I could put down all he said exactly as he said it, for to me it was most fascinating. It seemed to have in it a whole history of the country. He grew excited as he spoke, and walked about the room pulling his great white moustache and grasping anything on which he laid his hands as though he would crush it by main strength. One thing he said which I shall put down as nearly as I can; for it tells in its way the story of his race:—

“We Szekelys have a right to be proud, for in our veins flows the blood of many brave races who fought as the lion fights, for lordship. Here, in the whirlpool of European races, the Ugric tribe bore down from Iceland the fighting spirit which Thor and Wodin gave them, which their Berserkers displayed to such fell intent on the seaboards of Europe, ay, and of Asia and Africa too, till the peoples thought that the were-wolves themselves had come. Here, too, when they came, they found the Huns, whose warlike fury had swept the earth like a living flame, till the dying peoples held that in their veins ran the blood of those old witches, who, expelled from Scythia had mated with the devils in the desert. Fools, fools! What devil or what witch was ever so great as Attila, whose blood is in these veins?” He held up his arms. “Is it a wonder that we were a conquering race; that we were proud; that when the Magyar, the Lombard, the Avar, the Bulgar, or the Turk poured his thousands on our frontiers, we drove them back? Is it strange that when Arpad and his legions swept through the Hungarian fatherland he found us here when he reached the frontier; that the Honfoglalas was completed there? And when the Hungarian flood swept eastward, the Szekelys were claimed as kindred by the victorious Magyars, and to us for centuries was trusted the guarding of the frontier of Turkey-land; ay, and more than that, endless duty of the frontier guard, for, as the Turks say, ‘water sleeps, and enemy is sleepless.’ Who more gladly than we throughout the Four Nations received the ‘bloody sword,’ or at its warlike call flocked quicker to the standard of the King? When was redeemed that great shame of my nation, the shame of Cassova, when the flags of the Wallach and the Magyar went down beneath the Crescent? Who was it but one of my own race who as Voivode crossed the Danube and beat the Turk on his own ground? This was a Dracula indeed! Woe was it that his own unworthy brother, when he had fallen, sold his people to the Turk and brought the shame of slavery on them! Was it not this Dracula, indeed, who inspired that other of his race who in a later age again and again brought his forces over the great river into Turkey-land; who, when he was beaten back, came again, and again, and again, though he had to come alone from the bloody field where his troops were being slaughtered, since he knew that he alone could ultimately triumph! They said that he thought only of himself. Bah! what good are peasants without a leader? Where ends the war without a brain and heart to conduct it? Again, when, after the battle of Mohács, we threw off the Hungarian yoke, we of the Dracula blood were amongst their leaders, for our spirit would not brook that we were not free. Ah, young sir, the Szekelys—and the Dracula as their heart’s blood, their brains, and their swords—can boast a record that mushroom growths like the Hapsburgs and the Romanoffs can never reach. The warlike days are over. Blood is too precious a thing in these days of dishonourable peace; and the glories of the great races are as a tale that is told.”

It was by this time close on morning, and we went to bed. (Mem., this diary seems horribly like the beginning of the “Arabian Nights,” for everything has to break off at cockcrow—or like the ghost of Hamlet’s father.)

* * * * *

12 May.—Let me begin with facts—bare, meagre facts, verified by books and figures, and of which there can be no doubt. I must not confuse them with experiences which will have to rest on my own observation, or my memory of them. Last evening when the Count came from his room he began by asking me questions on legal matters and on the doing of certain kinds of business. I had spent the day wearily over books, and, simply to keep my mind occupied, went over some of the matters I had been examining at Lincoln’s Inn. There was a certain method in the Count’s inquiries, so I shall try to put them down in sequence; the knowledge may somehow or some time be useful to me.

First, he asked if a man in England might have two solicitors or more. I told him he might have a dozen if he wished, but that it would not be wise to have more than one solicitor engaged in one transaction, as only one could act at a time, and that to change would be certain to militate against his interest. He seemed thoroughly to understand, and went on to ask if there would be any practical difficulty in having one man to attend, say, to banking, and another to look after shipping, in case local help were needed in a place far from the home of the banking solicitor. I asked him to explain more fully, so that I might not by any chance mislead him, so he said:—

“I shall illustrate. Your friend and mine, Mr. Peter Hawkins, from under the shadow of your beautiful cathedral at Exeter, which is far from London, buys for me through your good self my place at London. Good! Now here let me say frankly, lest you should think it strange that I have sought the services of one so far off from London instead of some one resident there, that my motive was that no local interest might be served save my wish only; and as one of London residence might, perhaps, have some purpose of himself or friend to serve, I went thus afield to seek my agent, whose labours should be only to my interest. Now, suppose I, who have much of affairs, wish to ship goods, say, to Newcastle, or Durham, or Harwich, or Dover, might it not be that it could with more ease be done by consigning to one in these ports?” I answered that certainly it would be most easy, but that we solicitors had a system of agency one for the other, so that local work could be done locally on instruction from any solicitor, so that the client, simply placing himself in the hands of one man, could have his wishes carried out by him without further trouble.

“But,” said he, “I could be at liberty to direct myself. Is it not so?”

“Of course,” I replied; and “such is often done by men of business, who do not like the whole of their affairs to be known by any one person.”

“Good!” he said, and then went on to ask about the means of making consignments and the forms to be gone through, and of all sorts of difficulties which might arise, but by forethought could be guarded against. I explained all these things to him to the best of my ability, and he certainly left me under the impression that he would have made a wonderful solicitor, for there was nothing that he did not think of or foresee. For a man who was never in the country, and who did not evidently do much in the way of business, his knowledge and acumen were wonderful. When he had satisfied himself on these points of which he had spoken, and I had verified all as well as I could by the books available, he suddenly stood up and said:—

“Have you written since your first letter to our friend Mr. Peter Hawkins, or to any other?” It was with some bitterness in my heart that I answered that I had not, that as yet I had not seen any opportunity of sending letters to anybody.

“Then write now, my young friend,” he said, laying a heavy hand on my shoulder: “write to our friend and to any other; and say, if it will please you, that you shall stay with me until a month from now.”

“Do you wish me to stay so long?” I asked, for my heart grew cold at the thought.

“I desire it much; nay, I will take no refusal. When your master, employer, what you will, engaged that someone should come on his behalf, it was understood that my needs only were to be consulted. I have not stinted. Is it not so?”

What could I do but bow acceptance? It was Mr. Hawkins’s interest, not mine, and I had to think of him, not myself; and besides, while Count Dracula was speaking, there was that in his eyes and in his bearing which made me remember that I was a prisoner, and that if I wished it I could have no choice. The Count saw his victory in my bow, and his mastery in the trouble of my face, for he began at once to use them, but in his own smooth, resistless way:—

“I pray you, my good young friend, that you will not discourse of things other than business in your letters. It will doubtless please your friends to know that you are well, and that you look forward to getting home to them. Is it not so?” As he spoke he handed me three sheets of note-paper and three envelopes. They were all of the thinnest foreign post, and looking at them, then at him, and noticing his quiet smile, with the sharp, canine teeth lying over the red underlip, I understood as well as if he had spoken that I should be careful what I wrote, for he would be able to read it. So I determined to write only formal notes now, but to write fully to Mr. Hawkins in secret, and also to Mina, for to her I could write in shorthand, which would puzzle the Count, if he did see it. When I had written my two letters I sat quiet, reading a book whilst the Count wrote several notes, referring as he wrote them to some books on his table. Then he took up my two and placed them with his own, and put by his writing materials, after which, the instant the door had closed behind him, I leaned over and looked at the letters, which were face down on the table. I felt no compunction in doing so, for under the circumstances I felt that I should protect myself in every way I could.

One of the letters was directed to Samuel F. Billington, No. 7, The Crescent, Whitby, another to Herr Leutner, Varna; the third was to Coutts & Co., London, and the fourth to Herren Klopstock & Billreuth, bankers, Buda-Pesth. The second and fourth were unsealed. I was just about to look at them when I saw the door-handle move. I sank back in my seat, having just had time to replace the letters as they had been and to resume my book before the Count, holding still another letter in his hand, entered the room. He took up the letters on the table and stamped them carefully, and then turning to me, said:—

“I trust you will forgive me, but I have much work to do in private this evening. You will, I hope, find all things as you wish.” At the door he turned, and after a moment’s pause said:—

“Let me advise you, my dear young friend—nay, let me warn you with all seriousness, that should you leave these rooms you will not by any chance go to sleep in any other part of the castle. It is old, and has many memories, and there are bad dreams for those who sleep unwisely. Be warned! Should sleep now or ever overcome you, or be like to do, then haste to your own chamber or to these rooms, for your rest will then be safe. But if you be not careful in this respect, then”—He finished his speech in a gruesome way, for he motioned with his hands as if he were washing them. I quite understood; my only doubt was as to whether any dream could be more terrible than the unnatural, horrible net of gloom and mystery which seemed closing around me.

* * * * *

Later.—I endorse the last words written, but this time there is no doubt in question. I shall not fear to sleep in any place where he is not. I have placed the crucifix over the head of my bed—I imagine that my rest is thus freer from dreams; and there it shall remain.

When he left me I went to my room. After a little while, not hearing any sound, I came out and went up the stone stair to where I could look out towards the South. There was some sense of freedom in the vast expanse, inaccessible though it was to me, as compared with the narrow darkness of the courtyard. Looking out on this, I felt that I was indeed in prison, and I seemed to want a breath of fresh air, though it were of the night. I am beginning to feel this nocturnal existence tell on me. It is destroying my nerve. I start at my own shadow, and am full of all sorts of horrible imaginings. God knows that there is ground for my terrible fear in this accursed place! I looked out over the beautiful expanse, bathed in soft yellow moonlight till it was almost as light as day. In the soft light the distant hills became melted, and the shadows in the valleys and gorges of velvety blackness. The mere beauty seemed to cheer me; there was peace and comfort in every breath I drew. As I leaned from the window my eye was caught by something moving a storey below me, and somewhat to my left, where I imagined, from the order of the rooms, that the windows of the Count’s own room would look out. The window at which I stood was tall and deep, stone-mullioned, and though weatherworn, was still complete; but it was evidently many a day since the case had been there. I drew back behind the stonework, and looked carefully out.

What I saw was the Count’s head coming out from the window. I did not see the face, but I knew the man by the neck and the movement of his back and arms. In any case I could not mistake the hands which I had had so many opportunities of studying. I was at first interested and somewhat amused, for it is wonderful how small a matter will interest and amuse a man when he is a prisoner. But my very feelings changed to repulsion and terror when I saw the whole man slowly emerge from the window and begin to crawl down the castle wall over that dreadful abyss, face down with his cloak spreading out around him like great wings. At first I could not believe my eyes. I thought it was some trick of the moonlight, some weird effect of shadow; but I kept looking, and it could be no delusion. I saw the fingers and toes grasp the corners of the stones, worn clear of the mortar by the stress of years, and by thus using every projection and inequality move downwards with considerable speed, just as a lizard moves along a wall.

What manner of man is this, or what manner of creature is it in the semblance of man? I feel the dread of this horrible place overpowering me; I am in fear—in awful fear—and there is no escape for me; I am encompassed about with terrors that I dare not think of....

* * * * *

15 May.—Once more have I seen the Count go out in his lizard fashion. He moved downwards in a sidelong way, some hundred feet down, and a good deal to the left. He vanished into some hole or window. When his head had disappeared, I leaned out to try and see more, but without avail—the distance was too great to allow a proper angle of sight. I knew he had left the castle now, and thought to use the opportunity to explore more than I had dared to do as yet. I went back to the room, and taking a lamp, tried all the doors. They were all locked, as I had expected, and the locks were comparatively new; but I went down the stone stairs to the hall where I had entered originally. I found I could pull back the bolts easily enough and unhook the great chains; but the door was locked, and the key was gone! That key must be in the Count’s room; I must watch should his door be unlocked, so that I may get it and escape. I went on to make a thorough examination of the various stairs and passages, and to try the doors that opened from them. One or two small rooms near the hall were open, but there was nothing to see in them except old furniture, dusty with age and moth-eaten. At last, however, I found one door at the top of the stairway which, though it seemed to be locked, gave a little under pressure. I tried it harder, and found that it was not really locked, but that the resistance came from the fact that the hinges had fallen somewhat, and the heavy door rested on the floor. Here was an opportunity which I might not have again, so I exerted myself, and with many efforts forced it back so that I could enter. I was now in a wing of the castle further to the right than the rooms I knew and a storey lower down. From the windows I could see that the suite of rooms lay along to the south of the castle, the windows of the end room looking out both west and south. On the latter side, as well as to the former, there was a great precipice. The castle was built on the corner of a great rock, so that on three sides it was quite impregnable, and great windows were placed here where sling, or bow, or culverin could not reach, and consequently light and comfort, impossible to a position which had to be guarded, were secured. To the west was a great valley, and then, rising far away, great jagged mountain fastnesses, rising peak on peak, the sheer rock studded with mountain ash and thorn, whose roots clung in cracks and crevices and crannies of the stone. This was evidently the portion of the castle occupied by the ladies in bygone days, for the furniture had more air of comfort than any I had seen. The windows were curtainless, and the yellow moonlight, flooding in through the diamond panes, enabled one to see even colours, whilst it softened the wealth of dust which lay over all and disguised in some measure the ravages of time and the moth. My lamp seemed to be of little effect in the brilliant moonlight, but I was glad to have it with me, for there was a dread loneliness in the place which chilled my heart and made my nerves tremble. Still, it was better than living alone in the rooms which I had come to hate from the presence of the Count, and after trying a little to school my nerves, I found a soft quietude come over me. Here I am, sitting at a little oak table where in old times possibly some fair lady sat to pen, with much thought and many blushes, her ill-spelt love-letter, and writing in my diary in shorthand all that has happened since I closed it last. It is nineteenth century up-to-date with a vengeance. And yet, unless my senses deceive me, the old centuries had, and have, powers of their own which mere “modernity” cannot kill.

* * * * *

Later: the Morning of 16 May.—God preserve my sanity, for to this I am reduced. Safety and the assurance of safety are things of the past. Whilst I live on here there is but one thing to hope for, that I may not go mad, if, indeed, I be not mad already. If I be sane, then surely it is maddening to think that of all the foul things that lurk in this hateful place the Count is the least dreadful to me; that to him alone I can look for safety, even though this be only whilst I can serve his purpose. Great God! merciful God! Let me be calm, for out of that way lies madness indeed. I begin to get new lights on certain things which have puzzled me. Up to now I never quite knew what Shakespeare meant when he made Hamlet say:—

“My tablets! quick, my tablets!
’Tis meet that I put it down,” etc.,

for now, feeling as though my own brain were unhinged or as if the shock had come which must end in its undoing, I turn to my diary for repose. The habit of entering accurately must help to soothe me.

The Count’s mysterious warning frightened me at the time; it frightens me more now when I think of it, for in future he has a fearful hold upon me. I shall fear to doubt what he may say!

When I had written in my diary and had fortunately replaced the book and pen in my pocket I felt sleepy. The Count’s warning came into my mind, but I took a pleasure in disobeying it. The sense of sleep was upon me, and with it the obstinacy which sleep brings as outrider. The soft moonlight soothed, and the wide expanse without gave a sense of freedom which refreshed me. I determined not to return to-night to the gloom-haunted rooms, but to sleep here, where, of old, ladies had sat and sung and lived sweet lives whilst their gentle breasts were sad for their menfolk away in the midst of remorseless wars. I drew a great couch out of its place near the corner, so that as I lay, I could look at the lovely view to east and south, and unthinking of and uncaring for the dust, composed myself for sleep. I suppose I must have fallen asleep; I hope so, but I fear, for all that followed was startlingly real—so real that now sitting here in the broad, full sunlight of the morning, I cannot in the least believe that it was all sleep.

I was not alone. The room was the same, unchanged in any way since I came into it; I could see along the floor, in the brilliant moonlight, my own footsteps marked where I had disturbed the long accumulation of dust. In the moonlight opposite me were three young women, ladies by their dress and manner. I thought at the time that I must be dreaming when I saw them, for, though the moonlight was behind them, they threw no shadow on the floor. They came close to me, and looked at me for some time, and then whispered together. Two were dark, and had high aquiline noses, like the Count, and great dark, piercing eyes that seemed to be almost red when contrasted with the pale yellow moon. The other was fair, as fair as can be, with great wavy masses of golden hair and eyes like pale sapphires. I seemed somehow to know her face, and to know it in connection with some dreamy fear, but I could not recollect at the moment how or where. All three had brilliant white teeth that shone like pearls against the ruby of their voluptuous lips. There was something about them that made me uneasy, some longing and at the same time some deadly fear. I felt in my heart a wicked, burning desire that they would kiss me with those red lips. It is not good to note this down, lest some day it should meet Mina’s eyes and cause her pain; but it is the truth. They whispered together, and then they all three laughed—such a silvery, musical laugh, but as hard as though the sound never could have come through the softness of human lips. It was like the intolerable, tingling sweetness of water-glasses when played on by a cunning hand. The fair girl shook her head coquettishly, and the other two urged her on. One said:—

“Go on! You are first, and we shall follow; yours is the right to begin.” The other added:—

“He is young and strong; there are kisses for us all.” I lay quiet, looking out under my eyelashes in an agony of delightful anticipation. The fair girl advanced and bent over me till I could feel the movement of her breath upon me. Sweet it was in one sense, honey-sweet, and sent the same tingling through the nerves as her voice, but with a bitter underlying the sweet, a bitter offensiveness, as one smells in blood.

I was afraid to raise my eyelids, but looked out and saw perfectly under the lashes. The girl went on her knees, and bent over me, simply gloating. There was a deliberate voluptuousness which was both thrilling and repulsive, and as she arched her neck she actually licked her lips like an animal, till I could see in the moonlight the moisture shining on the scarlet lips and on the red tongue as it lapped the white sharp teeth. Lower and lower went her head as the lips went below the range of my mouth and chin and seemed about to fasten on my throat. Then she paused, and I could hear the churning sound of her tongue as it licked her teeth and lips, and could feel the hot breath on my neck. Then the skin of my throat began to tingle as one’s flesh does when the hand that is to tickle it approaches nearer—nearer. I could feel the soft, shivering touch of the lips on the super-sensitive skin of my throat, and the hard dents of two sharp teeth, just touching and pausing there. I closed my eyes in a languorous ecstasy and waited—waited with beating heart.

But at that instant, another sensation swept through me as quick as lightning. I was conscious of the presence of the Count, and of his being as if lapped in a storm of fury. As my eyes opened involuntarily I saw his strong hand grasp the slender neck of the fair woman and with giant’s power draw it back, the blue eyes transformed with fury, the white teeth champing with rage, and the fair cheeks blazing red with passion. But the Count! Never did I imagine such wrath and fury, even to the demons of the pit. His eyes were positively blazing. The red light in them was lurid, as if the flames of hell-fire blazed behind them. His face was deathly pale, and the lines of it were hard like drawn wires; the thick eyebrows that met over the nose now seemed like a heaving bar of white-hot metal. With a fierce sweep of his arm, he hurled the woman from him, and then motioned to the others, as though he were beating them back; it was the same imperious gesture that I had seen used to the wolves. In a voice which, though low and almost in a whisper seemed to cut through the air and then ring round the room he said:—

“How dare you touch him, any of you? How dare you cast eyes on him when I had forbidden it? Back, I tell you all! This man belongs to me! Beware how you meddle with him, or you’ll have to deal with me.” The fair girl, with a laugh of ribald coquetry, turned to answer him:—

“You yourself never loved; you never love!” On this the other women joined, and such a mirthless, hard, soulless laughter rang through the room that it almost made me faint to hear; it seemed like the pleasure of fiends. Then the Count turned, after looking at my face attentively, and said in a soft whisper:—

“Yes, I too can love; you yourselves can tell it from the past. Is it not so? Well, now I promise you that when I am done with him you shall kiss him at your will. Now go! go! I must awaken him, for there is work to be done.”

“Are we to have nothing to-night?” said one of them, with a low laugh, as she pointed to the bag which he had thrown upon the floor, and which moved as though there were some living thing within it. For answer he nodded his head. One of the women jumped forward and opened it. If my ears did not deceive me there was a gasp and a low wail, as of a half-smothered child. The women closed round, whilst I was aghast with horror; but as I looked they disappeared, and with them the dreadful bag. There was no door near them, and they could not have passed me without my noticing. They simply seemed to fade into the rays of the moonlight and pass out through the window, for I could see outside the dim, shadowy forms for a moment before they entirely faded away.

Then the horror overcame me, and I sank down unconscious.$kitap$, 2290) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dracula', 'en', 3, $kitap$Chapter IV$kitap$, $kitap$JONATHAN HARKER’S JOURNAL—continued

I awoke in my own bed. If it be that I had not dreamt, the Count must have carried me here. I tried to satisfy myself on the subject, but could not arrive at any unquestionable result. To be sure, there were certain small evidences, such as that my clothes were folded and laid by in a manner which was not my habit. My watch was still unwound, and I am rigorously accustomed to wind it the last thing before going to bed, and many such details. But these things are no proof, for they may have been evidences that my mind was not as usual, and, from some cause or another, I had certainly been much upset. I must watch for proof. Of one thing I am glad: if it was that the Count carried me here and undressed me, he must have been hurried in his task, for my pockets are intact. I am sure this diary would have been a mystery to him which he would not have brooked. He would have taken or destroyed it. As I look round this room, although it has been to me so full of fear, it is now a sort of sanctuary, for nothing can be more dreadful than those awful women, who were—who are—waiting to suck my blood.

* * * * *

18 May.—I have been down to look at that room again in daylight, for I must know the truth. When I got to the doorway at the top of the stairs I found it closed. It had been so forcibly driven against the jamb that part of the woodwork was splintered. I could see that the bolt of the lock had not been shot, but the door is fastened from the inside. I fear it was no dream, and must act on this surmise.

* * * * *

19 May.—I am surely in the toils. Last night the Count asked me in the suavest tones to write three letters, one saying that my work here was nearly done, and that I should start for home within a few days, another that I was starting on the next morning from the time of the letter, and the third that I had left the castle and arrived at Bistritz. I would fain have rebelled, but felt that in the present state of things it would be madness to quarrel openly with the Count whilst I am so absolutely in his power; and to refuse would be to excite his suspicion and to arouse his anger. He knows that I know too much, and that I must not live, lest I be dangerous to him; my only chance is to prolong my opportunities. Something may occur which will give me a chance to escape. I saw in his eyes something of that gathering wrath which was manifest when he hurled that fair woman from him. He explained to me that posts were few and uncertain, and that my writing now would ensure ease of mind to my friends; and he assured me with so much impressiveness that he would countermand the later letters, which would be held over at Bistritz until due time in case chance would admit of my prolonging my stay, that to oppose him would have been to create new suspicion. I therefore pretended to fall in with his views, and asked him what dates I should put on the letters. He calculated a minute, and then said:—

“The first should be June 12, the second June 19, and the third June 29.”

I know now the span of my life. God help me!

* * * * *

28 May.—There is a chance of escape, or at any rate of being able to send word home. A band of Szgany have come to the castle, and are encamped in the courtyard. These Szgany are gipsies; I have notes of them in my book. They are peculiar to this part of the world, though allied to the ordinary gipsies all the world over. There are thousands of them in Hungary and Transylvania, who are almost outside all law. They attach themselves as a rule to some great noble or boyar, and call themselves by his name. They are fearless and without religion, save superstition, and they talk only their own varieties of the Romany tongue.

I shall write some letters home, and shall try to get them to have them posted. I have already spoken them through my window to begin acquaintanceship. They took their hats off and made obeisance and many signs, which, however, I could not understand any more than I could their spoken language....

* * * * *

I have written the letters. Mina’s is in shorthand, and I simply ask Mr. Hawkins to communicate with her. To her I have explained my situation, but without the horrors which I may only surmise. It would shock and frighten her to death were I to expose my heart to her. Should the letters not carry, then the Count shall not yet know my secret or the extent of my knowledge....

* * * * *

I have given the letters; I threw them through the bars of my window with a gold piece, and made what signs I could to have them posted. The man who took them pressed them to his heart and bowed, and then put them in his cap. I could do no more. I stole back to the study, and began to read. As the Count did not come in, I have written here....

* * * * *

The Count has come. He sat down beside me, and said in his smoothest voice as he opened two letters:—

“The Szgany has given me these, of which, though I know not whence they come, I shall, of course, take care. See!”—he must have looked at it—“one is from you, and to my friend Peter Hawkins; the other”—here he caught sight of the strange symbols as he opened the envelope, and the dark look came into his face, and his eyes blazed wickedly—“the other is a vile thing, an outrage upon friendship and hospitality! It is not signed. Well! so it cannot matter to us.” And he calmly held letter and envelope in the flame of the lamp till they were consumed. Then he went on:—

“The letter to Hawkins—that I shall, of course, send on, since it is yours. Your letters are sacred to me. Your pardon, my friend, that unknowingly I did break the seal. Will you not cover it again?” He held out the letter to me, and with a courteous bow handed me a clean envelope. I could only redirect it and hand it to him in silence. When he went out of the room I could hear the key turn softly. A minute later I went over and tried it, and the door was locked.

When, an hour or two after, the Count came quietly into the room, his coming awakened me, for I had gone to sleep on the sofa. He was very courteous and very cheery in his manner, and seeing that I had been sleeping, he said:—

“So, my friend, you are tired? Get to bed. There is the surest rest. I may not have the pleasure to talk to-night, since there are many labours to me; but you will sleep, I pray.” I passed to my room and went to bed, and, strange to say, slept without dreaming. Despair has its own calms.

* * * * *

31 May.—This morning when I woke I thought I would provide myself with some paper and envelopes from my bag and keep them in my pocket, so that I might write in case I should get an opportunity, but again a surprise, again a shock!

Every scrap of paper was gone, and with it all my notes, my memoranda, relating to railways and travel, my letter of credit, in fact all that might be useful to me were I once outside the castle. I sat and pondered awhile, and then some thought occurred to me, and I made search of my portmanteau and in the wardrobe where I had placed my clothes.

The suit in which I had travelled was gone, and also my overcoat and rug; I could find no trace of them anywhere. This looked like some new scheme of villainy....

* * * * *

17 June.—This morning, as I was sitting on the edge of my bed cudgelling my brains, I heard without a cracking of whips and pounding and scraping of horses’ feet up the rocky path beyond the courtyard. With joy I hurried to the window, and saw drive into the yard two great leiter-wagons, each drawn by eight sturdy horses, and at the head of each pair a Slovak, with his wide hat, great nail-studded belt, dirty sheepskin, and high boots. They had also their long staves in hand. I ran to the door, intending to descend and try and join them through the main hall, as I thought that way might be opened for them. Again a shock: my door was fastened on the outside.

Then I ran to the window and cried to them. They looked up at me stupidly and pointed, but just then the “hetman” of the Szgany came out, and seeing them pointing to my window, said something, at which they laughed. Henceforth no effort of mine, no piteous cry or agonised entreaty, would make them even look at me. They resolutely turned away. The leiter-wagons contained great, square boxes, with handles of thick rope; these were evidently empty by the ease with which the Slovaks handled them, and by their resonance as they were roughly moved. When they were all unloaded and packed in a great heap in one corner of the yard, the Slovaks were given some money by the Szgany, and spitting on it for luck, lazily went each to his horse’s head. Shortly afterwards, I heard the cracking of their whips die away in the distance.

* * * * *

24 June, before morning.—Last night the Count left me early, and locked himself into his own room. As soon as I dared I ran up the winding stair, and looked out of the window, which opened south. I thought I would watch for the Count, for there is something going on. The Szgany are quartered somewhere in the castle and are doing work of some kind. I know it, for now and then I hear a far-away muffled sound as of mattock and spade, and, whatever it is, it must be the end of some ruthless villainy.

I had been at the window somewhat less than half an hour, when I saw something coming out of the Count’s window. I drew back and watched carefully, and saw the whole man emerge. It was a new shock to me to find that he had on the suit of clothes which I had worn whilst travelling here, and slung over his shoulder the terrible bag which I had seen the women take away. There could be no doubt as to his quest, and in my garb, too! This, then, is his new scheme of evil: that he will allow others to see me, as they think, so that he may both leave evidence that I have been seen in the towns or villages posting my own letters, and that any wickedness which he may do shall by the local people be attributed to me.

It makes me rage to think that this can go on, and whilst I am shut up here, a veritable prisoner, but without that protection of the law which is even a criminal’s right and consolation.

I thought I would watch for the Count’s return, and for a long time sat doggedly at the window. Then I began to notice that there were some quaint little specks floating in the rays of the moonlight. They were like the tiniest grains of dust, and they whirled round and gathered in clusters in a nebulous sort of way. I watched them with a sense of soothing, and a sort of calm stole over me. I leaned back in the embrasure in a more comfortable position, so that I could enjoy more fully the aërial gambolling.

Something made me start up, a low, piteous howling of dogs somewhere far below in the valley, which was hidden from my sight. Louder it seemed to ring in my ears, and the floating motes of dust to take new shapes to the sound as they danced in the moonlight. I felt myself struggling to awake to some call of my instincts; nay, my very soul was struggling, and my half-remembered sensibilities were striving to answer the call. I was becoming hypnotised! Quicker and quicker danced the dust; the moonbeams seemed to quiver as they went by me into the mass of gloom beyond. More and more they gathered till they seemed to take dim phantom shapes. And then I started, broad awake and in full possession of my senses, and ran screaming from the place. The phantom shapes, which were becoming gradually materialised from the moonbeams, were those of the three ghostly women to whom I was doomed. I fled, and felt somewhat safer in my own room, where there was no moonlight and where the lamp was burning brightly.

When a couple of hours had passed I heard something stirring in the Count’s room, something like a sharp wail quickly suppressed; and then there was silence, deep, awful silence, which chilled me. With a beating heart, I tried the door; but I was locked in my prison, and could do nothing. I sat down and simply cried.

As I sat I heard a sound in the courtyard without—the agonised cry of a woman. I rushed to the window, and throwing it up, peered out between the bars. There, indeed, was a woman with dishevelled hair, holding her hands over her heart as one distressed with running. She was leaning against a corner of the gateway. When she saw my face at the window she threw herself forward, and shouted in a voice laden with menace:—

“Monster, give me my child!”

She threw herself on her knees, and raising up her hands, cried the same words in tones which wrung my heart. Then she tore her hair and beat her breast, and abandoned herself to all the violences of extravagant emotion. Finally, she threw herself forward, and, though I could not see her, I could hear the beating of her naked hands against the door.

Somewhere high overhead, probably on the tower, I heard the voice of the Count calling in his harsh, metallic whisper. His call seemed to be answered from far and wide by the howling of wolves. Before many minutes had passed a pack of them poured, like a pent-up dam when liberated, through the wide entrance into the courtyard.

There was no cry from the woman, and the howling of the wolves was but short. Before long they streamed away singly, licking their lips.

I could not pity her, for I knew now what had become of her child, and she was better dead.

What shall I do? what can I do? How can I escape from this dreadful thing of night and gloom and fear?

* * * * *

25 June, morning.—No man knows till he has suffered from the night how sweet and how dear to his heart and eye the morning can be. When the sun grew so high this morning that it struck the top of the great gateway opposite my window, the high spot which it touched seemed to me as if the dove from the ark had lighted there. My fear fell from me as if it had been a vaporous garment which dissolved in the warmth. I must take action of some sort whilst the courage of the day is upon me. Last night one of my post-dated letters went to post, the first of that fatal series which is to blot out the very traces of my existence from the earth.

Let me not think of it. Action!

It has always been at night-time that I have been molested or threatened, or in some way in danger or in fear. I have not yet seen the Count in the daylight. Can it be that he sleeps when others wake, that he may be awake whilst they sleep? If I could only get into his room! But there is no possible way. The door is always locked, no way for me.

Yes, there is a way, if one dares to take it. Where his body has gone why may not another body go? I have seen him myself crawl from his window. Why should not I imitate him, and go in by his window? The chances are desperate, but my need is more desperate still. I shall risk it. At the worst it can only be death; and a man’s death is not a calf’s, and the dreaded Hereafter may still be open to me. God help me in my task! Good-bye, Mina, if I fail; good-bye, my faithful friend and second father; good-bye, all, and last of all Mina!

* * * * *

Same day, later.—I have made the effort, and God, helping me, have come safely back to this room. I must put down every detail in order. I went whilst my courage was fresh straight to the window on the south side, and at once got outside on the narrow ledge of stone which runs around the building on this side. The stones are big and roughly cut, and the mortar has by process of time been washed away between them. I took off my boots, and ventured out on the desperate way. I looked down once, so as to make sure that a sudden glimpse of the awful depth would not overcome me, but after that kept my eyes away from it. I knew pretty well the direction and distance of the Count’s window, and made for it as well as I could, having regard to the opportunities available. I did not feel dizzy—I suppose I was too excited—and the time seemed ridiculously short till I found myself standing on the window-sill and trying to raise up the sash. I was filled with agitation, however, when I bent down and slid feet foremost in through the window. Then I looked around for the Count, but, with surprise and gladness, made a discovery. The room was empty! It was barely furnished with odd things, which seemed to have never been used; the furniture was something the same style as that in the south rooms, and was covered with dust. I looked for the key, but it was not in the lock, and I could not find it anywhere. The only thing I found was a great heap of gold in one corner—gold of all kinds, Roman, and British, and Austrian, and Hungarian, and Greek and Turkish money, covered with a film of dust, as though it had lain long in the ground. None of it that I noticed was less than three hundred years old. There were also chains and ornaments, some jewelled, but all of them old and stained.

At one corner of the room was a heavy door. I tried it, for, since I could not find the key of the room or the key of the outer door, which was the main object of my search, I must make further examination, or all my efforts would be in vain. It was open, and led through a stone passage to a circular stairway, which went steeply down. I descended, minding carefully where I went, for the stairs were dark, being only lit by loopholes in the heavy masonry. At the bottom there was a dark, tunnel-like passage, through which came a deathly, sickly odour, the odour of old earth newly turned. As I went through the passage the smell grew closer and heavier. At last I pulled open a heavy door which stood ajar, and found myself in an old, ruined chapel, which had evidently been used as a graveyard. The roof was broken, and in two places were steps leading to vaults, but the ground had recently been dug over, and the earth placed in great wooden boxes, manifestly those which had been brought by the Slovaks. There was nobody about, and I made search for any further outlet, but there was none. Then I went over every inch of the ground, so as not to lose a chance. I went down even into the vaults, where the dim light struggled, although to do so was a dread to my very soul. Into two of these I went, but saw nothing except fragments of old coffins and piles of dust; in the third, however, I made a discovery.

There, in one of the great boxes, of which there were fifty in all, on a pile of newly dug earth, lay the Count! He was either dead or asleep, I could not say which—for the eyes were open and stony, but without the glassiness of death—and the cheeks had the warmth of life through all their pallor; the lips were as red as ever. But there was no sign of movement, no pulse, no breath, no beating of the heart. I bent over him, and tried to find any sign of life, but in vain. He could not have lain there long, for the earthy smell would have passed away in a few hours. By the side of the box was its cover, pierced with holes here and there. I thought he might have the keys on him, but when I went to search I saw the dead eyes, and in them, dead though they were, such a look of hate, though unconscious of me or my presence, that I fled from the place, and leaving the Count’s room by the window, crawled again up the castle wall. Regaining my room, I threw myself panting upon the bed and tried to think....

* * * * *

29 June.—To-day is the date of my last letter, and the Count has taken steps to prove that it was genuine, for again I saw him leave the castle by the same window, and in my clothes. As he went down the wall, lizard fashion, I wished I had a gun or some lethal weapon, that I might destroy him; but I fear that no weapon wrought alone by man’s hand would have any effect on him. I dared not wait to see him return, for I feared to see those weird sisters. I came back to the library, and read there till I fell asleep.

I was awakened by the Count, who looked at me as grimly as a man can look as he said:—

“To-morrow, my friend, we must part. You return to your beautiful England, I to some work which may have such an end that we may never meet. Your letter home has been despatched; to-morrow I shall not be here, but all shall be ready for your journey. In the morning come the Szgany, who have some labours of their own here, and also come some Slovaks. When they have gone, my carriage shall come for you, and shall bear you to the Borgo Pass to meet the diligence from Bukovina to Bistritz. But I am in hopes that I shall see more of you at Castle Dracula.” I suspected him, and determined to test his sincerity. Sincerity! It seems like a profanation of the word to write it in connection with such a monster, so asked him point-blank:—

“Why may I not go to-night?”

“Because, dear sir, my coachman and horses are away on a mission.”

“But I would walk with pleasure. I want to get away at once.” He smiled, such a soft, smooth, diabolical smile that I knew there was some trick behind his smoothness. He said:—

“And your baggage?”

“I do not care about it. I can send for it some other time.”

The Count stood up, and said, with a sweet courtesy which made me rub my eyes, it seemed so real:—

“You English have a saying which is close to my heart, for its spirit is that which rules our boyars: ‘Welcome the coming; speed the parting guest.’ Come with me, my dear young friend. Not an hour shall you wait in my house against your will, though sad am I at your going, and that you so suddenly desire it. Come!” With a stately gravity, he, with the lamp, preceded me down the stairs and along the hall. Suddenly he stopped.

“Hark!”

Close at hand came the howling of many wolves. It was almost as if the sound sprang up at the rising of his hand, just as the music of a great orchestra seems to leap under the bâton of the conductor. After a pause of a moment, he proceeded, in his stately way, to the door, drew back the ponderous bolts, unhooked the heavy chains, and began to draw it open.

To my intense astonishment I saw that it was unlocked. Suspiciously, I looked all round, but could see no key of any kind.

As the door began to open, the howling of the wolves without grew louder and angrier; their red jaws, with champing teeth, and their blunt-clawed feet as they leaped, came in through the opening door. I knew then that to struggle at the moment against the Count was useless. With such allies as these at his command, I could do nothing. But still the door continued slowly to open, and only the Count’s body stood in the gap. Suddenly it struck me that this might be the moment and means of my doom; I was to be given to the wolves, and at my own instigation. There was a diabolical wickedness in the idea great enough for the Count, and as a last chance I cried out:—

“Shut the door; I shall wait till morning!” and covered my face with my hands to hide my tears of bitter disappointment. With one sweep of his powerful arm, the Count threw the door shut, and the great bolts clanged and echoed through the hall as they shot back into their places.

In silence we returned to the library, and after a minute or two I went to my own room. The last I saw of Count Dracula was his kissing his hand to me; with a red light of triumph in his eyes, and with a smile that Judas in hell might be proud of.

When I was in my room and about to lie down, I thought I heard a whispering at my door. I went to it softly and listened. Unless my ears deceived me, I heard the voice of the Count:—

“Back, back, to your own place! Your time is not yet come. Wait! Have patience! To-night is mine. To-morrow night is yours!” There was a low, sweet ripple of laughter, and in a rage I threw open the door, and saw without the three terrible women licking their lips. As I appeared they all joined in a horrible laugh, and ran away.

I came back to my room and threw myself on my knees. It is then so near the end? To-morrow! to-morrow! Lord, help me, and those to whom I am dear!

* * * * *

30 June, morning.—These may be the last words I ever write in this diary. I slept till just before the dawn, and when I woke threw myself on my knees, for I determined that if Death came he should find me ready.

At last I felt that subtle change in the air, and knew that the morning had come. Then came the welcome cock-crow, and I felt that I was safe. With a glad heart, I opened my door and ran down to the hall. I had seen that the door was unlocked, and now escape was before me. With hands that trembled with eagerness, I unhooked the chains and drew back the massive bolts.

But the door would not move. Despair seized me. I pulled, and pulled, at the door, and shook it till, massive as it was, it rattled in its casement. I could see the bolt shot. It had been locked after I left the Count.

Then a wild desire took me to obtain that key at any risk, and I determined then and there to scale the wall again and gain the Count’s room. He might kill me, but death now seemed the happier choice of evils. Without a pause I rushed up to the east window, and scrambled down the wall, as before, into the Count’s room. It was empty, but that was as I expected. I could not see a key anywhere, but the heap of gold remained. I went through the door in the corner and down the winding stair and along the dark passage to the old chapel. I knew now well enough where to find the monster I sought.

The great box was in the same place, close against the wall, but the lid was laid on it, not fastened down, but with the nails ready in their places to be hammered home. I knew I must reach the body for the key, so I raised the lid, and laid it back against the wall; and then I saw something which filled my very soul with horror. There lay the Count, but looking as if his youth had been half renewed, for the white hair and moustache were changed to dark iron-grey; the cheeks were fuller, and the white skin seemed ruby-red underneath; the mouth was redder than ever, for on the lips were gouts of fresh blood, which trickled from the corners of the mouth and ran over the chin and neck. Even the deep, burning eyes seemed set amongst swollen flesh, for the lids and pouches underneath were bloated. It seemed as if the whole awful creature were simply gorged with blood. He lay like a filthy leech, exhausted with his repletion. I shuddered as I bent over to touch him, and every sense in me revolted at the contact; but I had to search, or I was lost. The coming night might see my own body a banquet in a similar way to those horrid three. I felt all over the body, but no sign could I find of the key. Then I stopped and looked at the Count. There was a mocking smile on the bloated face which seemed to drive me mad. This was the being I was helping to transfer to London, where, perhaps, for centuries to come he might, amongst its teeming millions, satiate his lust for blood, and create a new and ever-widening circle of semi-demons to batten on the helpless. The very thought drove me mad. A terrible desire came upon me to rid the world of such a monster. There was no lethal weapon at hand, but I seized a shovel which the workmen had been using to fill the cases, and lifting it high, struck, with the edge downward, at the hateful face. But as I did so the head turned, and the eyes fell full upon me, with all their blaze of basilisk horror. The sight seemed to paralyse me, and the shovel turned in my hand and glanced from the face, merely making a deep gash above the forehead. The shovel fell from my hand across the box, and as I pulled it away the flange of the blade caught the edge of the lid which fell over again, and hid the horrid thing from my sight. The last glimpse I had was of the bloated face, blood-stained and fixed with a grin of malice which would have held its own in the nethermost hell.

I thought and thought what should be my next move, but my brain seemed on fire, and I waited with a despairing feeling growing over me. As I waited I heard in the distance a gipsy song sung by merry voices coming closer, and through their song the rolling of heavy wheels and the cracking of whips; the Szgany and the Slovaks of whom the Count had spoken were coming. With a last look around and at the box which contained the vile body, I ran from the place and gained the Count’s room, determined to rush out at the moment the door should be opened. With strained ears, I listened, and heard downstairs the grinding of the key in the great lock and the falling back of the heavy door. There must have been some other means of entry, or some one had a key for one of the locked doors. Then there came the sound of many feet tramping and dying away in some passage which sent up a clanging echo. I turned to run down again towards the vault, where I might find the new entrance; but at the moment there seemed to come a violent puff of wind, and the door to the winding stair blew to with a shock that set the dust from the lintels flying. When I ran to push it open, I found that it was hopelessly fast. I was again a prisoner, and the net of doom was closing round me more closely.

As I write there is in the passage below a sound of many tramping feet and the crash of weights being set down heavily, doubtless the boxes, with their freight of earth. There is a sound of hammering; it is the box being nailed down. Now I can hear the heavy feet tramping again along the hall, with many other idle feet coming behind them.

The door is shut, and the chains rattle; there is a grinding of the key in the lock; I can hear the key withdraw: then another door opens and shuts; I hear the creaking of lock and bolt.

Hark! in the courtyard and down the rocky way the roll of heavy wheels, the crack of whips, and the chorus of the Szgany as they pass into the distance.

I am alone in the castle with those awful women. Faugh! Mina is a woman, and there is nought in common. They are devils of the Pit!

I shall not remain alone with them; I shall try to scale the castle wall farther than I have yet attempted. I shall take some of the gold with me, lest I want it later. I may find a way from this dreadful place.

And then away for home! away to the quickest and nearest train! away from this cursed spot, from this cursed land, where the devil and his children still walk with earthly feet!

At least God’s mercy is better than that of these monsters, and the precipice is steep and high. At its foot a man may sleep—as a man. Good-bye, all! Mina!$kitap$, 2357) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dracula', 'en', 4, $kitap$Chapter V$kitap$, $kitap$Letter from Miss Mina Murray to Miss Lucy Westenra.

“9 May.

“My dearest Lucy,—

“Forgive my long delay in writing, but I have been simply overwhelmed with work. The life of an assistant schoolmistress is sometimes trying. I am longing to be with you, and by the sea, where we can talk together freely and build our castles in the air. I have been working very hard lately, because I want to keep up with Jonathan’s studies, and I have been practising shorthand very assiduously. When we are married I shall be able to be useful to Jonathan, and if I can stenograph well enough I can take down what he wants to say in this way and write it out for him on the typewriter, at which also I am practising very hard. He and I sometimes write letters in shorthand, and he is keeping a stenographic journal of his travels abroad. When I am with you I shall keep a diary in the same way. I don’t mean one of those two-pages-to-the-week-with-Sunday-squeezed-in-a-corner diaries, but a sort of journal which I can write in whenever I feel inclined. I do not suppose there will be much of interest to other people; but it is not intended for them. I may show it to Jonathan some day if there is in it anything worth sharing, but it is really an exercise book. I shall try to do what I see lady journalists do: interviewing and writing descriptions and trying to remember conversations. I am told that, with a little practice, one can remember all that goes on or that one hears said during a day. However, we shall see. I will tell you of my little plans when we meet. I have just had a few hurried lines from Jonathan from Transylvania. He is well, and will be returning in about a week. I am longing to hear all his news. It must be so nice to see strange countries. I wonder if we—I mean Jonathan and I—shall ever see them together. There is the ten o’clock bell ringing. Good-bye.

“Your loving

“MINA.

“Tell me all the news when you write. You have not told me anything for a long time. I hear rumours, and especially of a tall, handsome, curly-haired man???”

Letter, Lucy Westenra to Mina Murray.

“17, Chatham Street,

“Wednesday.

“My dearest Mina,—

“I must say you tax me very unfairly with being a bad correspondent. I wrote to you twice since we parted, and your last letter was only your second. Besides, I have nothing to tell you. There is really nothing to interest you. Town is very pleasant just now, and we go a good deal to picture-galleries and for walks and rides in the park. As to the tall, curly-haired man, I suppose it was the one who was with me at the last Pop. Some one has evidently been telling tales. That was Mr. Holmwood. He often comes to see us, and he and mamma get on very well together; they have so many things to talk about in common. We met some time ago a man that would just do for you, if you were not already engaged to Jonathan. He is an excellent parti, being handsome, well off, and of good birth. He is a doctor and really clever. Just fancy! He is only nine-and-twenty, and he has an immense lunatic asylum all under his own care. Mr. Holmwood introduced him to me, and he called here to see us, and often comes now. I think he is one of the most resolute men I ever saw, and yet the most calm. He seems absolutely imperturbable. I can fancy what a wonderful power he must have over his patients. He has a curious habit of looking one straight in the face, as if trying to read one’s thoughts. He tries this on very much with me, but I flatter myself he has got a tough nut to crack. I know that from my glass. Do you ever try to read your own face? I do, and I can tell you it is not a bad study, and gives you more trouble than you can well fancy if you have never tried it. He says that I afford him a curious psychological study, and I humbly think I do. I do not, as you know, take sufficient interest in dress to be able to describe the new fashions. Dress is a bore. That is slang again, but never mind; Arthur says that every day. There, it is all out. Mina, we have told all our secrets to each other since we were children; we have slept together and eaten together, and laughed and cried together; and now, though I have spoken, I would like to speak more. Oh, Mina, couldn’t you guess? I love him. I am blushing as I write, for although I think he loves me, he has not told me so in words. But oh, Mina, I love him; I love him; I love him! There, that does me good. I wish I were with you, dear, sitting by the fire undressing, as we used to sit; and I would try to tell you what I feel. I do not know how I am writing this even to you. I am afraid to stop, or I should tear up the letter, and I don’t want to stop, for I do so want to tell you all. Let me hear from you at once, and tell me all that you think about it. Mina, I must stop. Good-night. Bless me in your prayers; and, Mina, pray for my happiness.

“LUCY.

“P.S.—I need not tell you this is a secret. Good-night again.

“L.”

Letter, Lucy Westenra to Mina Murray.

“24 May.

“My dearest Mina,—

“Thanks, and thanks, and thanks again for your sweet letter. It was so nice to be able to tell you and to have your sympathy.

“My dear, it never rains but it pours. How true the old proverbs are. Here am I, who shall be twenty in September, and yet I never had a proposal till to-day, not a real proposal, and to-day I have had three. Just fancy! THREE proposals in one day! Isn’t it awful! I feel sorry, really and truly sorry, for two of the poor fellows. Oh, Mina, I am so happy that I don’t know what to do with myself. And three proposals! But, for goodness’ sake, don’t tell any of the girls, or they would be getting all sorts of extravagant ideas and imagining themselves injured and slighted if in their very first day at home they did not get six at least. Some girls are so vain! You and I, Mina dear, who are engaged and are going to settle down soon soberly into old married women, can despise vanity. Well, I must tell you about the three, but you must keep it a secret, dear, from every one, except, of course, Jonathan. You will tell him, because I would, if I were in your place, certainly tell Arthur. A woman ought to tell her husband everything—don’t you think so, dear?—and I must be fair. Men like women, certainly their wives, to be quite as fair as they are; and women, I am afraid, are not always quite as fair as they should be. Well, my dear, number One came just before lunch. I told you of him, Dr. John Seward, the lunatic-asylum man, with the strong jaw and the good forehead. He was very cool outwardly, but was nervous all the same. He had evidently been schooling himself as to all sorts of little things, and remembered them; but he almost managed to sit down on his silk hat, which men don’t generally do when they are cool, and then when he wanted to appear at ease he kept playing with a lancet in a way that made me nearly scream. He spoke to me, Mina, very straightforwardly. He told me how dear I was to him, though he had known me so little, and what his life would be with me to help and cheer him. He was going to tell me how unhappy he would be if I did not care for him, but when he saw me cry he said that he was a brute and would not add to my present trouble. Then he broke off and asked if I could love him in time; and when I shook my head his hands trembled, and then with some hesitation he asked me if I cared already for any one else. He put it very nicely, saying that he did not want to wring my confidence from me, but only to know, because if a woman’s heart was free a man might have hope. And then, Mina, I felt a sort of duty to tell him that there was some one. I only told him that much, and then he stood up, and he looked very strong and very grave as he took both my hands in his and said he hoped I would be happy, and that if I ever wanted a friend I must count him one of my best. Oh, Mina dear, I can’t help crying: and you must excuse this letter being all blotted. Being proposed to is all very nice and all that sort of thing, but it isn’t at all a happy thing when you have to see a poor fellow, whom you know loves you honestly, going away and looking all broken-hearted, and to know that, no matter what he may say at the moment, you are passing quite out of his life. My dear, I must stop here at present, I feel so miserable, though I am so happy.

“Evening.

“Arthur has just gone, and I feel in better spirits than when I left off, so I can go on telling you about the day. Well, my dear, number Two came after lunch. He is such a nice fellow, an American from Texas, and he looks so young and so fresh that it seems almost impossible that he has been to so many places and has had such adventures. I sympathise with poor Desdemona when she had such a dangerous stream poured in her ear, even by a black man. I suppose that we women are such cowards that we think a man will save us from fears, and we marry him. I know now what I would do if I were a man and wanted to make a girl love me. No, I don’t, for there was Mr. Morris telling us his stories, and Arthur never told any, and yet—— My dear, I am somewhat previous. Mr. Quincey P. Morris found me alone. It seems that a man always does find a girl alone. No, he doesn’t, for Arthur tried twice to make a chance, and I helping him all I could; I am not ashamed to say it now. I must tell you beforehand that Mr. Morris doesn’t always speak slang—that is to say, he never does so to strangers or before them, for he is really well educated and has exquisite manners—but he found out that it amused me to hear him talk American slang, and whenever I was present, and there was no one to be shocked, he said such funny things. I am afraid, my dear, he has to invent it all, for it fits exactly into whatever else he has to say. But this is a way slang has. I do not know myself if I shall ever speak slang; I do not know if Arthur likes it, as I have never heard him use any as yet. Well, Mr. Morris sat down beside me and looked as happy and jolly as he could, but I could see all the same that he was very nervous. He took my hand in his, and said ever so sweetly:—

“‘Miss Lucy, I know I ain’t good enough to regulate the fixin’s of your little shoes, but I guess if you wait till you find a man that is you will go join them seven young women with the lamps when you quit. Won’t you just hitch up alongside of me and let us go down the long road together, driving in double harness?’

“Well, he did look so good-humoured and so jolly that it didn’t seem half so hard to refuse him as it did poor Dr. Seward; so I said, as lightly as I could, that I did not know anything of hitching, and that I wasn’t broken to harness at all yet. Then he said that he had spoken in a light manner, and he hoped that if he had made a mistake in doing so on so grave, so momentous, an occasion for him, I would forgive him. He really did look serious when he was saying it, and I couldn’t help feeling a bit serious too—I know, Mina, you will think me a horrid flirt—though I couldn’t help feeling a sort of exultation that he was number two in one day. And then, my dear, before I could say a word he began pouring out a perfect torrent of love-making, laying his very heart and soul at my feet. He looked so earnest over it that I shall never again think that a man must be playful always, and never earnest, because he is merry at times. I suppose he saw something in my face which checked him, for he suddenly stopped, and said with a sort of manly fervour that I could have loved him for if I had been free:—

“‘Lucy, you are an honest-hearted girl, I know. I should not be here speaking to you as I am now if I did not believe you clean grit, right through to the very depths of your soul. Tell me, like one good fellow to another, is there any one else that you care for? And if there is I’ll never trouble you a hair’s breadth again, but will be, if you will let me, a very faithful friend.’

“My dear Mina, why are men so noble when we women are so little worthy of them? Here was I almost making fun of this great-hearted, true gentleman. I burst into tears—I am afraid, my dear, you will think this a very sloppy letter in more ways than one—and I really felt very badly. Why can’t they let a girl marry three men, or as many as want her, and save all this trouble? But this is heresy, and I must not say it. I am glad to say that, though I was crying, I was able to look into Mr. Morris’s brave eyes, and I told him out straight:—

“‘Yes, there is some one I love, though he has not told me yet that he even loves me.’ I was right to speak to him so frankly, for quite a light came into his face, and he put out both his hands and took mine—I think I put them into his—and said in a hearty way:—

“‘That’s my brave girl. It’s better worth being late for a chance of winning you than being in time for any other girl in the world. Don’t cry, my dear. If it’s for me, I’m a hard nut to crack; and I take it standing up. If that other fellow doesn’t know his happiness, well, he’d better look for it soon, or he’ll have to deal with me. Little girl, your honesty and pluck have made me a friend, and that’s rarer than a lover; it’s more unselfish anyhow. My dear, I’m going to have a pretty lonely walk between this and Kingdom Come. Won’t you give me one kiss? It’ll be something to keep off the darkness now and then. You can, you know, if you like, for that other good fellow—he must be a good fellow, my dear, and a fine fellow, or you could not love him—hasn’t spoken yet.’ That quite won me, Mina, for it was brave and sweet of him, and noble, too, to a rival—wasn’t it?—and he so sad; so I leant over and kissed him. He stood up with my two hands in his, and as he looked down into my face—I am afraid I was blushing very much—he said:—

“‘Little girl, I hold your hand, and you’ve kissed me, and if these things don’t make us friends nothing ever will. Thank you for your sweet honesty to me, and good-bye.’ He wrung my hand, and taking up his hat, went straight out of the room without looking back, without a tear or a quiver or a pause; and I am crying like a baby. Oh, why must a man like that be made unhappy when there are lots of girls about who would worship the very ground he trod on? I know I would if I were free—only I don’t want to be free. My dear, this quite upset me, and I feel I cannot write of happiness just at once, after telling you of it; and I don’t wish to tell of the number three until it can be all happy.

“Ever your loving

“LUCY.

“P.S.—Oh, about number Three—I needn’t tell you of number Three, need I? Besides, it was all so confused; it seemed only a moment from his coming into the room till both his arms were round me, and he was kissing me. I am very, very happy, and I don’t know what I have done to deserve it. I must only try in the future to show that I am not ungrateful to God for all His goodness to me in sending to me such a lover, such a husband, and such a friend.

“Good-bye.”

Dr. Seward’s Diary.

(Kept in phonograph)

25 May.—Ebb tide in appetite to-day. Cannot eat, cannot rest, so diary instead. Since my rebuff of yesterday I have a sort of empty feeling; nothing in the world seems of sufficient importance to be worth the doing.... As I knew that the only cure for this sort of thing was work, I went down amongst the patients. I picked out one who has afforded me a study of much interest. He is so quaint that I am determined to understand him as well as I can. To-day I seemed to get nearer than ever before to the heart of his mystery.

I questioned him more fully than I had ever done, with a view to making myself master of the facts of his hallucination. In my manner of doing it there was, I now see, something of cruelty. I seemed to wish to keep him to the point of his madness—a thing which I avoid with the patients as I would the mouth of hell.

(Mem., under what circumstances would I not avoid the pit of hell?) Omnia Romæ venalia sunt. Hell has its price! verb. sap. If there be anything behind this instinct it will be valuable to trace it afterwards accurately, so I had better commence to do so, therefore—

R. M. Renfield, ætat 59.—Sanguine temperament; great physical strength; morbidly excitable; periods of gloom, ending in some fixed idea which I cannot make out. I presume that the sanguine temperament itself and the disturbing influence end in a mentally-accomplished finish; a possibly dangerous man, probably dangerous if unselfish. In selfish men caution is as secure an armour for their foes as for themselves. What I think of on this point is, when self is the fixed point the centripetal force is balanced with the centrifugal; when duty, a cause, etc., is the fixed point, the latter force is paramount, and only accident or a series of accidents can balance it.

Letter, Quincey P. Morris to Hon. Arthur Holmwood.

“25 May.

“My dear Art,—

“We’ve told yarns by the camp-fire in the prairies; and dressed one another’s wounds after trying a landing at the Marquesas; and drunk healths on the shore of Titicaca. There are more yarns to be told, and other wounds to be healed, and another health to be drunk. Won’t you let this be at my camp-fire to-morrow night? I have no hesitation in asking you, as I know a certain lady is engaged to a certain dinner-party, and that you are free. There will only be one other, our old pal at the Korea, Jack Seward. He’s coming, too, and we both want to mingle our weeps over the wine-cup, and to drink a health with all our hearts to the happiest man in all the wide world, who has won the noblest heart that God has made and the best worth winning. We promise you a hearty welcome, and a loving greeting, and a health as true as your own right hand. We shall both swear to leave you at home if you drink too deep to a certain pair of eyes. Come!

“Yours, as ever and always,

“QUINCEY P. MORRIS.”

Telegram from Arthur Holmwood to Quincey P. Morris.

“26 May.

“Count me in every time. I bear messages which will make both your ears tingle.

“ART.”$kitap$, 1418) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dracula', 'en', 5, $kitap$Chapter VI$kitap$, $kitap$MINA MURRAY’S JOURNAL

24 July. Whitby.—Lucy met me at the station, looking sweeter and lovelier than ever, and we drove up to the house at the Crescent in which they have rooms. This is a lovely place. The little river, the Esk, runs through a deep valley, which broadens out as it comes near the harbour. A great viaduct runs across, with high piers, through which the view seems somehow further away than it really is. The valley is beautifully green, and it is so steep that when you are on the high land on either side you look right across it, unless you are near enough to see down. The houses of the old town—the side away from us—are all red-roofed, and seem piled up one over the other anyhow, like the pictures we see of Nuremberg. Right over the town is the ruin of Whitby Abbey, which was sacked by the Danes, and which is the scene of part of “Marmion,” where the girl was built up in the wall. It is a most noble ruin, of immense size, and full of beautiful and romantic bits; there is a legend that a white lady is seen in one of the windows. Between it and the town there is another church, the parish one, round which is a big graveyard, all full of tombstones. This is to my mind the nicest spot in Whitby, for it lies right over the town, and has a full view of the harbour and all up the bay to where the headland called Kettleness stretches out into the sea. It descends so steeply over the harbour that part of the bank has fallen away, and some of the graves have been destroyed. In one place part of the stonework of the graves stretches out over the sandy pathway far below. There are walks, with seats beside them, through the churchyard; and people go and sit there all day long looking at the beautiful view and enjoying the breeze. I shall come and sit here very often myself and work. Indeed, I am writing now, with my book on my knee, and listening to the talk of three old men who are sitting beside me. They seem to do nothing all day but sit up here and talk.

The harbour lies below me, with, on the far side, one long granite wall stretching out into the sea, with a curve outwards at the end of it, in the middle of which is a lighthouse. A heavy sea-wall runs along outside of it. On the near side, the sea-wall makes an elbow crooked inversely, and its end too has a lighthouse. Between the two piers there is a narrow opening into the harbour, which then suddenly widens.

It is nice at high water; but when the tide is out it shoals away to nothing, and there is merely the stream of the Esk, running between banks of sand, with rocks here and there. Outside the harbour on this side there rises for about half a mile a great reef, the sharp edge of which runs straight out from behind the south lighthouse. At the end of it is a buoy with a bell, which swings in bad weather, and sends in a mournful sound on the wind. They have a legend here that when a ship is lost bells are heard out at sea. I must ask the old man about this; he is coming this way....

He is a funny old man. He must be awfully old, for his face is all gnarled and twisted like the bark of a tree. He tells me that he is nearly a hundred, and that he was a sailor in the Greenland fishing fleet when Waterloo was fought. He is, I am afraid, a very sceptical person, for when I asked him about the bells at sea and the White Lady at the abbey he said very brusquely:—

“I wouldn’t fash masel’ about them, miss. Them things be all wore out. Mind, I don’t say that they never was, but I do say that they wasn’t in my time. They be all very well for comers and trippers, an’ the like, but not for a nice young lady like you. Them feet-folks from York and Leeds that be always eatin’ cured herrin’s an’ drinkin’ tea an’ lookin’ out to buy cheap jet would creed aught. I wonder masel’ who’d be bothered tellin’ lies to them—even the newspapers, which is full of fool-talk.” I thought he would be a good person to learn interesting things from, so I asked him if he would mind telling me something about the whale-fishing in the old days. He was just settling himself to begin when the clock struck six, whereupon he laboured to get up, and said:—

“I must gang ageeanwards home now, miss. My grand-daughter doesn’t like to be kept waitin’ when the tea is ready, for it takes me time to crammle aboon the grees, for there be a many of ’em; an’, miss, I lack belly-timber sairly by the clock.”

He hobbled away, and I could see him hurrying, as well as he could, down the steps. The steps are a great feature on the place. They lead from the town up to the church, there are hundreds of them—I do not know how many—and they wind up in a delicate curve; the slope is so gentle that a horse could easily walk up and down them. I think they must originally have had something to do with the abbey. I shall go home too. Lucy went out visiting with her mother, and as they were only duty calls, I did not go. They will be home by this.

* * * * *

1 August.—I came up here an hour ago with Lucy, and we had a most interesting talk with my old friend and the two others who always come and join him. He is evidently the Sir Oracle of them, and I should think must have been in his time a most dictatorial person. He will not admit anything, and downfaces everybody. If he can’t out-argue them he bullies them, and then takes their silence for agreement with his views. Lucy was looking sweetly pretty in her white lawn frock; she has got a beautiful colour since she has been here. I noticed that the old men did not lose any time in coming up and sitting near her when we sat down. She is so sweet with old people; I think they all fell in love with her on the spot. Even my old man succumbed and did not contradict her, but gave me double share instead. I got him on the subject of the legends, and he went off at once into a sort of sermon. I must try to remember it and put it down:—

“It be all fool-talk, lock, stock, and barrel; that’s what it be, an’ nowt else. These bans an’ wafts an’ boh-ghosts an’ barguests an’ bogles an’ all anent them is only fit to set bairns an’ dizzy women a-belderin’. They be nowt but air-blebs. They, an’ all grims an’ signs an’ warnin’s, be all invented by parsons an’ illsome beuk-bodies an’ railway touters to skeer an’ scunner hafflin’s, an’ to get folks to do somethin’ that they don’t other incline to. It makes me ireful to think o’ them. Why, it’s them that, not content with printin’ lies on paper an’ preachin’ them out of pulpits, does want to be cuttin’ them on the tombstones. Look here all around you in what airt ye will; all them steans, holdin’ up their heads as well as they can out of their pride, is acant—simply tumblin’ down with the weight o’ the lies wrote on them, ‘Here lies the body’ or ‘Sacred to the memory’ wrote on all of them, an’ yet in nigh half of them there bean’t no bodies at all; an’ the memories of them bean’t cared a pinch of snuff about, much less sacred. Lies all of them, nothin’ but lies of one kind or another! My gog, but it’ll be a quare scowderment at the Day of Judgment when they come tumblin’ up in their death-sarks, all jouped together an’ tryin’ to drag their tombsteans with them to prove how good they was; some of them trimmlin’ and ditherin’, with their hands that dozzened an’ slippy from lyin’ in the sea that they can’t even keep their grup o’ them.”

I could see from the old fellow’s self-satisfied air and the way in which he looked round for the approval of his cronies that he was “showing off,” so I put in a word to keep him going:—

“Oh, Mr. Swales, you can’t be serious. Surely these tombstones are not all wrong?”

“Yabblins! There may be a poorish few not wrong, savin’ where they make out the people too good; for there be folk that do think a balm-bowl be like the sea, if only it be their own. The whole thing be only lies. Now look you here; you come here a stranger, an’ you see this kirk-garth.” I nodded, for I thought it better to assent, though I did not quite understand his dialect. I knew it had something to do with the church. He went on: “And you consate that all these steans be aboon folk that be happed here, snod an’ snog?” I assented again. “Then that be just where the lie comes in. Why, there be scores of these lay-beds that be toom as old Dun’s ’bacca-box on Friday night.” He nudged one of his companions, and they all laughed. “And my gog! how could they be otherwise? Look at that one, the aftest abaft the bier-bank: read it!” I went over and read:—

“Edward Spencelagh, master mariner, murdered by pirates off the coast of Andres, April, 1854, æt. 30.” When I came back Mr. Swales went on:—

“Who brought him home, I wonder, to hap him here? Murdered off the coast of Andres! an’ you consated his body lay under! Why, I could name ye a dozen whose bones lie in the Greenland seas above”—he pointed northwards—“or where the currents may have drifted them. There be the steans around ye. Ye can, with your young eyes, read the small-print of the lies from here. This Braithwaite Lowrey—I knew his father, lost in the Lively off Greenland in ’20; or Andrew Woodhouse, drowned in the same seas in 1777; or John Paxton, drowned off Cape Farewell a year later; or old John Rawlings, whose grandfather sailed with me, drowned in the Gulf of Finland in ’50. Do ye think that all these men will have to make a rush to Whitby when the trumpet sounds? I have me antherums aboot it! I tell ye that when they got here they’d be jommlin’ an’ jostlin’ one another that way that it ’ud be like a fight up on the ice in the old days, when we’d be at one another from daylight to dark, an’ tryin’ to tie up our cuts by the light of the aurora borealis.” This was evidently local pleasantry, for the old man cackled over it, and his cronies joined in with gusto.

“But,” I said, “surely you are not quite correct, for you start on the assumption that all the poor people, or their spirits, will have to take their tombstones with them on the Day of Judgment. Do you think that will be really necessary?”

“Well, what else be they tombstones for? Answer me that, miss!”

“To please their relatives, I suppose.”

“To please their relatives, you suppose!” This he said with intense scorn. “How will it pleasure their relatives to know that lies is wrote over them, and that everybody in the place knows that they be lies?” He pointed to a stone at our feet which had been laid down as a slab, on which the seat was rested, close to the edge of the cliff. “Read the lies on that thruff-stean,” he said. The letters were upside down to me from where I sat, but Lucy was more opposite to them, so she leant over and read:—

“Sacred to the memory of George Canon, who died, in the hope of a glorious resurrection, on July, 29, 1873, falling from the rocks at Kettleness. This tomb was erected by his sorrowing mother to her dearly beloved son. ‘He was the only son of his mother, and she was a widow.’ Really, Mr. Swales, I don’t see anything very funny in that!” She spoke her comment very gravely and somewhat severely.

“Ye don’t see aught funny! Ha! ha! But that’s because ye don’t gawm the sorrowin’ mother was a hell-cat that hated him because he was acrewk’d—a regular lamiter he was—an’ he hated her so that he committed suicide in order that she mightn’t get an insurance she put on his life. He blew nigh the top of his head off with an old musket that they had for scarin’ the crows with. ’Twarn’t for crows then, for it brought the clegs and the dowps to him. That’s the way he fell off the rocks. And, as to hopes of a glorious resurrection, I’ve often heard him say masel’ that he hoped he’d go to hell, for his mother was so pious that she’d be sure to go to heaven, an’ he didn’t want to addle where she was. Now isn’t that stean at any rate”—he hammered it with his stick as he spoke—“a pack of lies? and won’t it make Gabriel keckle when Geordie comes pantin’ up the grees with the tombstean balanced on his hump, and asks it to be took as evidence!”

I did not know what to say, but Lucy turned the conversation as she said, rising up:—

“Oh, why did you tell us of this? It is my favourite seat, and I cannot leave it; and now I find I must go on sitting over the grave of a suicide.”

“That won’t harm ye, my pretty; an’ it may make poor Geordie gladsome to have so trim a lass sittin’ on his lap. That won’t hurt ye. Why, I’ve sat here off an’ on for nigh twenty years past, an’ it hasn’t done me no harm. Don’t ye fash about them as lies under ye, or that doesn’ lie there either! It’ll be time for ye to be getting scart when ye see the tombsteans all run away with, and the place as bare as a stubble-field. There’s the clock, an’ I must gang. My service to ye, ladies!” And off he hobbled.

Lucy and I sat awhile, and it was all so beautiful before us that we took hands as we sat; and she told me all over again about Arthur and their coming marriage. That made me just a little heart-sick, for I haven’t heard from Jonathan for a whole month.

* * * * *

The same day. I came up here alone, for I am very sad. There was no letter for me. I hope there cannot be anything the matter with Jonathan. The clock has just struck nine. I see the lights scattered all over the town, sometimes in rows where the streets are, and sometimes singly; they run right up the Esk and die away in the curve of the valley. To my left the view is cut off by a black line of roof of the old house next the abbey. The sheep and lambs are bleating in the fields away behind me, and there is a clatter of a donkey’s hoofs up the paved road below. The band on the pier is playing a harsh waltz in good time, and further along the quay there is a Salvation Army meeting in a back street. Neither of the bands hears the other, but up here I hear and see them both. I wonder where Jonathan is and if he is thinking of me! I wish he were here.

Dr. Seward’s Diary.

5 June.—The case of Renfield grows more interesting the more I get to understand the man. He has certain qualities very largely developed; selfishness, secrecy, and purpose. I wish I could get at what is the object of the latter. He seems to have some settled scheme of his own, but what it is I do not yet know. His redeeming quality is a love of animals, though, indeed, he has such curious turns in it that I sometimes imagine he is only abnormally cruel. His pets are of odd sorts. Just now his hobby is catching flies. He has at present such a quantity that I have had myself to expostulate. To my astonishment, he did not break out into a fury, as I expected, but took the matter in simple seriousness. He thought for a moment, and then said: “May I have three days? I shall clear them away.” Of course, I said that would do. I must watch him.

* * * * *

18 June.—He has turned his mind now to spiders, and has got several very big fellows in a box. He keeps feeding them with his flies, and the number of the latter is becoming sensibly diminished, although he has used half his food in attracting more flies from outside to his room.

* * * * *

1 July.—His spiders are now becoming as great a nuisance as his flies, and to-day I told him that he must get rid of them. He looked very sad at this, so I said that he must clear out some of them, at all events. He cheerfully acquiesced in this, and I gave him the same time as before for reduction. He disgusted me much while with him, for when a horrid blow-fly, bloated with some carrion food, buzzed into the room, he caught it, held it exultantly for a few moments between his finger and thumb, and, before I knew what he was going to do, put it in his mouth and ate it. I scolded him for it, but he argued quietly that it was very good and very wholesome; that it was life, strong life, and gave life to him. This gave me an idea, or the rudiment of one. I must watch how he gets rid of his spiders. He has evidently some deep problem in his mind, for he keeps a little note-book in which he is always jotting down something. Whole pages of it are filled with masses of figures, generally single numbers added up in batches, and then the totals added in batches again, as though he were “focussing” some account, as the auditors put it.

* * * * *

8 July.—There is a method in his madness, and the rudimentary idea in my mind is growing. It will be a whole idea soon, and then, oh, unconscious cerebration! you will have to give the wall to your conscious brother. I kept away from my friend for a few days, so that I might notice if there were any change. Things remain as they were except that he has parted with some of his pets and got a new one. He has managed to get a sparrow, and has already partially tamed it. His means of taming is simple, for already the spiders have diminished. Those that do remain, however, are well fed, for he still brings in the flies by tempting them with his food.

* * * * *

19 July.—We are progressing. My friend has now a whole colony of sparrows, and his flies and spiders are almost obliterated. When I came in he ran to me and said he wanted to ask me a great favour—a very, very great favour; and as he spoke he fawned on me like a dog. I asked him what it was, and he said, with a sort of rapture in his voice and bearing:—

“A kitten, a nice little, sleek playful kitten, that I can play with, and teach, and feed—and feed—and feed!” I was not unprepared for this request, for I had noticed how his pets went on increasing in size and vivacity, but I did not care that his pretty family of tame sparrows should be wiped out in the same manner as the flies and the spiders; so I said I would see about it, and asked him if he would not rather have a cat than a kitten. His eagerness betrayed him as he answered:—

“Oh, yes, I would like a cat! I only asked for a kitten lest you should refuse me a cat. No one would refuse me a kitten, would they?” I shook my head, and said that at present I feared it would not be possible, but that I would see about it. His face fell, and I could see a warning of danger in it, for there was a sudden fierce, sidelong look which meant killing. The man is an undeveloped homicidal maniac. I shall test him with his present craving and see how it will work out; then I shall know more.

* * * * *

10 p. m.—I have visited him again and found him sitting in a corner brooding. When I came in he threw himself on his knees before me and implored me to let him have a cat; that his salvation depended upon it. I was firm, however, and told him that he could not have it, whereupon he went without a word, and sat down, gnawing his fingers, in the corner where I had found him. I shall see him in the morning early.

* * * * *

20 July.—Visited Renfield very early, before the attendant went his rounds. Found him up and humming a tune. He was spreading out his sugar, which he had saved, in the window, and was manifestly beginning his fly-catching again; and beginning it cheerfully and with a good grace. I looked around for his birds, and not seeing them, asked him where they were. He replied, without turning round, that they had all flown away. There were a few feathers about the room and on his pillow a drop of blood. I said nothing, but went and told the keeper to report to me if there were anything odd about him during the day.

* * * * *

11 a. m.—The attendant has just been to me to say that Renfield has been very sick and has disgorged a whole lot of feathers. “My belief is, doctor,” he said, “that he has eaten his birds, and that he just took and ate them raw!”

* * * * *

11 p. m.—I gave Renfield a strong opiate to-night, enough to make even him sleep, and took away his pocket-book to look at it. The thought that has been buzzing about my brain lately is complete, and the theory proved. My homicidal maniac is of a peculiar kind. I shall have to invent a new classification for him, and call him a zoöphagous (life-eating) maniac; what he desires is to absorb as many lives as he can, and he has laid himself out to achieve it in a cumulative way. He gave many flies to one spider and many spiders to one bird, and then wanted a cat to eat the many birds. What would have been his later steps? It would almost be worth while to complete the experiment. It might be done if there were only a sufficient cause. Men sneered at vivisection, and yet look at its results to-day! Why not advance science in its most difficult and vital aspect—the knowledge of the brain? Had I even the secret of one such mind—did I hold the key to the fancy of even one lunatic—I might advance my own branch of science to a pitch compared with which Burdon-Sanderson’s physiology or Ferrier’s brain-knowledge would be as nothing. If only there were a sufficient cause! I must not think too much of this, or I may be tempted; a good cause might turn the scale with me, for may not I too be of an exceptional brain, congenitally?

How well the man reasoned; lunatics always do within their own scope. I wonder at how many lives he values a man, or if at only one. He has closed the account most accurately, and to-day begun a new record. How many of us begin a new record with each day of our lives?

To me it seems only yesterday that my whole life ended with my new hope, and that truly I began a new record. So it will be until the Great Recorder sums me up and closes my ledger account with a balance to profit or loss. Oh, Lucy, Lucy, I cannot be angry with you, nor can I be angry with my friend whose happiness is yours; but I must only wait on hopeless and work. Work! work!

If I only could have as strong a cause as my poor mad friend there—a good, unselfish cause to make me work—that would be indeed happiness.

Mina Murray’s Journal.

26 July.—I am anxious, and it soothes me to express myself here; it is like whispering to one’s self and listening at the same time. And there is also something about the shorthand symbols that makes it different from writing. I am unhappy about Lucy and about Jonathan. I had not heard from Jonathan for some time, and was very concerned; but yesterday dear Mr. Hawkins, who is always so kind, sent me a letter from him. I had written asking him if he had heard, and he said the enclosed had just been received. It is only a line dated from Castle Dracula, and says that he is just starting for home. That is not like Jonathan; I do not understand it, and it makes me uneasy. Then, too, Lucy, although she is so well, has lately taken to her old habit of walking in her sleep. Her mother has spoken to me about it, and we have decided that I am to lock the door of our room every night. Mrs. Westenra has got an idea that sleep-walkers always go out on roofs of houses and along the edges of cliffs and then get suddenly wakened and fall over with a despairing cry that echoes all over the place. Poor dear, she is naturally anxious about Lucy, and she tells me that her husband, Lucy’s father, had the same habit; that he would get up in the night and dress himself and go out, if he were not stopped. Lucy is to be married in the autumn, and she is already planning out her dresses and how her house is to be arranged. I sympathise with her, for I do the same, only Jonathan and I will start in life in a very simple way, and shall have to try to make both ends meet. Mr. Holmwood—he is the Hon. Arthur Holmwood, only son of Lord Godalming—is coming up here very shortly—as soon as he can leave town, for his father is not very well, and I think dear Lucy is counting the moments till he comes. She wants to take him up to the seat on the churchyard cliff and show him the beauty of Whitby. I daresay it is the waiting which disturbs her; she will be all right when he arrives.

* * * * *

27 July.—No news from Jonathan. I am getting quite uneasy about him, though why I should I do not know; but I do wish that he would write, if it were only a single line. Lucy walks more than ever, and each night I am awakened by her moving about the room. Fortunately, the weather is so hot that she cannot get cold; but still the anxiety and the perpetually being wakened is beginning to tell on me, and I am getting nervous and wakeful myself. Thank God, Lucy’s health keeps up. Mr. Holmwood has been suddenly called to Ring to see his father, who has been taken seriously ill. Lucy frets at the postponement of seeing him, but it does not touch her looks; she is a trifle stouter, and her cheeks are a lovely rose-pink. She has lost that anæmic look which she had. I pray it will all last.

* * * * *

3 August.—Another week gone, and no news from Jonathan, not even to Mr. Hawkins, from whom I have heard. Oh, I do hope he is not ill. He surely would have written. I look at that last letter of his, but somehow it does not satisfy me. It does not read like him, and yet it is his writing. There is no mistake of that. Lucy has not walked much in her sleep the last week, but there is an odd concentration about her which I do not understand; even in her sleep she seems to be watching me. She tries the door, and finding it locked, goes about the room searching for the key.

6 August.—Another three days, and no news. This suspense is getting dreadful. If I only knew where to write to or where to go to, I should feel easier; but no one has heard a word of Jonathan since that last letter. I must only pray to God for patience. Lucy is more excitable than ever, but is otherwise well. Last night was very threatening, and the fishermen say that we are in for a storm. I must try to watch it and learn the weather signs. To-day is a grey day, and the sun as I write is hidden in thick clouds, high over Kettleness. Everything is grey—except the green grass, which seems like emerald amongst it; grey earthy rock; grey clouds, tinged with the sunburst at the far edge, hang over the grey sea, into which the sand-points stretch like grey fingers. The sea is tumbling in over the shallows and the sandy flats with a roar, muffled in the sea-mists drifting inland. The horizon is lost in a grey mist. All is vastness; the clouds are piled up like giant rocks, and there is a “brool” over the sea that sounds like some presage of doom. Dark figures are on the beach here and there, sometimes half shrouded in the mist, and seem “men like trees walking.” The fishing-boats are racing for home, and rise and dip in the ground swell as they sweep into the harbour, bending to the scuppers. Here comes old Mr. Swales. He is making straight for me, and I can see, by the way he lifts his hat, that he wants to talk....

I have been quite touched by the change in the poor old man. When he sat down beside me, he said in a very gentle way:—

“I want to say something to you, miss.” I could see he was not at ease, so I took his poor old wrinkled hand in mine and asked him to speak fully; so he said, leaving his hand in mine:—

“I’m afraid, my deary, that I must have shocked you by all the wicked things I’ve been sayin’ about the dead, and such like, for weeks past; but I didn’t mean them, and I want ye to remember that when I’m gone. We aud folks that be daffled, and with one foot abaft the krok-hooal, don’t altogether like to think of it, and we don’t want to feel scart of it; an’ that’s why I’ve took to makin’ light of it, so that I’d cheer up my own heart a bit. But, Lord love ye, miss, I ain’t afraid of dyin’, not a bit; only I don’t want to die if I can help it. My time must be nigh at hand now, for I be aud, and a hundred years is too much for any man to expect; and I’m so nigh it that the Aud Man is already whettin’ his scythe. Ye see, I can’t get out o’ the habit of caffin’ about it all at once; the chafts will wag as they be used to. Some day soon the Angel of Death will sound his trumpet for me. But don’t ye dooal an’ greet, my deary!”—for he saw that I was crying—“if he should come this very night I’d not refuse to answer his call. For life be, after all, only a waitin’ for somethin’ else than what we’re doin’; and death be all that we can rightly depend on. But I’m content, for it’s comin’ to me, my deary, and comin’ quick. It may be comin’ while we be lookin’ and wonderin’. Maybe it’s in that wind out over the sea that’s bringin’ with it loss and wreck, and sore distress, and sad hearts. Look! look!” he cried suddenly. “There’s something in that wind and in the hoast beyont that sounds, and looks, and tastes, and smells like death. It’s in the air; I feel it comin’. Lord, make me answer cheerful when my call comes!” He held up his arms devoutly, and raised his hat. His mouth moved as though he were praying. After a few minutes’ silence, he got up, shook hands with me, and blessed me, and said good-bye, and hobbled off. It all touched me, and upset me very much.

I was glad when the coastguard came along, with his spy-glass under his arm. He stopped to talk with me, as he always does, but all the time kept looking at a strange ship.

“I can’t make her out,” he said; “she’s a Russian, by the look of her; but she’s knocking about in the queerest way. She doesn’t know her mind a bit; she seems to see the storm coming, but can’t decide whether to run up north in the open, or to put in here. Look there again! She is steered mighty strangely, for she doesn’t mind the hand on the wheel; changes about with every puff of wind. We’ll hear more of her before this time to-morrow.”$kitap$, 2285) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
