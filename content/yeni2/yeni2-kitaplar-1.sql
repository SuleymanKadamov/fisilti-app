-- Yeni kitaplar: 8 kitap (7 İngilizce, 1 İspanyolca) (hepsi kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/3 — dosyaları SIRAYLA çalıştır. Bu dosyada: jekyll-hyde, call-of-the-wild, tom-sawyer, heart-of-darkness
begin;
-- jekyll-hyde (10 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('jekyll-hyde', $kitap$Robert Louis Stevenson$kitap$, array['oyku', 'klasik', 'fantastik']::text[], '#2A2228', '#F0E6EC', null, $kitap${"en": "The lawyer Utterson investigates the sinister Mr Hyde and his strange bond with the respected Dr Jekyll. Stevenson's classic tale of the double self.", "tr": "Avukat Utterson, uğursuz Bay Hyde ile saygın Dr. Jekyll arasındaki tuhaf bağın peşine düşer. Stevenson'ın insanın ikili doğası üzerine klasik öyküsü.", "uz": "Advokat Atterson dahshatli janob Xayd va hurmatli doktor Jekill o‘rtasidagi g‘alati bog‘liqlikni tekshiradi. Stivensonning inson ikki yuzi haqidagi mashhur qissasi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('jekyll-hyde', 'en', $kitap$Strange Case of Dr Jekyll and Mr Hyde$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'jekyll-hyde' and lang = 'en' and idx >= 10;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 0, $kitap$Story of the Door$kitap$, $kitap$Mr. Utterson the lawyer was a man of a rugged countenance that was never lighted by a smile; cold, scanty and embarrassed in discourse; backward in sentiment; lean, long, dusty, dreary and yet somehow lovable. At friendly meetings, and when the wine was to his taste, something eminently human beaconed from his eye; something indeed which never found its way into his talk, but which spoke not only in these silent symbols of the after-dinner face, but more often and loudly in the acts of his life. He was austere with himself; drank gin when he was alone, to mortify a taste for vintages; and though he enjoyed the theatre, had not crossed the doors of one for twenty years. But he had an approved tolerance for others; sometimes wondering, almost with envy, at the high pressure of spirits involved in their misdeeds; and in any extremity inclined to help rather than to reprove. “I incline to Cain’s heresy,” he used to say quaintly: “I let my brother go to the devil in his own way.” In this character, it was frequently his fortune to be the last reputable acquaintance and the last good influence in the lives of downgoing men. And to such as these, so long as they came about his chambers, he never marked a shade of change in his demeanour.

No doubt the feat was easy to Mr. Utterson; for he was undemonstrative at the best, and even his friendship seemed to be founded in a similar catholicity of good-nature. It is the mark of a modest man to accept his friendly circle ready-made from the hands of opportunity; and that was the lawyer’s way. His friends were those of his own blood or those whom he had known the longest; his affections, like ivy, were the growth of time, they implied no aptness in the object. Hence, no doubt the bond that united him to Mr. Richard Enfield, his distant kinsman, the well-known man about town. It was a nut to crack for many, what these two could see in each other, or what subject they could find in common. It was reported by those who encountered them in their Sunday walks, that they said nothing, looked singularly dull and would hail with obvious relief the appearance of a friend. For all that, the two men put the greatest store by these excursions, counted them the chief jewel of each week, and not only set aside occasions of pleasure, but even resisted the calls of business, that they might enjoy them uninterrupted.

It chanced on one of these rambles that their way led them down a by-street in a busy quarter of London. The street was small and what is called quiet, but it drove a thriving trade on the weekdays. The inhabitants were all doing well, it seemed, and all emulously hoping to do better still, and laying out the surplus of their gains in coquetry; so that the shop fronts stood along that thoroughfare with an air of invitation, like rows of smiling saleswomen. Even on Sunday, when it veiled its more florid charms and lay comparatively empty of passage, the street shone out in contrast to its dingy neighbourhood, like a fire in a forest; and with its freshly painted shutters, well-polished brasses, and general cleanliness and gaiety of note, instantly caught and pleased the eye of the passenger.

Two doors from one corner, on the left hand going east the line was broken by the entry of a court; and just at that point a certain sinister block of building thrust forward its gable on the street. It was two storeys high; showed no window, nothing but a door on the lower storey and a blind forehead of discoloured wall on the upper; and bore in every feature, the marks of prolonged and sordid negligence. The door, which was equipped with neither bell nor knocker, was blistered and distained. Tramps slouched into the recess and struck matches on the panels; children kept shop upon the steps; the schoolboy had tried his knife on the mouldings; and for close on a generation, no one had appeared to drive away these random visitors or to repair their ravages.

Mr. Enfield and the lawyer were on the other side of the by-street; but when they came abreast of the entry, the former lifted up his cane and pointed.

“Did you ever remark that door?” he asked; and when his companion had replied in the affirmative, “It is connected in my mind,” added he, “with a very odd story.”

“Indeed?” said Mr. Utterson, with a slight change of voice, “and what was that?”

“Well, it was this way,” returned Mr. Enfield: “I was coming home from some place at the end of the world, about three o’clock of a black winter morning, and my way lay through a part of town where there was literally nothing to be seen but lamps. Street after street and all the folks asleep—street after street, all lighted up as if for a procession and all as empty as a church—till at last I got into that state of mind when a man listens and listens and begins to long for the sight of a policeman. All at once, I saw two figures: one a little man who was stumping along eastward at a good walk, and the other a girl of maybe eight or ten who was running as hard as she was able down a cross street. Well, sir, the two ran into one another naturally enough at the corner; and then came the horrible part of the thing; for the man trampled calmly over the child’s body and left her screaming on the ground. It sounds nothing to hear, but it was hellish to see. It wasn’t like a man; it was like some damned Juggernaut. I gave a few halloa, took to my heels, collared my gentleman, and brought him back to where there was already quite a group about the screaming child. He was perfectly cool and made no resistance, but gave me one look, so ugly that it brought out the sweat on me like running. The people who had turned out were the girl’s own family; and pretty soon, the doctor, for whom she had been sent, put in his appearance. Well, the child was not much the worse, more frightened, according to the Sawbones; and there you might have supposed would be an end to it. But there was one curious circumstance. I had taken a loathing to my gentleman at first sight. So had the child’s family, which was only natural. But the doctor’s case was what struck me. He was the usual cut and dry apothecary, of no particular age and colour, with a strong Edinburgh accent and about as emotional as a bagpipe. Well, sir, he was like the rest of us; every time he looked at my prisoner, I saw that Sawbones turn sick and white with the desire to kill him. I knew what was in his mind, just as he knew what was in mine; and killing being out of the question, we did the next best. We told the man we could and would make such a scandal out of this as should make his name stink from one end of London to the other. If he had any friends or any credit, we undertook that he should lose them. And all the time, as we were pitching it in red hot, we were keeping the women off him as best we could for they were as wild as harpies. I never saw a circle of such hateful faces; and there was the man in the middle, with a kind of black sneering coolness—frightened too, I could see that—but carrying it off, sir, really like Satan. ‘If you choose to make capital out of this accident,’ said he, ‘I am naturally helpless. No gentleman but wishes to avoid a scene,’ says he. ‘Name your figure.’ Well, we screwed him up to a hundred pounds for the child’s family; he would have clearly liked to stick out; but there was something about the lot of us that meant mischief, and at last he struck. The next thing was to get the money; and where do you think he carried us but to that place with the door?—whipped out a key, went in, and presently came back with the matter of ten pounds in gold and a cheque for the balance on Coutts’s, drawn payable to bearer and signed with a name that I can’t mention, though it’s one of the points of my story, but it was a name at least very well known and often printed. The figure was stiff; but the signature was good for more than that if it was only genuine. I took the liberty of pointing out to my gentleman that the whole business looked apocryphal, and that a man does not, in real life, walk into a cellar door at four in the morning and come out with another man’s cheque for close upon a hundred pounds. But he was quite easy and sneering. ‘Set your mind at rest,’ says he, ‘I will stay with you till the banks open and cash the cheque myself.’ So we all set off, the doctor, and the child’s father, and our friend and myself, and passed the rest of the night in my chambers; and next day, when we had breakfasted, went in a body to the bank. I gave in the cheque myself, and said I had every reason to believe it was a forgery. Not a bit of it. The cheque was genuine.”

“Tut-tut!” said Mr. Utterson.

“I see you feel as I do,” said Mr. Enfield. “Yes, it’s a bad story. For my man was a fellow that nobody could have to do with, a really damnable man; and the person that drew the cheque is the very pink of the proprieties, celebrated too, and (what makes it worse) one of your fellows who do what they call good. Blackmail, I suppose; an honest man paying through the nose for some of the capers of his youth. Black Mail House is what I call the place with the door, in consequence. Though even that, you know, is far from explaining all,” he added, and with the words fell into a vein of musing.

From this he was recalled by Mr. Utterson asking rather suddenly: “And you don’t know if the drawer of the cheque lives there?”

“A likely place, isn’t it?” returned Mr. Enfield. “But I happen to have noticed his address; he lives in some square or other.”

“And you never asked about the—place with the door?” said Mr. Utterson.

“No, sir; I had a delicacy,” was the reply. “I feel very strongly about putting questions; it partakes too much of the style of the day of judgment. You start a question, and it’s like starting a stone. You sit quietly on the top of a hill; and away the stone goes, starting others; and presently some bland old bird (the last you would have thought of) is knocked on the head in his own back garden and the family have to change their name. No sir, I make it a rule of mine: the more it looks like Queer Street, the less I ask.”

“A very good rule, too,” said the lawyer.

“But I have studied the place for myself,” continued Mr. Enfield. “It seems scarcely a house. There is no other door, and nobody goes in or out of that one but, once in a great while, the gentleman of my adventure. There are three windows looking on the court on the first floor; none below; the windows are always shut but they’re clean. And then there is a chimney which is generally smoking; so somebody must live there. And yet it’s not so sure; for the buildings are so packed together about the court, that it’s hard to say where one ends and another begins.”

The pair walked on again for a while in silence; and then “Enfield,” said Mr. Utterson, “that’s a good rule of yours.”

“Yes, I think it is,” returned Enfield.

“But for all that,” continued the lawyer, “there’s one point I want to ask. I want to ask the name of that man who walked over the child.”

“Well,” said Mr. Enfield, “I can’t see what harm it would do. It was a man of the name of Hyde.”

“Hm,” said Mr. Utterson. “What sort of a man is he to see?”

“He is not easy to describe. There is something wrong with his appearance; something displeasing, something down-right detestable. I never saw a man I so disliked, and yet I scarce know why. He must be deformed somewhere; he gives a strong feeling of deformity, although I couldn’t specify the point. He’s an extraordinary looking man, and yet I really can name nothing out of the way. No, sir; I can make no hand of it; I can’t describe him. And it’s not want of memory; for I declare I can see him this moment.”

Mr. Utterson again walked some way in silence and obviously under a weight of consideration. “You are sure he used a key?” he inquired at last.

“My dear sir...” began Enfield, surprised out of himself.

“Yes, I know,” said Utterson; “I know it must seem strange. The fact is, if I do not ask you the name of the other party, it is because I know it already. You see, Richard, your tale has gone home. If you have been inexact in any point you had better correct it.”

“I think you might have warned me,” returned the other with a touch of sullenness. “But I have been pedantically exact, as you call it. The fellow had a key; and what’s more, he has it still. I saw him use it not a week ago.”

Mr. Utterson sighed deeply but said never a word; and the young man presently resumed. “Here is another lesson to say nothing,” said he. “I am ashamed of my long tongue. Let us make a bargain never to refer to this again.”

“With all my heart,” said the lawyer. “I shake hands on that, Richard.”$kitap$, 1107) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 1, $kitap$Search for Mr Hyde$kitap$, $kitap$That evening Mr. Utterson came home to his bachelor house in sombre spirits and sat down to dinner without relish. It was his custom of a Sunday, when this meal was over, to sit close by the fire, a volume of some dry divinity on his reading desk, until the clock of the neighbouring church rang out the hour of twelve, when he would go soberly and gratefully to bed. On this night however, as soon as the cloth was taken away, he took up a candle and went into his business room. There he opened his safe, took from the most private part of it a document endorsed on the envelope as Dr. Jekyll’s Will and sat down with a clouded brow to study its contents. The will was holograph, for Mr. Utterson though he took charge of it now that it was made, had refused to lend the least assistance in the making of it; it provided not only that, in case of the decease of Henry Jekyll, M.D., D.C.L., L.L.D., F.R.S., etc., all his possessions were to pass into the hands of his “friend and benefactor Edward Hyde,” but that in case of Dr. Jekyll’s “disappearance or unexplained absence for any period exceeding three calendar months,” the said Edward Hyde should step into the said Henry Jekyll’s shoes without further delay and free from any burthen or obligation beyond the payment of a few small sums to the members of the doctor’s household. This document had long been the lawyer’s eyesore. It offended him both as a lawyer and as a lover of the sane and customary sides of life, to whom the fanciful was the immodest. And hitherto it was his ignorance of Mr. Hyde that had swelled his indignation; now, by a sudden turn, it was his knowledge. It was already bad enough when the name was but a name of which he could learn no more. It was worse when it began to be clothed upon with detestable attributes; and out of the shifting, insubstantial mists that had so long baffled his eye, there leaped up the sudden, definite presentment of a fiend.

“I thought it was madness,” he said, as he replaced the obnoxious paper in the safe, “and now I begin to fear it is disgrace.”

With that he blew out his candle, put on a greatcoat, and set forth in the direction of Cavendish Square, that citadel of medicine, where his friend, the great Dr. Lanyon, had his house and received his crowding patients. “If anyone knows, it will be Lanyon,” he had thought.

The solemn butler knew and welcomed him; he was subjected to no stage of delay, but ushered direct from the door to the dining-room where Dr. Lanyon sat alone over his wine. This was a hearty, healthy, dapper, red-faced gentleman, with a shock of hair prematurely white, and a boisterous and decided manner. At sight of Mr. Utterson, he sprang up from his chair and welcomed him with both hands. The geniality, as was the way of the man, was somewhat theatrical to the eye; but it reposed on genuine feeling. For these two were old friends, old mates both at school and college, both thorough respecters of themselves and of each other, and what does not always follow, men who thoroughly enjoyed each other’s company.

After a little rambling talk, the lawyer led up to the subject which so disagreeably preoccupied his mind.

“I suppose, Lanyon,” said he, “you and I must be the two oldest friends that Henry Jekyll has?”

“I wish the friends were younger,” chuckled Dr. Lanyon. “But I suppose we are. And what of that? I see little of him now.”

“Indeed?” said Utterson. “I thought you had a bond of common interest.”

“We had,” was the reply. “But it is more than ten years since Henry Jekyll became too fanciful for me. He began to go wrong, wrong in mind; and though of course I continue to take an interest in him for old sake’s sake, as they say, I see and I have seen devilish little of the man. Such unscientific balderdash,” added the doctor, flushing suddenly purple, “would have estranged Damon and Pythias.”

This little spirit of temper was somewhat of a relief to Mr. Utterson. “They have only differed on some point of science,” he thought; and being a man of no scientific passions (except in the matter of conveyancing), he even added: “It is nothing worse than that!” He gave his friend a few seconds to recover his composure, and then approached the question he had come to put. “Did you ever come across a protégé of his—one Hyde?” he asked.

“Hyde?” repeated Lanyon. “No. Never heard of him. Since my time.”

That was the amount of information that the lawyer carried back with him to the great, dark bed on which he tossed to and fro, until the small hours of the morning began to grow large. It was a night of little ease to his toiling mind, toiling in mere darkness and besieged by questions.

Six o’clock struck on the bells of the church that was so conveniently near to Mr. Utterson’s dwelling, and still he was digging at the problem. Hitherto it had touched him on the intellectual side alone; but now his imagination also was engaged, or rather enslaved; and as he lay and tossed in the gross darkness of the night and the curtained room, Mr. Enfield’s tale went by before his mind in a scroll of lighted pictures. He would be aware of the great field of lamps of a nocturnal city; then of the figure of a man walking swiftly; then of a child running from the doctor’s; and then these met, and that human Juggernaut trod the child down and passed on regardless of her screams. Or else he would see a room in a rich house, where his friend lay asleep, dreaming and smiling at his dreams; and then the door of that room would be opened, the curtains of the bed plucked apart, the sleeper recalled, and lo! there would stand by his side a figure to whom power was given, and even at that dead hour, he must rise and do its bidding. The figure in these two phases haunted the lawyer all night; and if at any time he dozed over, it was but to see it glide more stealthily through sleeping houses, or move the more swiftly and still the more swiftly, even to dizziness, through wider labyrinths of lamplighted city, and at every street corner crush a child and leave her screaming. And still the figure had no face by which he might know it; even in his dreams, it had no face, or one that baffled him and melted before his eyes; and thus it was that there sprang up and grew apace in the lawyer’s mind a singularly strong, almost an inordinate, curiosity to behold the features of the real Mr. Hyde. If he could but once set eyes on him, he thought the mystery would lighten and perhaps roll altogether away, as was the habit of mysterious things when well examined. He might see a reason for his friend’s strange preference or bondage (call it which you please) and even for the startling clauses of the will. At least it would be a face worth seeing: the face of a man who was without bowels of mercy: a face which had but to show itself to raise up, in the mind of the unimpressionable Enfield, a spirit of enduring hatred.

From that time forward, Mr. Utterson began to haunt the door in the by-street of shops. In the morning before office hours, at noon when business was plenty and time scarce, at night under the face of the fogged city moon, by all lights and at all hours of solitude or concourse, the lawyer was to be found on his chosen post.

“If he be Mr. Hyde,” he had thought, “I shall be Mr. Seek.”

And at last his patience was rewarded. It was a fine dry night; frost in the air; the streets as clean as a ballroom floor; the lamps, unshaken by any wind, drawing a regular pattern of light and shadow. By ten o’clock, when the shops were closed, the by-street was very solitary and, in spite of the low growl of London from all round, very silent. Small sounds carried far; domestic sounds out of the houses were clearly audible on either side of the roadway; and the rumour of the approach of any passenger preceded him by a long time. Mr. Utterson had been some minutes at his post, when he was aware of an odd light footstep drawing near. In the course of his nightly patrols, he had long grown accustomed to the quaint effect with which the footfalls of a single person, while he is still a great way off, suddenly spring out distinct from the vast hum and clatter of the city. Yet his attention had never before been so sharply and decisively arrested; and it was with a strong, superstitious prevision of success that he withdrew into the entry of the court.

The steps drew swiftly nearer, and swelled out suddenly louder as they turned the end of the street. The lawyer, looking forth from the entry, could soon see what manner of man he had to deal with. He was small and very plainly dressed and the look of him, even at that distance, went somehow strongly against the watcher’s inclination. But he made straight for the door, crossing the roadway to save time; and as he came, he drew a key from his pocket like one approaching home.

Mr. Utterson stepped out and touched him on the shoulder as he passed. “Mr. Hyde, I think?”

Mr. Hyde shrank back with a hissing intake of the breath. But his fear was only momentary; and though he did not look the lawyer in the face, he answered coolly enough: “That is my name. What do you want?”

“I see you are going in,” returned the lawyer. “I am an old friend of Dr. Jekyll’s—Mr. Utterson of Gaunt Street—you must have heard of my name; and meeting you so conveniently, I thought you might admit me.”

“You will not find Dr. Jekyll; he is from home,” replied Mr. Hyde, blowing in the key. And then suddenly, but still without looking up, “How did you know me?” he asked.

“On your side,” said Mr. Utterson “will you do me a favour?”

“With pleasure,” replied the other. “What shall it be?”

“Will you let me see your face?” asked the lawyer.

Mr. Hyde appeared to hesitate, and then, as if upon some sudden reflection, fronted about with an air of defiance; and the pair stared at each other pretty fixedly for a few seconds. “Now I shall know you again,” said Mr. Utterson. “It may be useful.”

“Yes,” returned Mr. Hyde, “it is as well we have met; and à propos, you should have my address.” And he gave a number of a street in Soho.

“Good God!” thought Mr. Utterson, “can he, too, have been thinking of the will?” But he kept his feelings to himself and only grunted in acknowledgment of the address.

“And now,” said the other, “how did you know me?”

“By description,” was the reply.

“Whose description?”

“We have common friends,” said Mr. Utterson.

“Common friends,” echoed Mr. Hyde, a little hoarsely. “Who are they?”

“Jekyll, for instance,” said the lawyer.

“He never told you,” cried Mr. Hyde, with a flush of anger. “I did not think you would have lied.”

“Come,” said Mr. Utterson, “that is not fitting language.”

The other snarled aloud into a savage laugh; and the next moment, with extraordinary quickness, he had unlocked the door and disappeared into the house.

The lawyer stood awhile when Mr. Hyde had left him, the picture of disquietude. Then he began slowly to mount the street, pausing every step or two and putting his hand to his brow like a man in mental perplexity. The problem he was thus debating as he walked, was one of a class that is rarely solved. Mr. Hyde was pale and dwarfish, he gave an impression of deformity without any nameable malformation, he had a displeasing smile, he had borne himself to the lawyer with a sort of murderous mixture of timidity and boldness, and he spoke with a husky, whispering and somewhat broken voice; all these were points against him, but not all of these together could explain the hitherto unknown disgust, loathing and fear with which Mr. Utterson regarded him. “There must be something else,” said the perplexed gentleman. “There is something more, if I could find a name for it. God bless me, the man seems hardly human! Something troglodytic, shall we say? or can it be the old story of Dr. Fell? or is it the mere radiance of a foul soul that thus transpires through, and transfigures, its clay continent? The last, I think; for, O my poor old Harry Jekyll, if ever I read Satan’s signature upon a face, it is on that of your new friend.”

Round the corner from the by-street, there was a square of ancient, handsome houses, now for the most part decayed from their high estate and let in flats and chambers to all sorts and conditions of men; map-engravers, architects, shady lawyers and the agents of obscure enterprises. One house, however, second from the corner, was still occupied entire; and at the door of this, which wore a great air of wealth and comfort, though it was now plunged in darkness except for the fanlight, Mr. Utterson stopped and knocked. A well-dressed, elderly servant opened the door.

“Is Dr. Jekyll at home, Poole?” asked the lawyer.

“I will see, Mr. Utterson,” said Poole, admitting the visitor, as he spoke, into a large, low-roofed, comfortable hall paved with flags, warmed (after the fashion of a country house) by a bright, open fire, and furnished with costly cabinets of oak. “Will you wait here by the fire, sir? or shall I give you a light in the dining-room?”

“Here, thank you,” said the lawyer, and he drew near and leaned on the tall fender. This hall, in which he was now left alone, was a pet fancy of his friend the doctor’s; and Utterson himself was wont to speak of it as the pleasantest room in London. But tonight there was a shudder in his blood; the face of Hyde sat heavy on his memory; he felt (what was rare with him) a nausea and distaste of life; and in the gloom of his spirits, he seemed to read a menace in the flickering of the firelight on the polished cabinets and the uneasy starting of the shadow on the roof. He was ashamed of his relief, when Poole presently returned to announce that Dr. Jekyll was gone out.

“I saw Mr. Hyde go in by the old dissecting room door, Poole,” he said. “Is that right, when Dr. Jekyll is from home?”

“Quite right, Mr. Utterson, sir,” replied the servant. “Mr. Hyde has a key.”

“Your master seems to repose a great deal of trust in that young man, Poole,” resumed the other musingly.

“Yes, sir, he does indeed,” said Poole. “We have all orders to obey him.”

“I do not think I ever met Mr. Hyde?” asked Utterson.

“O, dear no, sir. He never dines here,” replied the butler. “Indeed we see very little of him on this side of the house; he mostly comes and goes by the laboratory.”

“Well, good-night, Poole.”

“Good-night, Mr. Utterson.”

And the lawyer set out homeward with a very heavy heart. “Poor Harry Jekyll,” he thought, “my mind misgives me he is in deep waters! He was wild when he was young; a long while ago to be sure; but in the law of God, there is no statute of limitations. Ah, it must be that; the ghost of some old sin, the cancer of some concealed disgrace: punishment coming, pede claudo, years after memory has forgotten and self-love condoned the fault.” And the lawyer, scared by the thought, brooded awhile on his own past, groping in all the corners of memory, lest by chance some Jack-in-the-Box of an old iniquity should leap to light there. His past was fairly blameless; few men could read the rolls of their life with less apprehension; yet he was humbled to the dust by the many ill things he had done, and raised up again into a sober and fearful gratitude by the many he had come so near to doing yet avoided. And then by a return on his former subject, he conceived a spark of hope. “This Master Hyde, if he were studied,” thought he, “must have secrets of his own; black secrets, by the look of him; secrets compared to which poor Jekyll’s worst would be like sunshine. Things cannot continue as they are. It turns me cold to think of this creature stealing like a thief to Harry’s bedside; poor Harry, what a wakening! And the danger of it; for if this Hyde suspects the existence of the will, he may grow impatient to inherit. Ah, I must put my shoulder to the wheel—if Jekyll will but let me,” he added, “if Jekyll will only let me.” For once more he saw before his mind’s eye, as clear as transparency, the strange clauses of the will.$kitap$, 1392) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 2, $kitap$Dr Jekyll Was Quite at Ease$kitap$, $kitap$A fortnight later, by excellent good fortune, the doctor gave one of his pleasant dinners to some five or six old cronies, all intelligent, reputable men and all judges of good wine; and Mr. Utterson so contrived that he remained behind after the others had departed. This was no new arrangement, but a thing that had befallen many scores of times. Where Utterson was liked, he was liked well. Hosts loved to detain the dry lawyer, when the light-hearted and loose-tongued had already their foot on the threshold; they liked to sit a while in his unobtrusive company, practising for solitude, sobering their minds in the man’s rich silence after the expense and strain of gaiety. To this rule, Dr. Jekyll was no exception; and as he now sat on the opposite side of the fire—a large, well-made, smooth-faced man of fifty, with something of a slyish cast perhaps, but every mark of capacity and kindness—you could see by his looks that he cherished for Mr. Utterson a sincere and warm affection.

“I have been wanting to speak to you, Jekyll,” began the latter. “You know that will of yours?”

A close observer might have gathered that the topic was distasteful; but the doctor carried it off gaily. “My poor Utterson,” said he, “you are unfortunate in such a client. I never saw a man so distressed as you were by my will; unless it were that hide-bound pedant, Lanyon, at what he called my scientific heresies. O, I know he’s a good fellow—you needn’t frown—an excellent fellow, and I always mean to see more of him; but a hide-bound pedant for all that; an ignorant, blatant pedant. I was never more disappointed in any man than Lanyon.”

“You know I never approved of it,” pursued Utterson, ruthlessly disregarding the fresh topic.

“My will? Yes, certainly, I know that,” said the doctor, a trifle sharply. “You have told me so.”

“Well, I tell you so again,” continued the lawyer. “I have been learning something of young Hyde.”

The large handsome face of Dr. Jekyll grew pale to the very lips, and there came a blackness about his eyes. “I do not care to hear more,” said he. “This is a matter I thought we had agreed to drop.”

“What I heard was abominable,” said Utterson.

“It can make no change. You do not understand my position,” returned the doctor, with a certain incoherency of manner. “I am painfully situated, Utterson; my position is a very strange—a very strange one. It is one of those affairs that cannot be mended by talking.”

“Jekyll,” said Utterson, “you know me: I am a man to be trusted. Make a clean breast of this in confidence; and I make no doubt I can get you out of it.”

“My good Utterson,” said the doctor, “this is very good of you, this is downright good of you, and I cannot find words to thank you in. I believe you fully; I would trust you before any man alive, ay, before myself, if I could make the choice; but indeed it isn’t what you fancy; it is not as bad as that; and just to put your good heart at rest, I will tell you one thing: the moment I choose, I can be rid of Mr. Hyde. I give you my hand upon that; and I thank you again and again; and I will just add one little word, Utterson, that I’m sure you’ll take in good part: this is a private matter, and I beg of you to let it sleep.”

Utterson reflected a little, looking in the fire.

“I have no doubt you are perfectly right,” he said at last, getting to his feet.

“Well, but since we have touched upon this business, and for the last time I hope,” continued the doctor, “there is one point I should like you to understand. I have really a very great interest in poor Hyde. I know you have seen him; he told me so; and I fear he was rude. But I do sincerely take a great, a very great interest in that young man; and if I am taken away, Utterson, I wish you to promise me that you will bear with him and get his rights for him. I think you would, if you knew all; and it would be a weight off my mind if you would promise.”

“I can’t pretend that I shall ever like him,” said the lawyer.

“I don’t ask that,” pleaded Jekyll, laying his hand upon the other’s arm; “I only ask for justice; I only ask you to help him for my sake, when I am no longer here.”

Utterson heaved an irrepressible sigh. “Well,” said he, “I promise.”$kitap$, 368) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 3, $kitap$The Carew Murder Case$kitap$, $kitap$Nearly a year later, in the month of October, 18—, London was startled by a crime of singular ferocity and rendered all the more notable by the high position of the victim. The details were few and startling. A maid servant living alone in a house not far from the river, had gone upstairs to bed about eleven. Although a fog rolled over the city in the small hours, the early part of the night was cloudless, and the lane, which the maid’s window overlooked, was brilliantly lit by the full moon. It seems she was romantically given, for she sat down upon her box, which stood immediately under the window, and fell into a dream of musing. Never (she used to say, with streaming tears, when she narrated that experience), never had she felt more at peace with all men or thought more kindly of the world. And as she so sat she became aware of an aged beautiful gentleman with white hair, drawing near along the lane; and advancing to meet him, another and very small gentleman, to whom at first she paid less attention. When they had come within speech (which was just under the maid’s eyes) the older man bowed and accosted the other with a very pretty manner of politeness. It did not seem as if the subject of his address were of great importance; indeed, from his pointing, it sometimes appeared as if he were only inquiring his way; but the moon shone on his face as he spoke, and the girl was pleased to watch it, it seemed to breathe such an innocent and old-world kindness of disposition, yet with something high too, as of a well-founded self-content. Presently her eye wandered to the other, and she was surprised to recognise in him a certain Mr. Hyde, who had once visited her master and for whom she had conceived a dislike. He had in his hand a heavy cane, with which he was trifling; but he answered never a word, and seemed to listen with an ill-contained impatience. And then all of a sudden he broke out in a great flame of anger, stamping with his foot, brandishing the cane, and carrying on (as the maid described it) like a madman. The old gentleman took a step back, with the air of one very much surprised and a trifle hurt; and at that Mr. Hyde broke out of all bounds and clubbed him to the earth. And next moment, with ape-like fury, he was trampling his victim under foot and hailing down a storm of blows, under which the bones were audibly shattered and the body jumped upon the roadway. At the horror of these sights and sounds, the maid fainted.

It was two o’clock when she came to herself and called for the police. The murderer was gone long ago; but there lay his victim in the middle of the lane, incredibly mangled. The stick with which the deed had been done, although it was of some rare and very tough and heavy wood, had broken in the middle under the stress of this insensate cruelty; and one splintered half had rolled in the neighbouring gutter—the other, without doubt, had been carried away by the murderer. A purse and gold watch were found upon the victim: but no cards or papers, except a sealed and stamped envelope, which he had been probably carrying to the post, and which bore the name and address of Mr. Utterson.

This was brought to the lawyer the next morning, before he was out of bed; and he had no sooner seen it and been told the circumstances, than he shot out a solemn lip. “I shall say nothing till I have seen the body,” said he; “this may be very serious. Have the kindness to wait while I dress.” And with the same grave countenance he hurried through his breakfast and drove to the police station, whither the body had been carried. As soon as he came into the cell, he nodded.

“Yes,” said he, “I recognise him. I am sorry to say that this is Sir Danvers Carew.”

“Good God, sir,” exclaimed the officer, “is it possible?” And the next moment his eye lighted up with professional ambition. “This will make a deal of noise,” he said. “And perhaps you can help us to the man.” And he briefly narrated what the maid had seen, and showed the broken stick.

Mr. Utterson had already quailed at the name of Hyde; but when the stick was laid before him, he could doubt no longer; broken and battered as it was, he recognised it for one that he had himself presented many years before to Henry Jekyll.

“Is this Mr. Hyde a person of small stature?” he inquired.

“Particularly small and particularly wicked-looking, is what the maid calls him,” said the officer.

Mr. Utterson reflected; and then, raising his head, “If you will come with me in my cab,” he said, “I think I can take you to his house.”

It was by this time about nine in the morning, and the first fog of the season. A great chocolate-coloured pall lowered over heaven, but the wind was continually charging and routing these embattled vapours; so that as the cab crawled from street to street, Mr. Utterson beheld a marvelous number of degrees and hues of twilight; for here it would be dark like the back-end of evening; and there would be a glow of a rich, lurid brown, like the light of some strange conflagration; and here, for a moment, the fog would be quite broken up, and a haggard shaft of daylight would glance in between the swirling wreaths. The dismal quarter of Soho seen under these changing glimpses, with its muddy ways, and slatternly passengers, and its lamps, which had never been extinguished or had been kindled afresh to combat this mournful reinvasion of darkness, seemed, in the lawyer’s eyes, like a district of some city in a nightmare. The thoughts of his mind, besides, were of the gloomiest dye; and when he glanced at the companion of his drive, he was conscious of some touch of that terror of the law and the law’s officers, which may at times assail the most honest.

As the cab drew up before the address indicated, the fog lifted a little and showed him a dingy street, a gin palace, a low French eating house, a shop for the retail of penny numbers and twopenny salads, many ragged children huddled in the doorways, and many women of many different nationalities passing out, key in hand, to have a morning glass; and the next moment the fog settled down again upon that part, as brown as umber, and cut him off from his blackguardly surroundings. This was the home of Henry Jekyll’s favourite; of a man who was heir to a quarter of a million sterling.

An ivory-faced and silvery-haired old woman opened the door. She had an evil face, smoothed by hypocrisy: but her manners were excellent. Yes, she said, this was Mr. Hyde’s, but he was not at home; he had been in that night very late, but he had gone away again in less than an hour; there was nothing strange in that; his habits were very irregular, and he was often absent; for instance, it was nearly two months since she had seen him till yesterday.

“Very well, then, we wish to see his rooms,” said the lawyer; and when the woman began to declare it was impossible, “I had better tell you who this person is,” he added. “This is Inspector Newcomen of Scotland Yard.”

A flash of odious joy appeared upon the woman’s face. “Ah!” said she, “he is in trouble! What has he done?”

Mr. Utterson and the inspector exchanged glances. “He don’t seem a very popular character,” observed the latter. “And now, my good woman, just let me and this gentleman have a look about us.”

In the whole extent of the house, which but for the old woman remained otherwise empty, Mr. Hyde had only used a couple of rooms; but these were furnished with luxury and good taste. A closet was filled with wine; the plate was of silver, the napery elegant; a good picture hung upon the walls, a gift (as Utterson supposed) from Henry Jekyll, who was much of a connoisseur; and the carpets were of many piles and agreeable in colour. At this moment, however, the rooms bore every mark of having been recently and hurriedly ransacked; clothes lay about the floor, with their pockets inside out; lock-fast drawers stood open; and on the hearth there lay a pile of grey ashes, as though many papers had been burned. From these embers the inspector disinterred the butt end of a green cheque book, which had resisted the action of the fire; the other half of the stick was found behind the door; and as this clinched his suspicions, the officer declared himself delighted. A visit to the bank, where several thousand pounds were found to be lying to the murderer’s credit, completed his gratification.

“You may depend upon it, sir,” he told Mr. Utterson: “I have him in my hand. He must have lost his head, or he never would have left the stick or, above all, burned the cheque book. Why, money’s life to the man. We have nothing to do but wait for him at the bank, and get out the handbills.”

This last, however, was not so easy of accomplishment; for Mr. Hyde had numbered few familiars—even the master of the servant maid had only seen him twice; his family could nowhere be traced; he had never been photographed; and the few who could describe him differed widely, as common observers will. Only on one point were they agreed; and that was the haunting sense of unexpressed deformity with which the fugitive impressed his beholders.$kitap$, 794) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 4, $kitap$Incident of the Letter$kitap$, $kitap$It was late in the afternoon, when Mr. Utterson found his way to Dr. Jekyll’s door, where he was at once admitted by Poole, and carried down by the kitchen offices and across a yard which had once been a garden, to the building which was indifferently known as the laboratory or dissecting rooms. The doctor had bought the house from the heirs of a celebrated surgeon; and his own tastes being rather chemical than anatomical, had changed the destination of the block at the bottom of the garden. It was the first time that the lawyer had been received in that part of his friend’s quarters; and he eyed the dingy, windowless structure with curiosity, and gazed round with a distasteful sense of strangeness as he crossed the theatre, once crowded with eager students and now lying gaunt and silent, the tables laden with chemical apparatus, the floor strewn with crates and littered with packing straw, and the light falling dimly through the foggy cupola. At the further end, a flight of stairs mounted to a door covered with red baize; and through this, Mr. Utterson was at last received into the doctor’s cabinet. It was a large room fitted round with glass presses, furnished, among other things, with a cheval-glass and a business table, and looking out upon the court by three dusty windows barred with iron. The fire burned in the grate; a lamp was set lighted on the chimney shelf, for even in the houses the fog began to lie thickly; and there, close up to the warmth, sat Dr. Jekyll, looking deathly sick. He did not rise to meet his visitor, but held out a cold hand and bade him welcome in a changed voice.

“And now,” said Mr. Utterson, as soon as Poole had left them, “you have heard the news?”

The doctor shuddered. “They were crying it in the square,” he said. “I heard them in my dining-room.”

“One word,” said the lawyer. “Carew was my client, but so are you, and I want to know what I am doing. You have not been mad enough to hide this fellow?”

“Utterson, I swear to God,” cried the doctor, “I swear to God I will never set eyes on him again. I bind my honour to you that I am done with him in this world. It is all at an end. And indeed he does not want my help; you do not know him as I do; he is safe, he is quite safe; mark my words, he will never more be heard of.”

The lawyer listened gloomily; he did not like his friend’s feverish manner. “You seem pretty sure of him,” said he; “and for your sake, I hope you may be right. If it came to a trial, your name might appear.”

“I am quite sure of him,” replied Jekyll; “I have grounds for certainty that I cannot share with any one. But there is one thing on which you may advise me. I have—I have received a letter; and I am at a loss whether I should show it to the police. I should like to leave it in your hands, Utterson; you would judge wisely, I am sure; I have so great a trust in you.”

“You fear, I suppose, that it might lead to his detection?” asked the lawyer.

“No,” said the other. “I cannot say that I care what becomes of Hyde; I am quite done with him. I was thinking of my own character, which this hateful business has rather exposed.”

Utterson ruminated awhile; he was surprised at his friend’s selfishness, and yet relieved by it. “Well,” said he, at last, “let me see the letter.”

The letter was written in an odd, upright hand and signed “Edward Hyde”: and it signified, briefly enough, that the writer’s benefactor, Dr. Jekyll, whom he had long so unworthily repaid for a thousand generosities, need labour under no alarm for his safety, as he had means of escape on which he placed a sure dependence. The lawyer liked this letter well enough; it put a better colour on the intimacy than he had looked for; and he blamed himself for some of his past suspicions.

“Have you the envelope?” he asked.

“I burned it,” replied Jekyll, “before I thought what I was about. But it bore no postmark. The note was handed in.”

“Shall I keep this and sleep upon it?” asked Utterson.

“I wish you to judge for me entirely,” was the reply. “I have lost confidence in myself.”

“Well, I shall consider,” returned the lawyer. “And now one word more: it was Hyde who dictated the terms in your will about that disappearance?”

The doctor seemed seized with a qualm of faintness; he shut his mouth tight and nodded.

“I knew it,” said Utterson. “He meant to murder you. You had a fine escape.”

“I have had what is far more to the purpose,” returned the doctor solemnly: “I have had a lesson—O God, Utterson, what a lesson I have had!” And he covered his face for a moment with his hands.

On his way out, the lawyer stopped and had a word or two with Poole. “By the bye,” said he, “there was a letter handed in to-day: what was the messenger like?” But Poole was positive nothing had come except by post; “and only circulars by that,” he added.

This news sent off the visitor with his fears renewed. Plainly the letter had come by the laboratory door; possibly, indeed, it had been written in the cabinet; and if that were so, it must be differently judged, and handled with the more caution. The newsboys, as he went, were crying themselves hoarse along the footways: “Special edition. Shocking murder of an M.P.” That was the funeral oration of one friend and client; and he could not help a certain apprehension lest the good name of another should be sucked down in the eddy of the scandal. It was, at least, a ticklish decision that he had to make; and self-reliant as he was by habit, he began to cherish a longing for advice. It was not to be had directly; but perhaps, he thought, it might be fished for.

Presently after, he sat on one side of his own hearth, with Mr. Guest, his head clerk, upon the other, and midway between, at a nicely calculated distance from the fire, a bottle of a particular old wine that had long dwelt unsunned in the foundations of his house. The fog still slept on the wing above the drowned city, where the lamps glimmered like carbuncles; and through the muffle and smother of these fallen clouds, the procession of the town’s life was still rolling in through the great arteries with a sound as of a mighty wind. But the room was gay with firelight. In the bottle the acids were long ago resolved; the imperial dye had softened with time, as the colour grows richer in stained windows; and the glow of hot autumn afternoons on hillside vineyards, was ready to be set free and to disperse the fogs of London. Insensibly the lawyer melted. There was no man from whom he kept fewer secrets than Mr. Guest; and he was not always sure that he kept as many as he meant. Guest had often been on business to the doctor’s; he knew Poole; he could scarce have failed to hear of Mr. Hyde’s familiarity about the house; he might draw conclusions: was it not as well, then, that he should see a letter which put that mystery to rights? and above all since Guest, being a great student and critic of handwriting, would consider the step natural and obliging? The clerk, besides, was a man of counsel; he could scarce read so strange a document without dropping a remark; and by that remark Mr. Utterson might shape his future course.

“This is a sad business about Sir Danvers,” he said.

“Yes, sir, indeed. It has elicited a great deal of public feeling,” returned Guest. “The man, of course, was mad.”

“I should like to hear your views on that,” replied Utterson. “I have a document here in his handwriting; it is between ourselves, for I scarce know what to do about it; it is an ugly business at the best. But there it is; quite in your way: a murderer’s autograph.”

Guest’s eyes brightened, and he sat down at once and studied it with passion. “No sir,” he said: “not mad; but it is an odd hand.”

“And by all accounts a very odd writer,” added the lawyer.

Just then the servant entered with a note.

“Is that from Dr. Jekyll, sir?” inquired the clerk. “I thought I knew the writing. Anything private, Mr. Utterson?”

“Only an invitation to dinner. Why? Do you want to see it?”

“One moment. I thank you, sir;” and the clerk laid the two sheets of paper alongside and sedulously compared their contents. “Thank you, sir,” he said at last, returning both; “it’s a very interesting autograph.”

There was a pause, during which Mr. Utterson struggled with himself. “Why did you compare them, Guest?” he inquired suddenly.

“Well, sir,” returned the clerk, “there’s a rather singular resemblance; the two hands are in many points identical: only differently sloped.”

“Rather quaint,” said Utterson.

“It is, as you say, rather quaint,” returned Guest.

“I wouldn’t speak of this note, you know,” said the master.

“No, sir,” said the clerk. “I understand.”

But no sooner was Mr. Utterson alone that night, than he locked the note into his safe, where it reposed from that time forward. “What!” he thought. “Henry Jekyll forge for a murderer!” And his blood ran cold in his veins.$kitap$, 774) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 5, $kitap$Incident of Dr Lanyon$kitap$, $kitap$Time ran on; thousands of pounds were offered in reward, for the death of Sir Danvers was resented as a public injury; but Mr. Hyde had disappeared out of the ken of the police as though he had never existed. Much of his past was unearthed, indeed, and all disreputable: tales came out of the man’s cruelty, at once so callous and violent; of his vile life, of his strange associates, of the hatred that seemed to have surrounded his career; but of his present whereabouts, not a whisper. From the time he had left the house in Soho on the morning of the murder, he was simply blotted out; and gradually, as time drew on, Mr. Utterson began to recover from the hotness of his alarm, and to grow more at quiet with himself. The death of Sir Danvers was, to his way of thinking, more than paid for by the disappearance of Mr. Hyde. Now that that evil influence had been withdrawn, a new life began for Dr. Jekyll. He came out of his seclusion, renewed relations with his friends, became once more their familiar guest and entertainer; and whilst he had always been known for charities, he was now no less distinguished for religion. He was busy, he was much in the open air, he did good; his face seemed to open and brighten, as if with an inward consciousness of service; and for more than two months, the doctor was at peace.

On the 8th of January Utterson had dined at the doctor’s with a small party; Lanyon had been there; and the face of the host had looked from one to the other as in the old days when the trio were inseparable friends. On the 12th, and again on the 14th, the door was shut against the lawyer. “The doctor was confined to the house,” Poole said, “and saw no one.” On the 15th, he tried again, and was again refused; and having now been used for the last two months to see his friend almost daily, he found this return of solitude to weigh upon his spirits. The fifth night he had in Guest to dine with him; and the sixth he betook himself to Dr. Lanyon’s.

There at least he was not denied admittance; but when he came in, he was shocked at the change which had taken place in the doctor’s appearance. He had his death-warrant written legibly upon his face. The rosy man had grown pale; his flesh had fallen away; he was visibly balder and older; and yet it was not so much these tokens of a swift physical decay that arrested the lawyer’s notice, as a look in the eye and quality of manner that seemed to testify to some deep-seated terror of the mind. It was unlikely that the doctor should fear death; and yet that was what Utterson was tempted to suspect. “Yes,” he thought; “he is a doctor, he must know his own state and that his days are counted; and the knowledge is more than he can bear.” And yet when Utterson remarked on his ill looks, it was with an air of great firmness that Lanyon declared himself a doomed man.

“I have had a shock,” he said, “and I shall never recover. It is a question of weeks. Well, life has been pleasant; I liked it; yes, sir, I used to like it. I sometimes think if we knew all, we should be more glad to get away.”

“Jekyll is ill, too,” observed Utterson. “Have you seen him?”

But Lanyon’s face changed, and he held up a trembling hand. “I wish to see or hear no more of Dr. Jekyll,” he said in a loud, unsteady voice. “I am quite done with that person; and I beg that you will spare me any allusion to one whom I regard as dead.”

“Tut, tut!” said Mr. Utterson; and then after a considerable pause, “Can’t I do anything?” he inquired. “We are three very old friends, Lanyon; we shall not live to make others.”

“Nothing can be done,” returned Lanyon; “ask himself.”

“He will not see me,” said the lawyer.

“I am not surprised at that,” was the reply. “Some day, Utterson, after I am dead, you may perhaps come to learn the right and wrong of this. I cannot tell you. And in the meantime, if you can sit and talk with me of other things, for God’s sake, stay and do so; but if you cannot keep clear of this accursed topic, then in God’s name, go, for I cannot bear it.”

As soon as he got home, Utterson sat down and wrote to Jekyll, complaining of his exclusion from the house, and asking the cause of this unhappy break with Lanyon; and the next day brought him a long answer, often very pathetically worded, and sometimes darkly mysterious in drift. The quarrel with Lanyon was incurable. “I do not blame our old friend,” Jekyll wrote, “but I share his view that we must never meet. I mean from henceforth to lead a life of extreme seclusion; you must not be surprised, nor must you doubt my friendship, if my door is often shut even to you. You must suffer me to go my own dark way. I have brought on myself a punishment and a danger that I cannot name. If I am the chief of sinners, I am the chief of sufferers also. I could not think that this earth contained a place for sufferings and terrors so unmanning; and you can do but one thing, Utterson, to lighten this destiny, and that is to respect my silence.” Utterson was amazed; the dark influence of Hyde had been withdrawn, the doctor had returned to his old tasks and amities; a week ago, the prospect had smiled with every promise of a cheerful and an honoured age; and now in a moment, friendship, and peace of mind, and the whole tenor of his life were wrecked. So great and unprepared a change pointed to madness; but in view of Lanyon’s manner and words, there must lie for it some deeper ground.

A week afterwards Dr. Lanyon took to his bed, and in something less than a fortnight he was dead. The night after the funeral, at which he had been sadly affected, Utterson locked the door of his business room, and sitting there by the light of a melancholy candle, drew out and set before him an envelope addressed by the hand and sealed with the seal of his dead friend. “PRIVATE: for the hands of G. J. Utterson ALONE, and in case of his predecease to be destroyed unread,” so it was emphatically superscribed; and the lawyer dreaded to behold the contents. “I have buried one friend to-day,” he thought: “what if this should cost me another?” And then he condemned the fear as a disloyalty, and broke the seal. Within there was another enclosure, likewise sealed, and marked upon the cover as “not to be opened till the death or disappearance of Dr. Henry Jekyll.” Utterson could not trust his eyes. Yes, it was disappearance; here again, as in the mad will which he had long ago restored to its author, here again were the idea of a disappearance and the name of Henry Jekyll bracketed. But in the will, that idea had sprung from the sinister suggestion of the man Hyde; it was set there with a purpose all too plain and horrible. Written by the hand of Lanyon, what should it mean? A great curiosity came on the trustee, to disregard the prohibition and dive at once to the bottom of these mysteries; but professional honour and faith to his dead friend were stringent obligations; and the packet slept in the inmost corner of his private safe.

It is one thing to mortify curiosity, another to conquer it; and it may be doubted if, from that day forth, Utterson desired the society of his surviving friend with the same eagerness. He thought of him kindly; but his thoughts were disquieted and fearful. He went to call indeed; but he was perhaps relieved to be denied admittance; perhaps, in his heart, he preferred to speak with Poole upon the doorstep and surrounded by the air and sounds of the open city, rather than to be admitted into that house of voluntary bondage, and to sit and speak with its inscrutable recluse. Poole had, indeed, no very pleasant news to communicate. The doctor, it appeared, now more than ever confined himself to the cabinet over the laboratory, where he would sometimes even sleep; he was out of spirits, he had grown very silent, he did not read; it seemed as if he had something on his mind. Utterson became so used to the unvarying character of these reports, that he fell off little by little in the frequency of his visits.$kitap$, 696) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 6, $kitap$Incident at the Window$kitap$, $kitap$It chanced on Sunday, when Mr. Utterson was on his usual walk with Mr. Enfield, that their way lay once again through the by-street; and that when they came in front of the door, both stopped to gaze on it.

“Well,” said Enfield, “that story’s at an end at least. We shall never see more of Mr. Hyde.”

“I hope not,” said Utterson. “Did I ever tell you that I once saw him, and shared your feeling of repulsion?”

“It was impossible to do the one without the other,” returned Enfield. “And by the way, what an ass you must have thought me, not to know that this was a back way to Dr. Jekyll’s! It was partly your own fault that I found it out, even when I did.”

“So you found it out, did you?” said Utterson. “But if that be so, we may step into the court and take a look at the windows. To tell you the truth, I am uneasy about poor Jekyll; and even outside, I feel as if the presence of a friend might do him good.”

The court was very cool and a little damp, and full of premature twilight, although the sky, high up overhead, was still bright with sunset. The middle one of the three windows was half-way open; and sitting close beside it, taking the air with an infinite sadness of mien, like some disconsolate prisoner, Utterson saw Dr. Jekyll.

“What! Jekyll! Jekyll!” he cried. “I trust you are better.”

“I am very low, Utterson,” replied the doctor drearily, “very low. It will not last long, thank God.”

“You stay too much indoors,” said the lawyer. “You should be out, whipping up the circulation like Mr. Enfield and me. (This is my cousin—Mr. Enfield—Dr. Jekyll.) Come now; get your hat and take a quick turn with us.”

“You are very good,” sighed the other. “I should like to very much; but no, no, no, it is quite impossible; I dare not. But indeed, Utterson, I am very glad to see you; this is really a great pleasure; I would ask you and Mr. Enfield up, but the place is really not fit.”

“Why, then,” said the lawyer, good-naturedly, “the best thing we can do is to stay down here and speak with you from where we are.”

“That is just what I was about to venture to propose,” returned the doctor with a smile. But the words were hardly uttered, before the smile was struck out of his face and succeeded by an expression of such abject terror and despair, as froze the very blood of the two gentlemen below. They saw it but for a glimpse for the window was instantly thrust down; but that glimpse had been sufficient, and they turned and left the court without a word. In silence, too, they traversed the by-street; and it was not until they had come into a neighbouring thoroughfare, where even upon a Sunday there were still some stirrings of life, that Mr. Utterson at last turned and looked at his companion. They were both pale; and there was an answering horror in their eyes.

“God forgive us, God forgive us,” said Mr. Utterson.

But Mr. Enfield only nodded his head very seriously, and walked on once more in silence.$kitap$, 256) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 7, $kitap$The Last Night$kitap$, $kitap$Mr. Utterson was sitting by his fireside one evening after dinner, when he was surprised to receive a visit from Poole.

“Bless me, Poole, what brings you here?” he cried; and then taking a second look at him, “What ails you?” he added; “is the doctor ill?”

“Mr. Utterson,” said the man, “there is something wrong.”

“Take a seat, and here is a glass of wine for you,” said the lawyer. “Now, take your time, and tell me plainly what you want.”

“You know the doctor’s ways, sir,” replied Poole, “and how he shuts himself up. Well, he’s shut up again in the cabinet; and I don’t like it, sir—I wish I may die if I like it. Mr. Utterson, sir, I’m afraid.”

“Now, my good man,” said the lawyer, “be explicit. What are you afraid of?”

“I’ve been afraid for about a week,” returned Poole, doggedly disregarding the question, “and I can bear it no more.”

The man’s appearance amply bore out his words; his manner was altered for the worse; and except for the moment when he had first announced his terror, he had not once looked the lawyer in the face. Even now, he sat with the glass of wine untasted on his knee, and his eyes directed to a corner of the floor. “I can bear it no more,” he repeated.

“Come,” said the lawyer, “I see you have some good reason, Poole; I see there is something seriously amiss. Try to tell me what it is.”

“I think there’s been foul play,” said Poole, hoarsely.

“Foul play!” cried the lawyer, a good deal frightened and rather inclined to be irritated in consequence. “What foul play! What does the man mean?”

“I daren’t say, sir,” was the answer; “but will you come along with me and see for yourself?”

Mr. Utterson’s only answer was to rise and get his hat and greatcoat; but he observed with wonder the greatness of the relief that appeared upon the butler’s face, and perhaps with no less, that the wine was still untasted when he set it down to follow.

It was a wild, cold, seasonable night of March, with a pale moon, lying on her back as though the wind had tilted her, and flying wrack of the most diaphanous and lawny texture. The wind made talking difficult, and flecked the blood into the face. It seemed to have swept the streets unusually bare of passengers, besides; for Mr. Utterson thought he had never seen that part of London so deserted. He could have wished it otherwise; never in his life had he been conscious of so sharp a wish to see and touch his fellow-creatures; for struggle as he might, there was borne in upon his mind a crushing anticipation of calamity. The square, when they got there, was full of wind and dust, and the thin trees in the garden were lashing themselves along the railing. Poole, who had kept all the way a pace or two ahead, now pulled up in the middle of the pavement, and in spite of the biting weather, took off his hat and mopped his brow with a red pocket-handkerchief. But for all the hurry of his coming, these were not the dews of exertion that he wiped away, but the moisture of some strangling anguish; for his face was white and his voice, when he spoke, harsh and broken.

“Well, sir,” he said, “here we are, and God grant there be nothing wrong.”

“Amen, Poole,” said the lawyer.

Thereupon the servant knocked in a very guarded manner; the door was opened on the chain; and a voice asked from within, “Is that you, Poole?”

“It’s all right,” said Poole. “Open the door.”

The hall, when they entered it, was brightly lighted up; the fire was built high; and about the hearth the whole of the servants, men and women, stood huddled together like a flock of sheep. At the sight of Mr. Utterson, the housemaid broke into hysterical whimpering; and the cook, crying out “Bless God! it’s Mr. Utterson,” ran forward as if to take him in her arms.

“What, what? Are you all here?” said the lawyer peevishly. “Very irregular, very unseemly; your master would be far from pleased.”

“They’re all afraid,” said Poole.

Blank silence followed, no one protesting; only the maid lifted her voice and now wept loudly.

“Hold your tongue!” Poole said to her, with a ferocity of accent that testified to his own jangled nerves; and indeed, when the girl had so suddenly raised the note of her lamentation, they had all started and turned towards the inner door with faces of dreadful expectation. “And now,” continued the butler, addressing the knife-boy, “reach me a candle, and we’ll get this through hands at once.” And then he begged Mr. Utterson to follow him, and led the way to the back garden.

“Now, sir,” said he, “you come as gently as you can. I want you to hear, and I don’t want you to be heard. And see here, sir, if by any chance he was to ask you in, don’t go.”

Mr. Utterson’s nerves, at this unlooked-for termination, gave a jerk that nearly threw him from his balance; but he recollected his courage and followed the butler into the laboratory building through the surgical theatre, with its lumber of crates and bottles, to the foot of the stair. Here Poole motioned him to stand on one side and listen; while he himself, setting down the candle and making a great and obvious call on his resolution, mounted the steps and knocked with a somewhat uncertain hand on the red baize of the cabinet door.

“Mr. Utterson, sir, asking to see you,” he called; and even as he did so, once more violently signed to the lawyer to give ear.

A voice answered from within: “Tell him I cannot see anyone,” it said complainingly.

“Thank you, sir,” said Poole, with a note of something like triumph in his voice; and taking up his candle, he led Mr. Utterson back across the yard and into the great kitchen, where the fire was out and the beetles were leaping on the floor.

“Sir,” he said, looking Mr. Utterson in the eyes, “Was that my master’s voice?”

“It seems much changed,” replied the lawyer, very pale, but giving look for look.

“Changed? Well, yes, I think so,” said the butler. “Have I been twenty years in this man’s house, to be deceived about his voice? No, sir; master’s made away with; he was made away with eight days ago, when we heard him cry out upon the name of God; and who’s in there instead of him, and why it stays there, is a thing that cries to Heaven, Mr. Utterson!”

“That is a very strange tale, Poole; this is rather a wild tale my man,” said Mr. Utterson, biting his finger. “Suppose it were as you suppose, supposing Dr. Jekyll to have been—well, murdered, what could induce the murderer to stay? That won’t hold water; it doesn’t commend itself to reason.”

“Well, Mr. Utterson, you are a hard man to satisfy, but I’ll do it yet,” said Poole. “All this last week (you must know) him, or it, whatever it is that lives in that cabinet, has been crying night and day for some sort of medicine and cannot get it to his mind. It was sometimes his way—the master’s, that is—to write his orders on a sheet of paper and throw it on the stair. We’ve had nothing else this week back; nothing but papers, and a closed door, and the very meals left there to be smuggled in when nobody was looking. Well, sir, every day, ay, and twice and thrice in the same day, there have been orders and complaints, and I have been sent flying to all the wholesale chemists in town. Every time I brought the stuff back, there would be another paper telling me to return it, because it was not pure, and another order to a different firm. This drug is wanted bitter bad, sir, whatever for.”

“Have you any of these papers?” asked Mr. Utterson.

Poole felt in his pocket and handed out a crumpled note, which the lawyer, bending nearer to the candle, carefully examined. Its contents ran thus: “Dr. Jekyll presents his compliments to Messrs. Maw. He assures them that their last sample is impure and quite useless for his present purpose. In the year 18—, Dr. J. purchased a somewhat large quantity from Messrs. M. He now begs them to search with most sedulous care, and should any of the same quality be left, forward it to him at once. Expense is no consideration. The importance of this to Dr. J. can hardly be exaggerated.” So far the letter had run composedly enough, but here with a sudden splutter of the pen, the writer’s emotion had broken loose. “For God’s sake,” he added, “find me some of the old.”

“This is a strange note,” said Mr. Utterson; and then sharply, “How do you come to have it open?”

“The man at Maw’s was main angry, sir, and he threw it back to me like so much dirt,” returned Poole.

“This is unquestionably the doctor’s hand, do you know?” resumed the lawyer.

“I thought it looked like it,” said the servant rather sulkily; and then, with another voice, “But what matters hand of write?” he said. “I’ve seen him!”

“Seen him?” repeated Mr. Utterson. “Well?”

“That’s it!” said Poole. “It was this way. I came suddenly into the theatre from the garden. It seems he had slipped out to look for this drug or whatever it is; for the cabinet door was open, and there he was at the far end of the room digging among the crates. He looked up when I came in, gave a kind of cry, and whipped upstairs into the cabinet. It was but for one minute that I saw him, but the hair stood upon my head like quills. Sir, if that was my master, why had he a mask upon his face? If it was my master, why did he cry out like a rat, and run from me? I have served him long enough. And then...” The man paused and passed his hand over his face.

“These are all very strange circumstances,” said Mr. Utterson, “but I think I begin to see daylight. Your master, Poole, is plainly seized with one of those maladies that both torture and deform the sufferer; hence, for aught I know, the alteration of his voice; hence the mask and the avoidance of his friends; hence his eagerness to find this drug, by means of which the poor soul retains some hope of ultimate recovery—God grant that he be not deceived! There is my explanation; it is sad enough, Poole, ay, and appalling to consider; but it is plain and natural, hangs well together, and delivers us from all exorbitant alarms.”

“Sir,” said the butler, turning to a sort of mottled pallor, “that thing was not my master, and there’s the truth. My master”—here he looked round him and began to whisper—“is a tall, fine build of a man, and this was more of a dwarf.” Utterson attempted to protest. “O, sir,” cried Poole, “do you think I do not know my master after twenty years? Do you think I do not know where his head comes to in the cabinet door, where I saw him every morning of my life? No, sir, that thing in the mask was never Dr. Jekyll—God knows what it was, but it was never Dr. Jekyll; and it is the belief of my heart that there was murder done.”

“Poole,” replied the lawyer, “if you say that, it will become my duty to make certain. Much as I desire to spare your master’s feelings, much as I am puzzled by this note which seems to prove him to be still alive, I shall consider it my duty to break in that door.”

“Ah, Mr. Utterson, that’s talking!” cried the butler.

“And now comes the second question,” resumed Utterson: “Who is going to do it?”

“Why, you and me, sir,” was the undaunted reply.

“That’s very well said,” returned the lawyer; “and whatever comes of it, I shall make it my business to see you are no loser.”

“There is an axe in the theatre,” continued Poole; “and you might take the kitchen poker for yourself.”

The lawyer took that rude but weighty instrument into his hand, and balanced it. “Do you know, Poole,” he said, looking up, “that you and I are about to place ourselves in a position of some peril?”

“You may say so, sir, indeed,” returned the butler.

“It is well, then that we should be frank,” said the other. “We both think more than we have said; let us make a clean breast. This masked figure that you saw, did you recognise it?”

“Well, sir, it went so quick, and the creature was so doubled up, that I could hardly swear to that,” was the answer. “But if you mean, was it Mr. Hyde?—why, yes, I think it was! You see, it was much of the same bigness; and it had the same quick, light way with it; and then who else could have got in by the laboratory door? You have not forgot, sir, that at the time of the murder he had still the key with him? But that’s not all. I don’t know, Mr. Utterson, if you ever met this Mr. Hyde?”

“Yes,” said the lawyer, “I once spoke with him.”

“Then you must know as well as the rest of us that there was something queer about that gentleman—something that gave a man a turn—I don’t know rightly how to say it, sir, beyond this: that you felt in your marrow kind of cold and thin.”

“I own I felt something of what you describe,” said Mr. Utterson.

“Quite so, sir,” returned Poole. “Well, when that masked thing like a monkey jumped from among the chemicals and whipped into the cabinet, it went down my spine like ice. O, I know it’s not evidence, Mr. Utterson; I’m book-learned enough for that; but a man has his feelings, and I give you my bible-word it was Mr. Hyde!”

“Ay, ay,” said the lawyer. “My fears incline to the same point. Evil, I fear, founded—evil was sure to come—of that connection. Ay truly, I believe you; I believe poor Harry is killed; and I believe his murderer (for what purpose, God alone can tell) is still lurking in his victim’s room. Well, let our name be vengeance. Call Bradshaw.”

The footman came at the summons, very white and nervous.

“Pull yourself together, Bradshaw,” said the lawyer. “This suspense, I know, is telling upon all of you; but it is now our intention to make an end of it. Poole, here, and I are going to force our way into the cabinet. If all is well, my shoulders are broad enough to bear the blame. Meanwhile, lest anything should really be amiss, or any malefactor seek to escape by the back, you and the boy must go round the corner with a pair of good sticks and take your post at the laboratory door. We give you ten minutes to get to your stations.”

As Bradshaw left, the lawyer looked at his watch. “And now, Poole, let us get to ours,” he said; and taking the poker under his arm, led the way into the yard. The scud had banked over the moon, and it was now quite dark. The wind, which only broke in puffs and draughts into that deep well of building, tossed the light of the candle to and fro about their steps, until they came into the shelter of the theatre, where they sat down silently to wait. London hummed solemnly all around; but nearer at hand, the stillness was only broken by the sounds of a footfall moving to and fro along the cabinet floor.

“So it will walk all day, sir,” whispered Poole; “ay, and the better part of the night. Only when a new sample comes from the chemist, there’s a bit of a break. Ah, it’s an ill conscience that’s such an enemy to rest! Ah, sir, there’s blood foully shed in every step of it! But hark again, a little closer—put your heart in your ears, Mr. Utterson, and tell me, is that the doctor’s foot?”

The steps fell lightly and oddly, with a certain swing, for all they went so slowly; it was different indeed from the heavy creaking tread of Henry Jekyll. Utterson sighed. “Is there never anything else?” he asked.

Poole nodded. “Once,” he said. “Once I heard it weeping!”

“Weeping? how that?” said the lawyer, conscious of a sudden chill of horror.

“Weeping like a woman or a lost soul,” said the butler. “I came away with that upon my heart, that I could have wept too.”

But now the ten minutes drew to an end. Poole disinterred the axe from under a stack of packing straw; the candle was set upon the nearest table to light them to the attack; and they drew near with bated breath to where that patient foot was still going up and down, up and down, in the quiet of the night.

“Jekyll,” cried Utterson, with a loud voice, “I demand to see you.” He paused a moment, but there came no reply. “I give you fair warning, our suspicions are aroused, and I must and shall see you,” he resumed; “if not by fair means, then by foul—if not of your consent, then by brute force!”

“Utterson,” said the voice, “for God’s sake, have mercy!”

“Ah, that’s not Jekyll’s voice—it’s Hyde’s!” cried Utterson. “Down with the door, Poole!”

Poole swung the axe over his shoulder; the blow shook the building, and the red baize door leaped against the lock and hinges. A dismal screech, as of mere animal terror, rang from the cabinet. Up went the axe again, and again the panels crashed and the frame bounded; four times the blow fell; but the wood was tough and the fittings were of excellent workmanship; and it was not until the fifth, that the lock burst and the wreck of the door fell inwards on the carpet.

The besiegers, appalled by their own riot and the stillness that had succeeded, stood back a little and peered in. There lay the cabinet before their eyes in the quiet lamplight, a good fire glowing and chattering on the hearth, the kettle singing its thin strain, a drawer or two open, papers neatly set forth on the business table, and nearer the fire, the things laid out for tea; the quietest room, you would have said, and, but for the glazed presses full of chemicals, the most commonplace that night in London.

Right in the middle there lay the body of a man sorely contorted and still twitching. They drew near on tiptoe, turned it on his back and beheld the face of Edward Hyde. He was dressed in clothes far too large for him, clothes of the doctor’s bigness; the cords of his face still moved with a semblance of life, but life was quite gone; and by the crushed phial in the hand and the strong smell of kernels that hung upon the air, Utterson knew that he was looking on the body of a self-destroyer.

“We have come too late,” he said sternly, “whether to save or punish. Hyde is gone to his account; and it only remains for us to find the body of your master.”

The far greater proportion of the building was occupied by the theatre, which filled almost the whole ground storey and was lighted from above, and by the cabinet, which formed an upper storey at one end and looked upon the court. A corridor joined the theatre to the door on the by-street; and with this the cabinet communicated separately by a second flight of stairs. There were besides a few dark closets and a spacious cellar. All these they now thoroughly examined. Each closet needed but a glance, for all were empty, and all, by the dust that fell from their doors, had stood long unopened. The cellar, indeed, was filled with crazy lumber, mostly dating from the times of the surgeon who was Jekyll’s predecessor; but even as they opened the door they were advertised of the uselessness of further search, by the fall of a perfect mat of cobweb which had for years sealed up the entrance. Nowhere was there any trace of Henry Jekyll, dead or alive.

Poole stamped on the flags of the corridor. “He must be buried here,” he said, hearkening to the sound.

“Or he may have fled,” said Utterson, and he turned to examine the door in the by-street. It was locked; and lying near by on the flags, they found the key, already stained with rust.

“This does not look like use,” observed the lawyer.

“Use!” echoed Poole. “Do you not see, sir, it is broken? much as if a man had stamped on it.”

“Ay,” continued Utterson, “and the fractures, too, are rusty.” The two men looked at each other with a scare. “This is beyond me, Poole,” said the lawyer. “Let us go back to the cabinet.”

They mounted the stair in silence, and still with an occasional awestruck glance at the dead body, proceeded more thoroughly to examine the contents of the cabinet. At one table, there were traces of chemical work, various measured heaps of some white salt being laid on glass saucers, as though for an experiment in which the unhappy man had been prevented.

“That is the same drug that I was always bringing him,” said Poole; and even as he spoke, the kettle with a startling noise boiled over.

This brought them to the fireside, where the easy-chair was drawn cosily up, and the tea things stood ready to the sitter’s elbow, the very sugar in the cup. There were several books on a shelf; one lay beside the tea things open, and Utterson was amazed to find it a copy of a pious work, for which Jekyll had several times expressed a great esteem, annotated, in his own hand with startling blasphemies.

Next, in the course of their review of the chamber, the searchers came to the cheval-glass, into whose depths they looked with an involuntary horror. But it was so turned as to show them nothing but the rosy glow playing on the roof, the fire sparkling in a hundred repetitions along the glazed front of the presses, and their own pale and fearful countenances stooping to look in.

“This glass has seen some strange things, sir,” whispered Poole.

“And surely none stranger than itself,” echoed the lawyer in the same tones. “For what did Jekyll”—he caught himself up at the word with a start, and then conquering the weakness—“what could Jekyll want with it?” he said.

“You may say that!” said Poole.

Next they turned to the business table. On the desk, among the neat array of papers, a large envelope was uppermost, and bore, in the doctor’s hand, the name of Mr. Utterson. The lawyer unsealed it, and several enclosures fell to the floor. The first was a will, drawn in the same eccentric terms as the one which he had returned six months before, to serve as a testament in case of death and as a deed of gift in case of disappearance; but in place of the name of Edward Hyde, the lawyer, with indescribable amazement read the name of Gabriel John Utterson. He looked at Poole, and then back at the paper, and last of all at the dead malefactor stretched upon the carpet.

“My head goes round,” he said. “He has been all these days in possession; he had no cause to like me; he must have raged to see himself displaced; and he has not destroyed this document.”

He caught up the next paper; it was a brief note in the doctor’s hand and dated at the top. “O Poole!” the lawyer cried, “he was alive and here this day. He cannot have been disposed of in so short a space; he must be still alive, he must have fled! And then, why fled? and how? and in that case, can we venture to declare this suicide? O, we must be careful. I foresee that we may yet involve your master in some dire catastrophe.”

“Why don’t you read it, sir?” asked Poole.

“Because I fear,” replied the lawyer solemnly. “God grant I have no cause for it!” And with that he brought the paper to his eyes and read as follows:

“My dear Utterson,—When this shall fall into your hands, I shall have disappeared, under what circumstances I have not the penetration to foresee, but my instinct and all the circumstances of my nameless situation tell me that the end is sure and must be early. Go then, and first read the narrative which Lanyon warned me he was to place in your hands; and if you care to hear more, turn to the confession of

“Your unworthy and unhappy friend,

“HENRY JEKYLL.”

“There was a third enclosure?” asked Utterson.

“Here, sir,” said Poole, and gave into his hands a considerable packet sealed in several places.

The lawyer put it in his pocket. “I would say nothing of this paper. If your master has fled or is dead, we may at least save his credit. It is now ten; I must go home and read these documents in quiet; but I shall be back before midnight, when we shall send for the police.”

They went out, locking the door of the theatre behind them; and Utterson, once more leaving the servants gathered about the fire in the hall, trudged back to his office to read the two narratives in which this mystery was now to be explained.$kitap$, 2048) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 8, $kitap$Dr Lanyon’s Narrative$kitap$, $kitap$On the ninth of January, now four days ago, I received by the evening delivery a registered envelope, addressed in the hand of my colleague and old school companion, Henry Jekyll. I was a good deal surprised by this; for we were by no means in the habit of correspondence; I had seen the man, dined with him, indeed, the night before; and I could imagine nothing in our intercourse that should justify formality of registration. The contents increased my wonder; for this is how the letter ran:

“10_th December_, 18—.

“Dear Lanyon,—You are one of my oldest friends; and although we may have differed at times on scientific questions, I cannot remember, at least on my side, any break in our affection. There was never a day when, if you had said to me, ‘Jekyll, my life, my honour, my reason, depend upon you,’ I would not have sacrificed my left hand to help you. Lanyon, my life, my honour, my reason, are all at your mercy; if you fail me to-night, I am lost. You might suppose, after this preface, that I am going to ask you for something dishonourable to grant. Judge for yourself.

“I want you to postpone all other engagements for to-night—ay, even if you were summoned to the bedside of an emperor; to take a cab, unless your carriage should be actually at the door; and with this letter in your hand for consultation, to drive straight to my house. Poole, my butler, has his orders; you will find him waiting your arrival with a locksmith. The door of my cabinet is then to be forced; and you are to go in alone; to open the glazed press (letter E) on the left hand, breaking the lock if it be shut; and to draw out, with all its contents as they stand, the fourth drawer from the top or (which is the same thing) the third from the bottom. In my extreme distress of mind, I have a morbid fear of misdirecting you; but even if I am in error, you may know the right drawer by its contents: some powders, a phial and a paper book. This drawer I beg of you to carry back with you to Cavendish Square exactly as it stands.

“That is the first part of the service: now for the second. You should be back, if you set out at once on the receipt of this, long before midnight; but I will leave you that amount of margin, not only in the fear of one of those obstacles that can neither be prevented nor foreseen, but because an hour when your servants are in bed is to be preferred for what will then remain to do. At midnight, then, I have to ask you to be alone in your consulting room, to admit with your own hand into the house a man who will present himself in my name, and to place in his hands the drawer that you will have brought with you from my cabinet. Then you will have played your part and earned my gratitude completely. Five minutes afterwards, if you insist upon an explanation, you will have understood that these arrangements are of capital importance; and that by the neglect of one of them, fantastic as they must appear, you might have charged your conscience with my death or the shipwreck of my reason.

“Confident as I am that you will not trifle with this appeal, my heart sinks and my hand trembles at the bare thought of such a possibility. Think of me at this hour, in a strange place, labouring under a blackness of distress that no fancy can exaggerate, and yet well aware that, if you will but punctually serve me, my troubles will roll away like a story that is told. Serve me, my dear Lanyon and save

“Your friend,

“H.J.

“P.S.—I had already sealed this up when a fresh terror struck upon my soul. It is possible that the post-office may fail me, and this letter not come into your hands until to-morrow morning. In that case, dear Lanyon, do my errand when it shall be most convenient for you in the course of the day; and once more expect my messenger at midnight. It may then already be too late; and if that night passes without event, you will know that you have seen the last of Henry Jekyll.”

Upon the reading of this letter, I made sure my colleague was insane; but till that was proved beyond the possibility of doubt, I felt bound to do as he requested. The less I understood of this farrago, the less I was in a position to judge of its importance; and an appeal so worded could not be set aside without a grave responsibility. I rose accordingly from table, got into a hansom, and drove straight to Jekyll’s house. The butler was awaiting my arrival; he had received by the same post as mine a registered letter of instruction, and had sent at once for a locksmith and a carpenter. The tradesmen came while we were yet speaking; and we moved in a body to old Dr. Denman’s surgical theatre, from which (as you are doubtless aware) Jekyll’s private cabinet is most conveniently entered. The door was very strong, the lock excellent; the carpenter avowed he would have great trouble and have to do much damage, if force were to be used; and the locksmith was near despair. But this last was a handy fellow, and after two hour’s work, the door stood open. The press marked E was unlocked; and I took out the drawer, had it filled up with straw and tied in a sheet, and returned with it to Cavendish Square.

Here I proceeded to examine its contents. The powders were neatly enough made up, but not with the nicety of the dispensing chemist; so that it was plain they were of Jekyll’s private manufacture; and when I opened one of the wrappers I found what seemed to me a simple crystalline salt of a white colour. The phial, to which I next turned my attention, might have been about half full of a blood-red liquor, which was highly pungent to the sense of smell and seemed to me to contain phosphorus and some volatile ether. At the other ingredients I could make no guess. The book was an ordinary version book and contained little but a series of dates. These covered a period of many years, but I observed that the entries ceased nearly a year ago and quite abruptly. Here and there a brief remark was appended to a date, usually no more than a single word: “double” occurring perhaps six times in a total of several hundred entries; and once very early in the list and followed by several marks of exclamation, “total failure!!!” All this, though it whetted my curiosity, told me little that was definite. Here were a phial of some salt, and the record of a series of experiments that had led (like too many of Jekyll’s investigations) to no end of practical usefulness. How could the presence of these articles in my house affect either the honour, the sanity, or the life of my flighty colleague? If his messenger could go to one place, why could he not go to another? And even granting some impediment, why was this gentleman to be received by me in secret? The more I reflected the more convinced I grew that I was dealing with a case of cerebral disease; and though I dismissed my servants to bed, I loaded an old revolver, that I might be found in some posture of self-defence.

Twelve o’clock had scarce rung out over London, ere the knocker sounded very gently on the door. I went myself at the summons, and found a small man crouching against the pillars of the portico.

“Are you come from Dr. Jekyll?” I asked.

He told me “yes” by a constrained gesture; and when I had bidden him enter, he did not obey me without a searching backward glance into the darkness of the square. There was a policeman not far off, advancing with his bull’s eye open; and at the sight, I thought my visitor started and made greater haste.

These particulars struck me, I confess, disagreeably; and as I followed him into the bright light of the consulting room, I kept my hand ready on my weapon. Here, at last, I had a chance of clearly seeing him. I had never set eyes on him before, so much was certain. He was small, as I have said; I was struck besides with the shocking expression of his face, with his remarkable combination of great muscular activity and great apparent debility of constitution, and—last but not least—with the odd, subjective disturbance caused by his neighbourhood. This bore some resemblance to incipient rigour, and was accompanied by a marked sinking of the pulse. At the time, I set it down to some idiosyncratic, personal distaste, and merely wondered at the acuteness of the symptoms; but I have since had reason to believe the cause to lie much deeper in the nature of man, and to turn on some nobler hinge than the principle of hatred.

This person (who had thus, from the first moment of his entrance, struck in me what I can only describe as a disgustful curiosity) was dressed in a fashion that would have made an ordinary person laughable; his clothes, that is to say, although they were of rich and sober fabric, were enormously too large for him in every measurement—the trousers hanging on his legs and rolled up to keep them from the ground, the waist of the coat below his haunches, and the collar sprawling wide upon his shoulders. Strange to relate, this ludicrous accoutrement was far from moving me to laughter. Rather, as there was something abnormal and misbegotten in the very essence of the creature that now faced me—something seizing, surprising and revolting—this fresh disparity seemed but to fit in with and to reinforce it; so that to my interest in the man’s nature and character, there was added a curiosity as to his origin, his life, his fortune and status in the world.

These observations, though they have taken so great a space to be set down in, were yet the work of a few seconds. My visitor was, indeed, on fire with sombre excitement.

“Have you got it?” he cried. “Have you got it?” And so lively was his impatience that he even laid his hand upon my arm and sought to shake me.

I put him back, conscious at his touch of a certain icy pang along my blood. “Come, sir,” said I. “You forget that I have not yet the pleasure of your acquaintance. Be seated, if you please.” And I showed him an example, and sat down myself in my customary seat and with as fair an imitation of my ordinary manner to a patient, as the lateness of the hour, the nature of my preoccupations, and the horror I had of my visitor, would suffer me to muster.

“I beg your pardon, Dr. Lanyon,” he replied civilly enough. “What you say is very well founded; and my impatience has shown its heels to my politeness. I come here at the instance of your colleague, Dr. Henry Jekyll, on a piece of business of some moment; and I understood...” He paused and put his hand to his throat, and I could see, in spite of his collected manner, that he was wrestling against the approaches of the hysteria—“I understood, a drawer...”

But here I took pity on my visitor’s suspense, and some perhaps on my own growing curiosity.

“There it is, sir,” said I, pointing to the drawer, where it lay on the floor behind a table and still covered with the sheet.

He sprang to it, and then paused, and laid his hand upon his heart; I could hear his teeth grate with the convulsive action of his jaws; and his face was so ghastly to see that I grew alarmed both for his life and reason.

“Compose yourself,” said I.

He turned a dreadful smile to me, and as if with the decision of despair, plucked away the sheet. At sight of the contents, he uttered one loud sob of such immense relief that I sat petrified. And the next moment, in a voice that was already fairly well under control, “Have you a graduated glass?” he asked.

I rose from my place with something of an effort and gave him what he asked.

He thanked me with a smiling nod, measured out a few minims of the red tincture and added one of the powders. The mixture, which was at first of a reddish hue, began, in proportion as the crystals melted, to brighten in colour, to effervesce audibly, and to throw off small fumes of vapour. Suddenly and at the same moment, the ebullition ceased and the compound changed to a dark purple, which faded again more slowly to a watery green. My visitor, who had watched these metamorphoses with a keen eye, smiled, set down the glass upon the table, and then turned and looked upon me with an air of scrutiny.

“And now,” said he, “to settle what remains. Will you be wise? will you be guided? will you suffer me to take this glass in my hand and to go forth from your house without further parley? or has the greed of curiosity too much command of you? Think before you answer, for it shall be done as you decide. As you decide, you shall be left as you were before, and neither richer nor wiser, unless the sense of service rendered to a man in mortal distress may be counted as a kind of riches of the soul. Or, if you shall so prefer to choose, a new province of knowledge and new avenues to fame and power shall be laid open to you, here, in this room, upon the instant; and your sight shall be blasted by a prodigy to stagger the unbelief of Satan.”

“Sir,” said I, affecting a coolness that I was far from truly possessing, “you speak enigmas, and you will perhaps not wonder that I hear you with no very strong impression of belief. But I have gone too far in the way of inexplicable services to pause before I see the end.”

“It is well,” replied my visitor. “Lanyon, you remember your vows: what follows is under the seal of our profession. And now, you who have so long been bound to the most narrow and material views, you who have denied the virtue of transcendental medicine, you who have derided your superiors—behold!”

He put the glass to his lips and drank at one gulp. A cry followed; he reeled, staggered, clutched at the table and held on, staring with injected eyes, gasping with open mouth; and as I looked there came, I thought, a change—he seemed to swell—his face became suddenly black and the features seemed to melt and alter—and the next moment, I had sprung to my feet and leaped back against the wall, my arms raised to shield me from that prodigy, my mind submerged in terror.

“O God!” I screamed, and “O God!” again and again; for there before my eyes—pale and shaken, and half fainting, and groping before him with his hands, like a man restored from death—there stood Henry Jekyll!

What he told me in the next hour, I cannot bring my mind to set on paper. I saw what I saw, I heard what I heard, and my soul sickened at it; and yet now when that sight has faded from my eyes, I ask myself if I believe it, and I cannot answer. My life is shaken to its roots; sleep has left me; the deadliest terror sits by me at all hours of the day and night; and I feel that my days are numbered, and that I must die; and yet I shall die incredulous. As for the moral turpitude that man unveiled to me, even with tears of penitence, I cannot, even in memory, dwell on it without a start of horror. I will say but one thing, Utterson, and that (if you can bring your mind to credit it) will be more than enough. The creature who crept into my house that night was, on Jekyll’s own confession, known by the name of Hyde and hunted for in every corner of the land as the murderer of Carew.

HASTIE LANYON.$kitap$, 1304) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jekyll-hyde', 'en', 9, $kitap$Henry Jekyll’s Full Statement of the Case$kitap$, $kitap$I was born in the year 18— to a large fortune, endowed besides with excellent parts, inclined by nature to industry, fond of the respect of the wise and good among my fellowmen, and thus, as might have been supposed, with every guarantee of an honourable and distinguished future. And indeed the worst of my faults was a certain impatient gaiety of disposition, such as has made the happiness of many, but such as I found it hard to reconcile with my imperious desire to carry my head high, and wear a more than commonly grave countenance before the public. Hence it came about that I concealed my pleasures; and that when I reached years of reflection, and began to look round me and take stock of my progress and position in the world, I stood already committed to a profound duplicity of life. Many a man would have even blazoned such irregularities as I was guilty of; but from the high views that I had set before me, I regarded and hid them with an almost morbid sense of shame. It was thus rather the exacting nature of my aspirations than any particular degradation in my faults, that made me what I was, and, with even a deeper trench than in the majority of men, severed in me those provinces of good and ill which divide and compound man’s dual nature. In this case, I was driven to reflect deeply and inveterately on that hard law of life, which lies at the root of religion and is one of the most plentiful springs of distress. Though so profound a double-dealer, I was in no sense a hypocrite; both sides of me were in dead earnest; I was no more myself when I laid aside restraint and plunged in shame, than when I laboured, in the eye of day, at the furtherance of knowledge or the relief of sorrow and suffering. And it chanced that the direction of my scientific studies, which led wholly towards the mystic and the transcendental, reacted and shed a strong light on this consciousness of the perennial war among my members. With every day, and from both sides of my intelligence, the moral and the intellectual, I thus drew steadily nearer to that truth, by whose partial discovery I have been doomed to such a dreadful shipwreck: that man is not truly one, but truly two. I say two, because the state of my own knowledge does not pass beyond that point. Others will follow, others will outstrip me on the same lines; and I hazard the guess that man will be ultimately known for a mere polity of multifarious, incongruous and independent denizens. I, for my part, from the nature of my life, advanced infallibly in one direction and in one direction only. It was on the moral side, and in my own person, that I learned to recognise the thorough and primitive duality of man; I saw that, of the two natures that contended in the field of my consciousness, even if I could rightly be said to be either, it was only because I was radically both; and from an early date, even before the course of my scientific discoveries had begun to suggest the most naked possibility of such a miracle, I had learned to dwell with pleasure, as a beloved daydream, on the thought of the separation of these elements. If each, I told myself, could be housed in separate identities, life would be relieved of all that was unbearable; the unjust might go his way, delivered from the aspirations and remorse of his more upright twin; and the just could walk steadfastly and securely on his upward path, doing the good things in which he found his pleasure, and no longer exposed to disgrace and penitence by the hands of this extraneous evil. It was the curse of mankind that these incongruous faggots were thus bound together—that in the agonised womb of consciousness, these polar twins should be continuously struggling. How, then were they dissociated?

I was so far in my reflections when, as I have said, a side light began to shine upon the subject from the laboratory table. I began to perceive more deeply than it has ever yet been stated, the trembling immateriality, the mistlike transience, of this seemingly so solid body in which we walk attired. Certain agents I found to have the power to shake and pluck back that fleshly vestment, even as a wind might toss the curtains of a pavilion. For two good reasons, I will not enter deeply into this scientific branch of my confession. First, because I have been made to learn that the doom and burthen of our life is bound for ever on man’s shoulders, and when the attempt is made to cast it off, it but returns upon us with more unfamiliar and more awful pressure. Second, because, as my narrative will make, alas! too evident, my discoveries were incomplete. Enough then, that I not only recognised my natural body from the mere aura and effulgence of certain of the powers that made up my spirit, but managed to compound a drug by which these powers should be dethroned from their supremacy, and a second form and countenance substituted, none the less natural to me because they were the expression, and bore the stamp, of lower elements in my soul.

I hesitated long before I put this theory to the test of practice. I knew well that I risked death; for any drug that so potently controlled and shook the very fortress of identity, might, by the least scruple of an overdose or at the least inopportunity in the moment of exhibition, utterly blot out that immaterial tabernacle which I looked to it to change. But the temptation of a discovery so singular and profound at last overcame the suggestions of alarm. I had long since prepared my tincture; I purchased at once, from a firm of wholesale chemists, a large quantity of a particular salt which I knew, from my experiments, to be the last ingredient required; and late one accursed night, I compounded the elements, watched them boil and smoke together in the glass, and when the ebullition had subsided, with a strong glow of courage, drank off the potion.

The most racking pangs succeeded: a grinding in the bones, deadly nausea, and a horror of the spirit that cannot be exceeded at the hour of birth or death. Then these agonies began swiftly to subside, and I came to myself as if out of a great sickness. There was something strange in my sensations, something indescribably new and, from its very novelty, incredibly sweet. I felt younger, lighter, happier in body; within I was conscious of a heady recklessness, a current of disordered sensual images running like a millrace in my fancy, a solution of the bonds of obligation, an unknown but not an innocent freedom of the soul. I knew myself, at the first breath of this new life, to be more wicked, tenfold more wicked, sold a slave to my original evil; and the thought, in that moment, braced and delighted me like wine. I stretched out my hands, exulting in the freshness of these sensations; and in the act, I was suddenly aware that I had lost in stature.

There was no mirror, at that date, in my room; that which stands beside me as I write, was brought there later on and for the very purpose of these transformations. The night however, was far gone into the morning—the morning, black as it was, was nearly ripe for the conception of the day—the inmates of my house were locked in the most rigorous hours of slumber; and I determined, flushed as I was with hope and triumph, to venture in my new shape as far as to my bedroom. I crossed the yard, wherein the constellations looked down upon me, I could have thought, with wonder, the first creature of that sort that their unsleeping vigilance had yet disclosed to them; I stole through the corridors, a stranger in my own house; and coming to my room, I saw for the first time the appearance of Edward Hyde.

I must here speak by theory alone, saying not that which I know, but that which I suppose to be most probable. The evil side of my nature, to which I had now transferred the stamping efficacy, was less robust and less developed than the good which I had just deposed. Again, in the course of my life, which had been, after all, nine tenths a life of effort, virtue and control, it had been much less exercised and much less exhausted. And hence, as I think, it came about that Edward Hyde was so much smaller, slighter and younger than Henry Jekyll. Even as good shone upon the countenance of the one, evil was written broadly and plainly on the face of the other. Evil besides (which I must still believe to be the lethal side of man) had left on that body an imprint of deformity and decay. And yet when I looked upon that ugly idol in the glass, I was conscious of no repugnance, rather of a leap of welcome. This, too, was myself. It seemed natural and human. In my eyes it bore a livelier image of the spirit, it seemed more express and single, than the imperfect and divided countenance I had been hitherto accustomed to call mine. And in so far I was doubtless right. I have observed that when I wore the semblance of Edward Hyde, none could come near to me at first without a visible misgiving of the flesh. This, as I take it, was because all human beings, as we meet them, are commingled out of good and evil: and Edward Hyde, alone in the ranks of mankind, was pure evil.

I lingered but a moment at the mirror: the second and conclusive experiment had yet to be attempted; it yet remained to be seen if I had lost my identity beyond redemption and must flee before daylight from a house that was no longer mine; and hurrying back to my cabinet, I once more prepared and drank the cup, once more suffered the pangs of dissolution, and came to myself once more with the character, the stature and the face of Henry Jekyll.

That night I had come to the fatal cross-roads. Had I approached my discovery in a more noble spirit, had I risked the experiment while under the empire of generous or pious aspirations, all must have been otherwise, and from these agonies of death and birth, I had come forth an angel instead of a fiend. The drug had no discriminating action; it was neither diabolical nor divine; it but shook the doors of the prisonhouse of my disposition; and like the captives of Philippi, that which stood within ran forth. At that time my virtue slumbered; my evil, kept awake by ambition, was alert and swift to seize the occasion; and the thing that was projected was Edward Hyde. Hence, although I had now two characters as well as two appearances, one was wholly evil, and the other was still the old Henry Jekyll, that incongruous compound of whose reformation and improvement I had already learned to despair. The movement was thus wholly toward the worse.

Even at that time, I had not conquered my aversion to the dryness of a life of study. I would still be merrily disposed at times; and as my pleasures were (to say the least) undignified, and I was not only well known and highly considered, but growing towards the elderly man, this incoherency of my life was daily growing more unwelcome. It was on this side that my new power tempted me until I fell in slavery. I had but to drink the cup, to doff at once the body of the noted professor, and to assume, like a thick cloak, that of Edward Hyde. I smiled at the notion; it seemed to me at the time to be humourous; and I made my preparations with the most studious care. I took and furnished that house in Soho, to which Hyde was tracked by the police; and engaged as a housekeeper a creature whom I knew well to be silent and unscrupulous. On the other side, I announced to my servants that a Mr. Hyde (whom I described) was to have full liberty and power about my house in the square; and to parry mishaps, I even called and made myself a familiar object, in my second character. I next drew up that will to which you so much objected; so that if anything befell me in the person of Dr. Jekyll, I could enter on that of Edward Hyde without pecuniary loss. And thus fortified, as I supposed, on every side, I began to profit by the strange immunities of my position.

Men have before hired bravos to transact their crimes, while their own person and reputation sat under shelter. I was the first that ever did so for his pleasures. I was the first that could plod in the public eye with a load of genial respectability, and in a moment, like a schoolboy, strip off these lendings and spring headlong into the sea of liberty. But for me, in my impenetrable mantle, the safety was complete. Think of it—I did not even exist! Let me but escape into my laboratory door, give me but a second or two to mix and swallow the draught that I had always standing ready; and whatever he had done, Edward Hyde would pass away like the stain of breath upon a mirror; and there in his stead, quietly at home, trimming the midnight lamp in his study, a man who could afford to laugh at suspicion, would be Henry Jekyll.

The pleasures which I made haste to seek in my disguise were, as I have said, undignified; I would scarce use a harder term. But in the hands of Edward Hyde, they soon began to turn toward the monstrous. When I would come back from these excursions, I was often plunged into a kind of wonder at my vicarious depravity. This familiar that I called out of my own soul, and sent forth alone to do his good pleasure, was a being inherently malign and villainous; his every act and thought centered on self; drinking pleasure with bestial avidity from any degree of torture to another; relentless like a man of stone. Henry Jekyll stood at times aghast before the acts of Edward Hyde; but the situation was apart from ordinary laws, and insidiously relaxed the grasp of conscience. It was Hyde, after all, and Hyde alone, that was guilty. Jekyll was no worse; he woke again to his good qualities seemingly unimpaired; he would even make haste, where it was possible, to undo the evil done by Hyde. And thus his conscience slumbered.

Into the details of the infamy at which I thus connived (for even now I can scarce grant that I committed it) I have no design of entering; I mean but to point out the warnings and the successive steps with which my chastisement approached. I met with one accident which, as it brought on no consequence, I shall no more than mention. An act of cruelty to a child aroused against me the anger of a passer-by, whom I recognised the other day in the person of your kinsman; the doctor and the child’s family joined him; there were moments when I feared for my life; and at last, in order to pacify their too just resentment, Edward Hyde had to bring them to the door, and pay them in a cheque drawn in the name of Henry Jekyll. But this danger was easily eliminated from the future, by opening an account at another bank in the name of Edward Hyde himself; and when, by sloping my own hand backward, I had supplied my double with a signature, I thought I sat beyond the reach of fate.

Some two months before the murder of Sir Danvers, I had been out for one of my adventures, had returned at a late hour, and woke the next day in bed with somewhat odd sensations. It was in vain I looked about me; in vain I saw the decent furniture and tall proportions of my room in the square; in vain that I recognised the pattern of the bed curtains and the design of the mahogany frame; something still kept insisting that I was not where I was, that I had not wakened where I seemed to be, but in the little room in Soho where I was accustomed to sleep in the body of Edward Hyde. I smiled to myself, and in my psychological way, began lazily to inquire into the elements of this illusion, occasionally, even as I did so, dropping back into a comfortable morning doze. I was still so engaged when, in one of my more wakeful moments, my eyes fell upon my hand. Now the hand of Henry Jekyll (as you have often remarked) was professional in shape and size; it was large, firm, white and comely. But the hand which I now saw, clearly enough, in the yellow light of a mid-London morning, lying half shut on the bedclothes, was lean, corded, knuckly, of a dusky pallor and thickly shaded with a swart growth of hair. It was the hand of Edward Hyde.

I must have stared upon it for near half a minute, sunk as I was in the mere stupidity of wonder, before terror woke up in my breast as sudden and startling as the crash of cymbals; and bounding from my bed I rushed to the mirror. At the sight that met my eyes, my blood was changed into something exquisitely thin and icy. Yes, I had gone to bed Henry Jekyll, I had awakened Edward Hyde. How was this to be explained? I asked myself; and then, with another bound of terror—how was it to be remedied? It was well on in the morning; the servants were up; all my drugs were in the cabinet—a long journey down two pair of stairs, through the back passage, across the open court and through the anatomical theatre, from where I was then standing horror-struck. It might indeed be possible to cover my face; but of what use was that, when I was unable to conceal the alteration in my stature? And then with an overpowering sweetness of relief, it came back upon my mind that the servants were already used to the coming and going of my second self. I had soon dressed, as well as I was able, in clothes of my own size: had soon passed through the house, where Bradshaw stared and drew back at seeing Mr. Hyde at such an hour and in such a strange array; and ten minutes later, Dr. Jekyll had returned to his own shape and was sitting down, with a darkened brow, to make a feint of breakfasting.

Small indeed was my appetite. This inexplicable incident, this reversal of my previous experience, seemed, like the Babylonian finger on the wall, to be spelling out the letters of my judgment; and I began to reflect more seriously than ever before on the issues and possibilities of my double existence. That part of me which I had the power of projecting, had lately been much exercised and nourished; it had seemed to me of late as though the body of Edward Hyde had grown in stature, as though (when I wore that form) I were conscious of a more generous tide of blood; and I began to spy a danger that, if this were much prolonged, the balance of my nature might be permanently overthrown, the power of voluntary change be forfeited, and the character of Edward Hyde become irrevocably mine. The power of the drug had not been always equally displayed. Once, very early in my career, it had totally failed me; since then I had been obliged on more than one occasion to double, and once, with infinite risk of death, to treble the amount; and these rare uncertainties had cast hitherto the sole shadow on my contentment. Now, however, and in the light of that morning’s accident, I was led to remark that whereas, in the beginning, the difficulty had been to throw off the body of Jekyll, it had of late gradually but decidedly transferred itself to the other side. All things therefore seemed to point to this; that I was slowly losing hold of my original and better self, and becoming slowly incorporated with my second and worse.

Between these two, I now felt I had to choose. My two natures had memory in common, but all other faculties were most unequally shared between them. Jekyll (who was composite) now with the most sensitive apprehensions, now with a greedy gusto, projected and shared in the pleasures and adventures of Hyde; but Hyde was indifferent to Jekyll, or but remembered him as the mountain bandit remembers the cavern in which he conceals himself from pursuit. Jekyll had more than a father’s interest; Hyde had more than a son’s indifference. To cast in my lot with Jekyll, was to die to those appetites which I had long secretly indulged and had of late begun to pamper. To cast it in with Hyde, was to die to a thousand interests and aspirations, and to become, at a blow and forever, despised and friendless. The bargain might appear unequal; but there was still another consideration in the scales; for while Jekyll would suffer smartingly in the fires of abstinence, Hyde would be not even conscious of all that he had lost. Strange as my circumstances were, the terms of this debate are as old and commonplace as man; much the same inducements and alarms cast the die for any tempted and trembling sinner; and it fell out with me, as it falls with so vast a majority of my fellows, that I chose the better part and was found wanting in the strength to keep to it.

Yes, I preferred the elderly and discontented doctor, surrounded by friends and cherishing honest hopes; and bade a resolute farewell to the liberty, the comparative youth, the light step, leaping impulses and secret pleasures, that I had enjoyed in the disguise of Hyde. I made this choice perhaps with some unconscious reservation, for I neither gave up the house in Soho, nor destroyed the clothes of Edward Hyde, which still lay ready in my cabinet. For two months, however, I was true to my determination; for two months, I led a life of such severity as I had never before attained to, and enjoyed the compensations of an approving conscience. But time began at last to obliterate the freshness of my alarm; the praises of conscience began to grow into a thing of course; I began to be tortured with throes and longings, as of Hyde struggling after freedom; and at last, in an hour of moral weakness, I once again compounded and swallowed the transforming draught.

I do not suppose that, when a drunkard reasons with himself upon his vice, he is once out of five hundred times affected by the dangers that he runs through his brutish, physical insensibility; neither had I, long as I had considered my position, made enough allowance for the complete moral insensibility and insensate readiness to evil, which were the leading characters of Edward Hyde. Yet it was by these that I was punished. My devil had been long caged, he came out roaring. I was conscious, even when I took the draught, of a more unbridled, a more furious propensity to ill. It must have been this, I suppose, that stirred in my soul that tempest of impatience with which I listened to the civilities of my unhappy victim; I declare, at least, before God, no man morally sane could have been guilty of that crime upon so pitiful a provocation; and that I struck in no more reasonable spirit than that in which a sick child may break a plaything. But I had voluntarily stripped myself of all those balancing instincts by which even the worst of us continues to walk with some degree of steadiness among temptations; and in my case, to be tempted, however slightly, was to fall.

Instantly the spirit of hell awoke in me and raged. With a transport of glee, I mauled the unresisting body, tasting delight from every blow; and it was not till weariness had begun to succeed, that I was suddenly, in the top fit of my delirium, struck through the heart by a cold thrill of terror. A mist dispersed; I saw my life to be forfeit; and fled from the scene of these excesses, at once glorying and trembling, my lust of evil gratified and stimulated, my love of life screwed to the topmost peg. I ran to the house in Soho, and (to make assurance doubly sure) destroyed my papers; thence I set out through the lamplit streets, in the same divided ecstasy of mind, gloating on my crime, light-headedly devising others in the future, and yet still hastening and still hearkening in my wake for the steps of the avenger. Hyde had a song upon his lips as he compounded the draught, and as he drank it, pledged the dead man. The pangs of transformation had not done tearing him, before Henry Jekyll, with streaming tears of gratitude and remorse, had fallen upon his knees and lifted his clasped hands to God. The veil of self-indulgence was rent from head to foot. I saw my life as a whole: I followed it up from the days of childhood, when I had walked with my father’s hand, and through the self-denying toils of my professional life, to arrive again and again, with the same sense of unreality, at the damned horrors of the evening. I could have screamed aloud; I sought with tears and prayers to smother down the crowd of hideous images and sounds with which my memory swarmed against me; and still, between the petitions, the ugly face of my iniquity stared into my soul. As the acuteness of this remorse began to die away, it was succeeded by a sense of joy. The problem of my conduct was solved. Hyde was thenceforth impossible; whether I would or not, I was now confined to the better part of my existence; and O, how I rejoiced to think of it! with what willing humility I embraced anew the restrictions of natural life! with what sincere renunciation I locked the door by which I had so often gone and come, and ground the key under my heel!

The next day, came the news that the murder had not been overlooked, that the guilt of Hyde was patent to the world, and that the victim was a man high in public estimation. It was not only a crime, it had been a tragic folly. I think I was glad to know it; I think I was glad to have my better impulses thus buttressed and guarded by the terrors of the scaffold. Jekyll was now my city of refuge; let but Hyde peep out an instant, and the hands of all men would be raised to take and slay him.

I resolved in my future conduct to redeem the past; and I can say with honesty that my resolve was fruitful of some good. You know yourself how earnestly, in the last months of the last year, I laboured to relieve suffering; you know that much was done for others, and that the days passed quietly, almost happily for myself. Nor can I truly say that I wearied of this beneficent and innocent life; I think instead that I daily enjoyed it more completely; but I was still cursed with my duality of purpose; and as the first edge of my penitence wore off, the lower side of me, so long indulged, so recently chained down, began to growl for licence. Not that I dreamed of resuscitating Hyde; the bare idea of that would startle me to frenzy: no, it was in my own person that I was once more tempted to trifle with my conscience; and it was as an ordinary secret sinner that I at last fell before the assaults of temptation.

There comes an end to all things; the most capacious measure is filled at last; and this brief condescension to my evil finally destroyed the balance of my soul. And yet I was not alarmed; the fall seemed natural, like a return to the old days before I had made my discovery. It was a fine, clear, January day, wet under foot where the frost had melted, but cloudless overhead; and the Regent’s Park was full of winter chirrupings and sweet with spring odours. I sat in the sun on a bench; the animal within me licking the chops of memory; the spiritual side a little drowsed, promising subsequent penitence, but not yet moved to begin. After all, I reflected, I was like my neighbours; and then I smiled, comparing myself with other men, comparing my active good-will with the lazy cruelty of their neglect. And at the very moment of that vainglorious thought, a qualm came over me, a horrid nausea and the most deadly shuddering. These passed away, and left me faint; and then as in its turn faintness subsided, I began to be aware of a change in the temper of my thoughts, a greater boldness, a contempt of danger, a solution of the bonds of obligation. I looked down; my clothes hung formlessly on my shrunken limbs; the hand that lay on my knee was corded and hairy. I was once more Edward Hyde. A moment before I had been safe of all men’s respect, wealthy, beloved—the cloth laying for me in the dining-room at home; and now I was the common quarry of mankind, hunted, houseless, a known murderer, thrall to the gallows.

My reason wavered, but it did not fail me utterly. I have more than once observed that in my second character, my faculties seemed sharpened to a point and my spirits more tensely elastic; thus it came about that, where Jekyll perhaps might have succumbed, Hyde rose to the importance of the moment. My drugs were in one of the presses of my cabinet; how was I to reach them? That was the problem that (crushing my temples in my hands) I set myself to solve. The laboratory door I had closed. If I sought to enter by the house, my own servants would consign me to the gallows. I saw I must employ another hand, and thought of Lanyon. How was he to be reached? how persuaded? Supposing that I escaped capture in the streets, how was I to make my way into his presence? and how should I, an unknown and displeasing visitor, prevail on the famous physician to rifle the study of his colleague, Dr. Jekyll? Then I remembered that of my original character, one part remained to me: I could write my own hand; and once I had conceived that kindling spark, the way that I must follow became lighted up from end to end.

Thereupon, I arranged my clothes as best I could, and summoning a passing hansom, drove to an hotel in Portland Street, the name of which I chanced to remember. At my appearance (which was indeed comical enough, however tragic a fate these garments covered) the driver could not conceal his mirth. I gnashed my teeth upon him with a gust of devilish fury; and the smile withered from his face—happily for him—yet more happily for myself, for in another instant I had certainly dragged him from his perch. At the inn, as I entered, I looked about me with so black a countenance as made the attendants tremble; not a look did they exchange in my presence; but obsequiously took my orders, led me to a private room, and brought me wherewithal to write. Hyde in danger of his life was a creature new to me; shaken with inordinate anger, strung to the pitch of murder, lusting to inflict pain. Yet the creature was astute; mastered his fury with a great effort of the will; composed his two important letters, one to Lanyon and one to Poole; and that he might receive actual evidence of their being posted, sent them out with directions that they should be registered. Thenceforward, he sat all day over the fire in the private room, gnawing his nails; there he dined, sitting alone with his fears, the waiter visibly quailing before his eye; and thence, when the night was fully come, he set forth in the corner of a closed cab, and was driven to and fro about the streets of the city. He, I say—I cannot say, I. That child of Hell had nothing human; nothing lived in him but fear and hatred. And when at last, thinking the driver had begun to grow suspicious, he discharged the cab and ventured on foot, attired in his misfitting clothes, an object marked out for observation, into the midst of the nocturnal passengers, these two base passions raged within him like a tempest. He walked fast, hunted by his fears, chattering to himself, skulking through the less frequented thoroughfares, counting the minutes that still divided him from midnight. Once a woman spoke to him, offering, I think, a box of lights. He smote her in the face, and she fled.

When I came to myself at Lanyon’s, the horror of my old friend perhaps affected me somewhat: I do not know; it was at least but a drop in the sea to the abhorrence with which I looked back upon these hours. A change had come over me. It was no longer the fear of the gallows, it was the horror of being Hyde that racked me. I received Lanyon’s condemnation partly in a dream; it was partly in a dream that I came home to my own house and got into bed. I slept after the prostration of the day, with a stringent and profound slumber which not even the nightmares that wrung me could avail to break. I awoke in the morning shaken, weakened, but refreshed. I still hated and feared the thought of the brute that slept within me, and I had not of course forgotten the appalling dangers of the day before; but I was once more at home, in my own house and close to my drugs; and gratitude for my escape shone so strong in my soul that it almost rivalled the brightness of hope.

I was stepping leisurely across the court after breakfast, drinking the chill of the air with pleasure, when I was seized again with those indescribable sensations that heralded the change; and I had but the time to gain the shelter of my cabinet, before I was once again raging and freezing with the passions of Hyde. It took on this occasion a double dose to recall me to myself; and alas! six hours after, as I sat looking sadly in the fire, the pangs returned, and the drug had to be re-administered. In short, from that day forth it seemed only by a great effort as of gymnastics, and only under the immediate stimulation of the drug, that I was able to wear the countenance of Jekyll. At all hours of the day and night, I would be taken with the premonitory shudder; above all, if I slept, or even dozed for a moment in my chair, it was always as Hyde that I awakened. Under the strain of this continually impending doom and by the sleeplessness to which I now condemned myself, ay, even beyond what I had thought possible to man, I became, in my own person, a creature eaten up and emptied by fever, languidly weak both in body and mind, and solely occupied by one thought: the horror of my other self. But when I slept, or when the virtue of the medicine wore off, I would leap almost without transition (for the pangs of transformation grew daily less marked) into the possession of a fancy brimming with images of terror, a soul boiling with causeless hatreds, and a body that seemed not strong enough to contain the raging energies of life. The powers of Hyde seemed to have grown with the sickliness of Jekyll. And certainly the hate that now divided them was equal on each side. With Jekyll, it was a thing of vital instinct. He had now seen the full deformity of that creature that shared with him some of the phenomena of consciousness, and was co-heir with him to death: and beyond these links of community, which in themselves made the most poignant part of his distress, he thought of Hyde, for all his energy of life, as of something not only hellish but inorganic. This was the shocking thing; that the slime of the pit seemed to utter cries and voices; that the amorphous dust gesticulated and sinned; that what was dead, and had no shape, should usurp the offices of life. And this again, that that insurgent horror was knit to him closer than a wife, closer than an eye; lay caged in his flesh, where he heard it mutter and felt it struggle to be born; and at every hour of weakness, and in the confidence of slumber, prevailed against him, and deposed him out of life. The hatred of Hyde for Jekyll was of a different order. His terror of the gallows drove him continually to commit temporary suicide, and return to his subordinate station of a part instead of a person; but he loathed the necessity, he loathed the despondency into which Jekyll was now fallen, and he resented the dislike with which he was himself regarded. Hence the ape-like tricks that he would play me, scrawling in my own hand blasphemies on the pages of my books, burning the letters and destroying the portrait of my father; and indeed, had it not been for his fear of death, he would long ago have ruined himself in order to involve me in the ruin. But his love of life is wonderful; I go further: I, who sicken and freeze at the mere thought of him, when I recall the abjection and passion of this attachment, and when I know how he fears my power to cut him off by suicide, I find it in my heart to pity him.

It is useless, and the time awfully fails me, to prolong this description; no one has ever suffered such torments, let that suffice; and yet even to these, habit brought—no, not alleviation—but a certain callousness of soul, a certain acquiescence of despair; and my punishment might have gone on for years, but for the last calamity which has now fallen, and which has finally severed me from my own face and nature. My provision of the salt, which had never been renewed since the date of the first experiment, began to run low. I sent out for a fresh supply and mixed the draught; the ebullition followed, and the first change of colour, not the second; I drank it and it was without efficiency. You will learn from Poole how I have had London ransacked; it was in vain; and I am now persuaded that my first supply was impure, and that it was that unknown impurity which lent efficacy to the draught.

About a week has passed, and I am now finishing this statement under the influence of the last of the old powders. This, then, is the last time, short of a miracle, that Henry Jekyll can think his own thoughts or see his own face (now how sadly altered!) in the glass. Nor must I delay too long to bring my writing to an end; for if my narrative has hitherto escaped destruction, it has been by a combination of great prudence and great good luck. Should the throes of change take me in the act of writing it, Hyde will tear it in pieces; but if some time shall have elapsed after I have laid it by, his wonderful selfishness and circumscription to the moment will probably save it once again from the action of his ape-like spite. And indeed the doom that is closing on us both has already changed and crushed him. Half an hour from now, when I shall again and forever reindue that hated personality, I know how I shall sit shuddering and weeping in my chair, or continue, with the most strained and fearstruck ecstasy of listening, to pace up and down this room (my last earthly refuge) and give ear to every sound of menace. Will Hyde die upon the scaffold? or will he find courage to release himself at the last moment? God knows; I am careless; this is my true hour of death, and what is to follow concerns another than myself. Here then, as I lay down the pen and proceed to seal up my confession, I bring the life of that unhappy Henry Jekyll to an end.$kitap$, 3276) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- call-of-the-wild (7 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('call-of-the-wild', $kitap$Jack London$kitap$, array['roman', 'klasik']::text[], '#3A4A5A', '#EEF2F6', null, $kitap${"en": "Buck, a pampered house dog, is stolen and sold as a sled dog in the Klondike gold rush, where he hears the call of his wild ancestors.", "tr": "Şımartılmış bir ev köpeği olan Buck çalınıp Klondike altın akınında kızak köpeği olarak satılır ve orada vahşi atalarının çağrısını duyar. Vahşetin Çağrısı.", "uz": "Erka uy iti Bak o‘g‘irlanib, Klondaykdagi oltin izlovchilarga chana iti sifatida sotiladi va u yerda yovvoyi ajdodlarining chaqirig‘ini eshitadi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('call-of-the-wild', 'en', $kitap$The Call of the Wild$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'call-of-the-wild' and lang = 'en' and idx >= 7;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 0, $kitap$I. Into the Primitive$kitap$, $kitap$“Old longings nomadic leap, Chafing at custom’s chain; Again from its brumal sleep Wakens the ferine strain.”

Buck did not read the newspapers, or he would have known that trouble was brewing, not alone for himself, but for every tide-water dog, strong of muscle and with warm, long hair, from Puget Sound to San Diego. Because men, groping in the Arctic darkness, had found a yellow metal, and because steamship and transportation companies were booming the find, thousands of men were rushing into the Northland. These men wanted dogs, and the dogs they wanted were heavy dogs, with strong muscles by which to toil, and furry coats to protect them from the frost.

Buck lived at a big house in the sun-kissed Santa Clara Valley. Judge Miller’s place, it was called. It stood back from the road, half hidden among the trees, through which glimpses could be caught of the wide cool veranda that ran around its four sides. The house was approached by gravelled driveways which wound about through wide-spreading lawns and under the interlacing boughs of tall poplars. At the rear things were on even a more spacious scale than at the front. There were great stables, where a dozen grooms and boys held forth, rows of vine-clad servants’ cottages, an endless and orderly array of outhouses, long grape arbors, green pastures, orchards, and berry patches. Then there was the pumping plant for the artesian well, and the big cement tank where Judge Miller’s boys took their morning plunge and kept cool in the hot afternoon.

And over this great demesne Buck ruled. Here he was born, and here he had lived the four years of his life. It was true, there were other dogs. There could not but be other dogs on so vast a place, but they did not count. They came and went, resided in the populous kennels, or lived obscurely in the recesses of the house after the fashion of Toots, the Japanese pug, or Ysabel, the Mexican hairless,—strange creatures that rarely put nose out of doors or set foot to ground. On the other hand, there were the fox terriers, a score of them at least, who yelped fearful promises at Toots and Ysabel looking out of the windows at them and protected by a legion of housemaids armed with brooms and mops.

But Buck was neither house-dog nor kennel-dog. The whole realm was his. He plunged into the swimming tank or went hunting with the Judge’s sons; he escorted Mollie and Alice, the Judge’s daughters, on long twilight or early morning rambles; on wintry nights he lay at the Judge’s feet before the roaring library fire; he carried the Judge’s grandsons on his back, or rolled them in the grass, and guarded their footsteps through wild adventures down to the fountain in the stable yard, and even beyond, where the paddocks were, and the berry patches. Among the terriers he stalked imperiously, and Toots and Ysabel he utterly ignored, for he was king,—king over all creeping, crawling, flying things of Judge Miller’s place, humans included.

His father, Elmo, a huge St. Bernard, had been the Judge’s inseparable companion, and Buck bid fair to follow in the way of his father. He was not so large,—he weighed only one hundred and forty pounds,—for his mother, Shep, had been a Scotch shepherd dog. Nevertheless, one hundred and forty pounds, to which was added the dignity that comes of good living and universal respect, enabled him to carry himself in right royal fashion. During the four years since his puppyhood he had lived the life of a sated aristocrat; he had a fine pride in himself, was even a trifle egotistical, as country gentlemen sometimes become because of their insular situation. But he had saved himself by not becoming a mere pampered house-dog. Hunting and kindred outdoor delights had kept down the fat and hardened his muscles; and to him, as to the cold-tubbing races, the love of water had been a tonic and a health preserver.

And this was the manner of dog Buck was in the fall of 1897, when the Klondike strike dragged men from all the world into the frozen North. But Buck did not read the newspapers, and he did not know that Manuel, one of the gardener’s helpers, was an undesirable acquaintance. Manuel had one besetting sin. He loved to play Chinese lottery. Also, in his gambling, he had one besetting weakness—faith in a system; and this made his damnation certain. For to play a system requires money, while the wages of a gardener’s helper do not lap over the needs of a wife and numerous progeny.

The Judge was at a meeting of the Raisin Growers’ Association, and the boys were busy organizing an athletic club, on the memorable night of Manuel’s treachery. No one saw him and Buck go off through the orchard on what Buck imagined was merely a stroll. And with the exception of a solitary man, no one saw them arrive at the little flag station known as College Park. This man talked with Manuel, and money chinked between them.

“You might wrap up the goods before you deliver ’m,” the stranger said gruffly, and Manuel doubled a piece of stout rope around Buck’s neck under the collar.

“Twist it, an’ you’ll choke ’m plentee,” said Manuel, and the stranger grunted a ready affirmative.

Buck had accepted the rope with quiet dignity. To be sure, it was an unwonted performance: but he had learned to trust in men he knew, and to give them credit for a wisdom that outreached his own. But when the ends of the rope were placed in the stranger’s hands, he growled menacingly. He had merely intimated his displeasure, in his pride believing that to intimate was to command. But to his surprise the rope tightened around his neck, shutting off his breath. In quick rage he sprang at the man, who met him halfway, grappled him close by the throat, and with a deft twist threw him over on his back. Then the rope tightened mercilessly, while Buck struggled in a fury, his tongue lolling out of his mouth and his great chest panting futilely. Never in all his life had he been so vilely treated, and never in all his life had he been so angry. But his strength ebbed, his eyes glazed, and he knew nothing when the train was flagged and the two men threw him into the baggage car.

The next he knew, he was dimly aware that his tongue was hurting and that he was being jolted along in some kind of a conveyance. The hoarse shriek of a locomotive whistling a crossing told him where he was. He had travelled too often with the Judge not to know the sensation of riding in a baggage car. He opened his eyes, and into them came the unbridled anger of a kidnapped king. The man sprang for his throat, but Buck was too quick for him. His jaws closed on the hand, nor did they relax till his senses were choked out of him once more.

“Yep, has fits,” the man said, hiding his mangled hand from the baggageman, who had been attracted by the sounds of struggle. “I’m takin’ ’m up for the boss to ’Frisco. A crack dog-doctor there thinks that he can cure ’m.”

Concerning that night’s ride, the man spoke most eloquently for himself, in a little shed back of a saloon on the San Francisco water front.

“All I get is fifty for it,” he grumbled; “an’ I wouldn’t do it over for a thousand, cold cash.”

His hand was wrapped in a bloody handkerchief, and the right trouser leg was ripped from knee to ankle.

“How much did the other mug get?” the saloon-keeper demanded.

“A hundred,” was the reply. “Wouldn’t take a sou less, so help me.”

“That makes a hundred and fifty,” the saloon-keeper calculated; “and he’s worth it, or I’m a squarehead.”

The kidnapper undid the bloody wrappings and looked at his lacerated hand. “If I don’t get the hydrophoby—”

“It’ll be because you was born to hang,” laughed the saloon-keeper. “Here, lend me a hand before you pull your freight,” he added.

Dazed, suffering intolerable pain from throat and tongue, with the life half throttled out of him, Buck attempted to face his tormentors. But he was thrown down and choked repeatedly, till they succeeded in filing the heavy brass collar from off his neck. Then the rope was removed, and he was flung into a cagelike crate.

There he lay for the remainder of the weary night, nursing his wrath and wounded pride. He could not understand what it all meant. What did they want with him, these strange men? Why were they keeping him pent up in this narrow crate? He did not know why, but he felt oppressed by the vague sense of impending calamity. Several times during the night he sprang to his feet when the shed door rattled open, expecting to see the Judge, or the boys at least. But each time it was the bulging face of the saloon-keeper that peered in at him by the sickly light of a tallow candle. And each time the joyful bark that trembled in Buck’s throat was twisted into a savage growl.

But the saloon-keeper let him alone, and in the morning four men entered and picked up the crate. More tormentors, Buck decided, for they were evil-looking creatures, ragged and unkempt; and he stormed and raged at them through the bars. They only laughed and poked sticks at him, which he promptly assailed with his teeth till he realized that that was what they wanted. Whereupon he lay down sullenly and allowed the crate to be lifted into a wagon. Then he, and the crate in which he was imprisoned, began a passage through many hands. Clerks in the express office took charge of him; he was carted about in another wagon; a truck carried him, with an assortment of boxes and parcels, upon a ferry steamer; he was trucked off the steamer into a great railway depot, and finally he was deposited in an express car.

For two days and nights this express car was dragged along at the tail of shrieking locomotives; and for two days and nights Buck neither ate nor drank. In his anger he had met the first advances of the express messengers with growls, and they had retaliated by teasing him. When he flung himself against the bars, quivering and frothing, they laughed at him and taunted him. They growled and barked like detestable dogs, mewed, and flapped their arms and crowed. It was all very silly, he knew; but therefore the more outrage to his dignity, and his anger waxed and waxed. He did not mind the hunger so much, but the lack of water caused him severe suffering and fanned his wrath to fever-pitch. For that matter, high-strung and finely sensitive, the ill treatment had flung him into a fever, which was fed by the inflammation of his parched and swollen throat and tongue.

He was glad for one thing: the rope was off his neck. That had given them an unfair advantage; but now that it was off, he would show them. They would never get another rope around his neck. Upon that he was resolved. For two days and nights he neither ate nor drank, and during those two days and nights of torment, he accumulated a fund of wrath that boded ill for whoever first fell foul of him. His eyes turned blood-shot, and he was metamorphosed into a raging fiend. So changed was he that the Judge himself would not have recognized him; and the express messengers breathed with relief when they bundled him off the train at Seattle.

Four men gingerly carried the crate from the wagon into a small, high-walled back yard. A stout man, with a red sweater that sagged generously at the neck, came out and signed the book for the driver. That was the man, Buck divined, the next tormentor, and he hurled himself savagely against the bars. The man smiled grimly, and brought a hatchet and a club.

“You ain’t going to take him out now?” the driver asked.

“Sure,” the man replied, driving the hatchet into the crate for a pry.

There was an instantaneous scattering of the four men who had carried it in, and from safe perches on top the wall they prepared to watch the performance.

Buck rushed at the splintering wood, sinking his teeth into it, surging and wrestling with it. Wherever the hatchet fell on the outside, he was there on the inside, snarling and growling, as furiously anxious to get out as the man in the red sweater was calmly intent on getting him out.

“Now, you red-eyed devil,” he said, when he had made an opening sufficient for the passage of Buck’s body. At the same time he dropped the hatchet and shifted the club to his right hand.

And Buck was truly a red-eyed devil, as he drew himself together for the spring, hair bristling, mouth foaming, a mad glitter in his blood-shot eyes. Straight at the man he launched his one hundred and forty pounds of fury, surcharged with the pent passion of two days and nights. In mid air, just as his jaws were about to close on the man, he received a shock that checked his body and brought his teeth together with an agonizing clip. He whirled over, fetching the ground on his back and side. He had never been struck by a club in his life, and did not understand. With a snarl that was part bark and more scream he was again on his feet and launched into the air. And again the shock came and he was brought crushingly to the ground. This time he was aware that it was the club, but his madness knew no caution. A dozen times he charged, and as often the club broke the charge and smashed him down.

After a particularly fierce blow, he crawled to his feet, too dazed to rush. He staggered limply about, the blood flowing from nose and mouth and ears, his beautiful coat sprayed and flecked with bloody slaver. Then the man advanced and deliberately dealt him a frightful blow on the nose. All the pain he had endured was as nothing compared with the exquisite agony of this. With a roar that was almost lionlike in its ferocity, he again hurled himself at the man. But the man, shifting the club from right to left, coolly caught him by the under jaw, at the same time wrenching downward and backward. Buck described a complete circle in the air, and half of another, then crashed to the ground on his head and chest.

For the last time he rushed. The man struck the shrewd blow he had purposely withheld for so long, and Buck crumpled up and went down, knocked utterly senseless.

“He’s no slouch at dog-breakin’, that’s wot I say,” one of the men on the wall cried enthusiastically.

“Druther break cayuses any day, and twice on Sundays,” was the reply of the driver, as he climbed on the wagon and started the horses.

Buck’s senses came back to him, but not his strength. He lay where he had fallen, and from there he watched the man in the red sweater.

“‘Answers to the name of Buck,’” the man soliloquized, quoting from the saloon-keeper’s letter which had announced the consignment of the crate and contents. “Well, Buck, my boy,” he went on in a genial voice, “we’ve had our little ruction, and the best thing we can do is to let it go at that. You’ve learned your place, and I know mine. Be a good dog and all ’ll go well and the goose hang high. Be a bad dog, and I’ll whale the stuffin’ outa you. Understand?”

As he spoke he fearlessly patted the head he had so mercilessly pounded, and though Buck’s hair involuntarily bristled at touch of the hand, he endured it without protest. When the man brought him water he drank eagerly, and later bolted a generous meal of raw meat, chunk by chunk, from the man’s hand.

He was beaten (he knew that); but he was not broken. He saw, once for all, that he stood no chance against a man with a club. He had learned the lesson, and in all his after life he never forgot it. That club was a revelation. It was his introduction to the reign of primitive law, and he met the introduction halfway. The facts of life took on a fiercer aspect; and while he faced that aspect uncowed, he faced it with all the latent cunning of his nature aroused. As the days went by, other dogs came, in crates and at the ends of ropes, some docilely, and some raging and roaring as he had come; and, one and all, he watched them pass under the dominion of the man in the red sweater. Again and again, as he looked at each brutal performance, the lesson was driven home to Buck: a man with a club was a lawgiver, a master to be obeyed, though not necessarily conciliated. Of this last Buck was never guilty, though he did see beaten dogs that fawned upon the man, and wagged their tails, and licked his hand. Also he saw one dog, that would neither conciliate nor obey, finally killed in the struggle for mastery.

Now and again men came, strangers, who talked excitedly, wheedlingly, and in all kinds of fashions to the man in the red sweater. And at such times that money passed between them the strangers took one or more of the dogs away with them. Buck wondered where they went, for they never came back; but the fear of the future was strong upon him, and he was glad each time when he was not selected.

Yet his time came, in the end, in the form of a little weazened man who spat broken English and many strange and uncouth exclamations which Buck could not understand.

“Sacredam!” he cried, when his eyes lit upon Buck. “Dat one dam bully dog! Eh? How moch?”

“Three hundred, and a present at that,” was the prompt reply of the man in the red sweater. “And seem’ it’s government money, you ain’t got no kick coming, eh, Perrault?”

Perrault grinned. Considering that the price of dogs had been boomed skyward by the unwonted demand, it was not an unfair sum for so fine an animal. The Canadian Government would be no loser, nor would its despatches travel the slower. Perrault knew dogs, and when he looked at Buck he knew that he was one in a thousand—“One in ten t’ousand,” he commented mentally.

Buck saw money pass between them, and was not surprised when Curly, a good-natured Newfoundland, and he were led away by the little weazened man. That was the last he saw of the man in the red sweater, and as Curly and he looked at receding Seattle from the deck of the Narwhal, it was the last he saw of the warm Southland. Curly and he were taken below by Perrault and turned over to a black-faced giant called François. Perrault was a French-Canadian, and swarthy; but François was a French-Canadian half-breed, and twice as swarthy. They were a new kind of men to Buck (of which he was destined to see many more), and while he developed no affection for them, he none the less grew honestly to respect them. He speedily learned that Perrault and François were fair men, calm and impartial in administering justice, and too wise in the way of dogs to be fooled by dogs.

In the ’tween-decks of the Narwhal, Buck and Curly joined two other dogs. One of them was a big, snow-white fellow from Spitzbergen who had been brought away by a whaling captain, and who had later accompanied a Geological Survey into the Barrens. He was friendly, in a treacherous sort of way, smiling into one’s face the while he meditated some underhand trick, as, for instance, when he stole from Buck’s food at the first meal. As Buck sprang to punish him, the lash of François’s whip sang through the air, reaching the culprit first; and nothing remained to Buck but to recover the bone. That was fair of François, he decided, and the half-breed began his rise in Buck’s estimation.

The other dog made no advances, nor received any; also, he did not attempt to steal from the newcomers. He was a gloomy, morose fellow, and he showed Curly plainly that all he desired was to be left alone, and further, that there would be trouble if he were not left alone. “Dave” he was called, and he ate and slept, or yawned between times, and took interest in nothing, not even when the Narwhal crossed Queen Charlotte Sound and rolled and pitched and bucked like a thing possessed. When Buck and Curly grew excited, half wild with fear, he raised his head as though annoyed, favored them with an incurious glance, yawned, and went to sleep again.

Day and night the ship throbbed to the tireless pulse of the propeller, and though one day was very like another, it was apparent to Buck that the weather was steadily growing colder. At last, one morning, the propeller was quiet, and the Narwhal was pervaded with an atmosphere of excitement. He felt it, as did the other dogs, and knew that a change was at hand. François leashed them and brought them on deck. At the first step upon the cold surface, Buck’s feet sank into a white mushy something very like mud. He sprang back with a snort. More of this white stuff was falling through the air. He shook himself, but more of it fell upon him. He sniffed it curiously, then licked some up on his tongue. It bit like fire, and the next instant was gone. This puzzled him. He tried it again, with the same result. The onlookers laughed uproariously, and he felt ashamed, he knew not why, for it was his first snow.$kitap$, 1789) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 1, $kitap$II. The Law of Club and Fang$kitap$, $kitap$Buck’s first day on the Dyea beach was like a nightmare. Every hour was filled with shock and surprise. He had been suddenly jerked from the heart of civilization and flung into the heart of things primordial. No lazy, sun-kissed life was this, with nothing to do but loaf and be bored. Here was neither peace, nor rest, nor a moment’s safety. All was confusion and action, and every moment life and limb were in peril. There was imperative need to be constantly alert; for these dogs and men were not town dogs and men. They were savages, all of them, who knew no law but the law of club and fang.

He had never seen dogs fight as these wolfish creatures fought, and his first experience taught him an unforgetable lesson. It is true, it was a vicarious experience, else he would not have lived to profit by it. Curly was the victim. They were camped near the log store, where she, in her friendly way, made advances to a husky dog the size of a full-grown wolf, though not half so large as she. There was no warning, only a leap in like a flash, a metallic clip of teeth, a leap out equally swift, and Curly’s face was ripped open from eye to jaw.

It was the wolf manner of fighting, to strike and leap away; but there was more to it than this. Thirty or forty huskies ran to the spot and surrounded the combatants in an intent and silent circle. Buck did not comprehend that silent intentness, nor the eager way with which they were licking their chops. Curly rushed her antagonist, who struck again and leaped aside. He met her next rush with his chest, in a peculiar fashion that tumbled her off her feet. She never regained them. This was what the onlooking huskies had waited for. They closed in upon her, snarling and yelping, and she was buried, screaming with agony, beneath the bristling mass of bodies.

So sudden was it, and so unexpected, that Buck was taken aback. He saw Spitz run out his scarlet tongue in a way he had of laughing; and he saw François, swinging an axe, spring into the mess of dogs. Three men with clubs were helping him to scatter them. It did not take long. Two minutes from the time Curly went down, the last of her assailants were clubbed off. But she lay there limp and lifeless in the bloody, trampled snow, almost literally torn to pieces, the swart half-breed standing over her and cursing horribly. The scene often came back to Buck to trouble him in his sleep. So that was the way. No fair play. Once down, that was the end of you. Well, he would see to it that he never went down. Spitz ran out his tongue and laughed again, and from that moment Buck hated him with a bitter and deathless hatred.

Before he had recovered from the shock caused by the tragic passing of Curly, he received another shock. François fastened upon him an arrangement of straps and buckles. It was a harness, such as he had seen the grooms put on the horses at home. And as he had seen horses work, so he was set to work, hauling François on a sled to the forest that fringed the valley, and returning with a load of firewood. Though his dignity was sorely hurt by thus being made a draught animal, he was too wise to rebel. He buckled down with a will and did his best, though it was all new and strange. François was stern, demanding instant obedience, and by virtue of his whip receiving instant obedience; while Dave, who was an experienced wheeler, nipped Buck’s hind quarters whenever he was in error. Spitz was the leader, likewise experienced, and while he could not always get at Buck, he growled sharp reproof now and again, or cunningly threw his weight in the traces to jerk Buck into the way he should go. Buck learned easily, and under the combined tuition of his two mates and François made remarkable progress. Ere they returned to camp he knew enough to stop at “ho,” to go ahead at “mush,” to swing wide on the bends, and to keep clear of the wheeler when the loaded sled shot downhill at their heels.

“T’ree vair’ good dogs,” François told Perrault. “Dat Buck, heem pool lak hell. I tich heem queek as anyt’ing.”

By afternoon, Perrault, who was in a hurry to be on the trail with his despatches, returned with two more dogs. “Billee” and “Joe” he called them, two brothers, and true huskies both. Sons of the one mother though they were, they were as different as day and night. Billee’s one fault was his excessive good nature, while Joe was the very opposite, sour and introspective, with a perpetual snarl and a malignant eye. Buck received them in comradely fashion, Dave ignored them, while Spitz proceeded to thrash first one and then the other. Billee wagged his tail appeasingly, turned to run when he saw that appeasement was of no avail, and cried (still appeasingly) when Spitz’s sharp teeth scored his flank. But no matter how Spitz circled, Joe whirled around on his heels to face him, mane bristling, ears laid back, lips writhing and snarling, jaws clipping together as fast as he could snap, and eyes diabolically gleaming—the incarnation of belligerent fear. So terrible was his appearance that Spitz was forced to forego disciplining him; but to cover his own discomfiture he turned upon the inoffensive and wailing Billee and drove him to the confines of the camp.

By evening Perrault secured another dog, an old husky, long and lean and gaunt, with a battle-scarred face and a single eye which flashed a warning of prowess that commanded respect. He was called Sol-leks, which means the Angry One. Like Dave, he asked nothing, gave nothing, expected nothing; and when he marched slowly and deliberately into their midst, even Spitz left him alone. He had one peculiarity which Buck was unlucky enough to discover. He did not like to be approached on his blind side. Of this offence Buck was unwittingly guilty, and the first knowledge he had of his indiscretion was when Sol-leks whirled upon him and slashed his shoulder to the bone for three inches up and down. Forever after Buck avoided his blind side, and to the last of their comradeship had no more trouble. His only apparent ambition, like Dave’s, was to be left alone; though, as Buck was afterward to learn, each of them possessed one other and even more vital ambition.

That night Buck faced the great problem of sleeping. The tent, illumined by a candle, glowed warmly in the midst of the white plain; and when he, as a matter of course, entered it, both Perrault and François bombarded him with curses and cooking utensils, till he recovered from his consternation and fled ignominiously into the outer cold. A chill wind was blowing that nipped him sharply and bit with especial venom into his wounded shoulder. He lay down on the snow and attempted to sleep, but the frost soon drove him shivering to his feet. Miserable and disconsolate, he wandered about among the many tents, only to find that one place was as cold as another. Here and there savage dogs rushed upon him, but he bristled his neck-hair and snarled (for he was learning fast), and they let him go his way unmolested.

Finally an idea came to him. He would return and see how his own team-mates were making out. To his astonishment, they had disappeared. Again he wandered about through the great camp, looking for them, and again he returned. Were they in the tent? No, that could not be, else he would not have been driven out. Then where could they possibly be? With drooping tail and shivering body, very forlorn indeed, he aimlessly circled the tent. Suddenly the snow gave way beneath his fore legs and he sank down. Something wriggled under his feet. He sprang back, bristling and snarling, fearful of the unseen and unknown. But a friendly little yelp reassured him, and he went back to investigate. A whiff of warm air ascended to his nostrils, and there, curled up under the snow in a snug ball, lay Billee. He whined placatingly, squirmed and wriggled to show his good will and intentions, and even ventured, as a bribe for peace, to lick Buck’s face with his warm wet tongue.

Another lesson. So that was the way they did it, eh? Buck confidently selected a spot, and with much fuss and waste effort proceeded to dig a hole for himself. In a trice the heat from his body filled the confined space and he was asleep. The day had been long and arduous, and he slept soundly and comfortably, though he growled and barked and wrestled with bad dreams.

Nor did he open his eyes till roused by the noises of the waking camp. At first he did not know where he was. It had snowed during the night and he was completely buried. The snow walls pressed him on every side, and a great surge of fear swept through him—the fear of the wild thing for the trap. It was a token that he was harking back through his own life to the lives of his forebears; for he was a civilized dog, an unduly civilized dog, and of his own experience knew no trap and so could not of himself fear it. The muscles of his whole body contracted spasmodically and instinctively, the hair on his neck and shoulders stood on end, and with a ferocious snarl he bounded straight up into the blinding day, the snow flying about him in a flashing cloud. Ere he landed on his feet, he saw the white camp spread out before him and knew where he was and remembered all that had passed from the time he went for a stroll with Manuel to the hole he had dug for himself the night before.

A shout from François hailed his appearance. “Wot I say?” the dog-driver cried to Perrault. “Dat Buck for sure learn queek as anyt’ing.”

Perrault nodded gravely. As courier for the Canadian Government, bearing important despatches, he was anxious to secure the best dogs, and he was particularly gladdened by the possession of Buck.

Three more huskies were added to the team inside an hour, making a total of nine, and before another quarter of an hour had passed they were in harness and swinging up the trail toward the Dyea Cañon. Buck was glad to be gone, and though the work was hard he found he did not particularly despise it. He was surprised at the eagerness which animated the whole team and which was communicated to him; but still more surprising was the change wrought in Dave and Sol-leks. They were new dogs, utterly transformed by the harness. All passiveness and unconcern had dropped from them. They were alert and active, anxious that the work should go well, and fiercely irritable with whatever, by delay or confusion, retarded that work. The toil of the traces seemed the supreme expression of their being, and all that they lived for and the only thing in which they took delight.

Dave was wheeler or sled dog, pulling in front of him was Buck, then came Sol-leks; the rest of the team was strung out ahead, single file, to the leader, which position was filled by Spitz.

Buck had been purposely placed between Dave and Sol-leks so that he might receive instruction. Apt scholar that he was, they were equally apt teachers, never allowing him to linger long in error, and enforcing their teaching with their sharp teeth. Dave was fair and very wise. He never nipped Buck without cause, and he never failed to nip him when he stood in need of it. As François’s whip backed him up, Buck found it to be cheaper to mend his ways than to retaliate. Once, during a brief halt, when he got tangled in the traces and delayed the start, both Dave and Sol-leks flew at him and administered a sound trouncing. The resulting tangle was even worse, but Buck took good care to keep the traces clear thereafter; and ere the day was done, so well had he mastered his work, his mates about ceased nagging him. François’s whip snapped less frequently, and Perrault even honored Buck by lifting up his feet and carefully examining them.

It was a hard day’s run, up the Cañon, through Sheep Camp, past the Scales and the timber line, across glaciers and snowdrifts hundreds of feet deep, and over the great Chilcoot Divide, which stands between the salt water and the fresh and guards forbiddingly the sad and lonely North. They made good time down the chain of lakes which fills the craters of extinct volcanoes, and late that night pulled into the huge camp at the head of Lake Bennett, where thousands of goldseekers were building boats against the break-up of the ice in the spring. Buck made his hole in the snow and slept the sleep of the exhausted just, but all too early was routed out in the cold darkness and harnessed with his mates to the sled.

That day they made forty miles, the trail being packed; but the next day, and for many days to follow, they broke their own trail, worked harder, and made poorer time. As a rule, Perrault travelled ahead of the team, packing the snow with webbed shoes to make it easier for them. François, guiding the sled at the gee-pole, sometimes exchanged places with him, but not often. Perrault was in a hurry, and he prided himself on his knowledge of ice, which knowledge was indispensable, for the fall ice was very thin, and where there was swift water, there was no ice at all.

Day after day, for days unending, Buck toiled in the traces. Always, they broke camp in the dark, and the first gray of dawn found them hitting the trail with fresh miles reeled off behind them. And always they pitched camp after dark, eating their bit of fish, and crawling to sleep into the snow. Buck was ravenous. The pound and a half of sun-dried salmon, which was his ration for each day, seemed to go nowhere. He never had enough, and suffered from perpetual hunger pangs. Yet the other dogs, because they weighed less and were born to the life, received a pound only of the fish and managed to keep in good condition.

He swiftly lost the fastidiousness which had characterized his old life. A dainty eater, he found that his mates, finishing first, robbed him of his unfinished ration. There was no defending it. While he was fighting off two or three, it was disappearing down the throats of the others. To remedy this, he ate as fast as they; and, so greatly did hunger compel him, he was not above taking what did not belong to him. He watched and learned. When he saw Pike, one of the new dogs, a clever malingerer and thief, slyly steal a slice of bacon when Perrault’s back was turned, he duplicated the performance the following day, getting away with the whole chunk. A great uproar was raised, but he was unsuspected; while Dub, an awkward blunderer who was always getting caught, was punished for Buck’s misdeed.

This first theft marked Buck as fit to survive in the hostile Northland environment. It marked his adaptability, his capacity to adjust himself to changing conditions, the lack of which would have meant swift and terrible death. It marked, further, the decay or going to pieces of his moral nature, a vain thing and a handicap in the ruthless struggle for existence. It was all well enough in the Southland, under the law of love and fellowship, to respect private property and personal feelings; but in the Northland, under the law of club and fang, whoso took such things into account was a fool, and in so far as he observed them he would fail to prosper.

Not that Buck reasoned it out. He was fit, that was all, and unconsciously he accommodated himself to the new mode of life. All his days, no matter what the odds, he had never run from a fight. But the club of the man in the red sweater had beaten into him a more fundamental and primitive code. Civilized, he could have died for a moral consideration, say the defence of Judge Miller’s riding-whip; but the completeness of his decivilization was now evidenced by his ability to flee from the defence of a moral consideration and so save his hide. He did not steal for joy of it, but because of the clamor of his stomach. He did not rob openly, but stole secretly and cunningly, out of respect for club and fang. In short, the things he did were done because it was easier to do them than not to do them.

His development (or retrogression) was rapid. His muscles became hard as iron, and he grew callous to all ordinary pain. He achieved an internal as well as external economy. He could eat anything, no matter how loathsome or indigestible; and, once eaten, the juices of his stomach extracted the last least particle of nutriment; and his blood carried it to the farthest reaches of his body, building it into the toughest and stoutest of tissues. Sight and scent became remarkably keen, while his hearing developed such acuteness that in his sleep he heard the faintest sound and knew whether it heralded peace or peril. He learned to bite the ice out with his teeth when it collected between his toes; and when he was thirsty and there was a thick scum of ice over the water hole, he would break it by rearing and striking it with stiff fore legs. His most conspicuous trait was an ability to scent the wind and forecast it a night in advance. No matter how breathless the air when he dug his nest by tree or bank, the wind that later blew inevitably found him to leeward, sheltered and snug.

And not only did he learn by experience, but instincts long dead became alive again. The domesticated generations fell from him. In vague ways he remembered back to the youth of the breed, to the time the wild dogs ranged in packs through the primeval forest and killed their meat as they ran it down. It was no task for him to learn to fight with cut and slash and the quick wolf snap. In this manner had fought forgotten ancestors. They quickened the old life within him, and the old tricks which they had stamped into the heredity of the breed were his tricks. They came to him without effort or discovery, as though they had been his always. And when, on the still cold nights, he pointed his nose at a star and howled long and wolflike, it was his ancestors, dead and dust, pointing nose at star and howling down through the centuries and through him. And his cadences were their cadences, the cadences which voiced their woe and what to them was the meaning of the stiffness, and the cold, and dark.

Thus, as token of what a puppet thing life is, the ancient song surged through him and he came into his own again; and he came because men had found a yellow metal in the North, and because Manuel was a gardener’s helper whose wages did not lap over the needs of his wife and divers small copies of himself.$kitap$, 1591) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 2, $kitap$III. The Dominant Primordial Beast$kitap$, $kitap$The dominant primordial beast was strong in Buck, and under the fierce conditions of trail life it grew and grew. Yet it was a secret growth. His newborn cunning gave him poise and control. He was too busy adjusting himself to the new life to feel at ease, and not only did he not pick fights, but he avoided them whenever possible. A certain deliberateness characterized his attitude. He was not prone to rashness and precipitate action; and in the bitter hatred between him and Spitz he betrayed no impatience, shunned all offensive acts.

On the other hand, possibly because he divined in Buck a dangerous rival, Spitz never lost an opportunity of showing his teeth. He even went out of his way to bully Buck, striving constantly to start the fight which could end only in the death of one or the other. Early in the trip this might have taken place had it not been for an unwonted accident. At the end of this day they made a bleak and miserable camp on the shore of Lake Le Barge. Driving snow, a wind that cut like a white-hot knife, and darkness had forced them to grope for a camping place. They could hardly have fared worse. At their backs rose a perpendicular wall of rock, and Perrault and François were compelled to make their fire and spread their sleeping robes on the ice of the lake itself. The tent they had discarded at Dyea in order to travel light. A few sticks of driftwood furnished them with a fire that thawed down through the ice and left them to eat supper in the dark.

Close in under the sheltering rock Buck made his nest. So snug and warm was it, that he was loath to leave it when François distributed the fish which he had first thawed over the fire. But when Buck finished his ration and returned, he found his nest occupied. A warning snarl told him that the trespasser was Spitz. Till now Buck had avoided trouble with his enemy, but this was too much. The beast in him roared. He sprang upon Spitz with a fury which surprised them both, and Spitz particularly, for his whole experience with Buck had gone to teach him that his rival was an unusually timid dog, who managed to hold his own only because of his great weight and size.

François was surprised, too, when they shot out in a tangle from the disrupted nest and he divined the cause of the trouble. “A-a-ah!” he cried to Buck. “Gif it to heem, by Gar! Gif it to heem, the dirty t’eef!”

Spitz was equally willing. He was crying with sheer rage and eagerness as he circled back and forth for a chance to spring in. Buck was no less eager, and no less cautious, as he likewise circled back and forth for the advantage. But it was then that the unexpected happened, the thing which projected their struggle for supremacy far into the future, past many a weary mile of trail and toil.

An oath from Perrault, the resounding impact of a club upon a bony frame, and a shrill yelp of pain, heralded the breaking forth of pandemonium. The camp was suddenly discovered to be alive with skulking furry forms,—starving huskies, four or five score of them, who had scented the camp from some Indian village. They had crept in while Buck and Spitz were fighting, and when the two men sprang among them with stout clubs they showed their teeth and fought back. They were crazed by the smell of the food. Perrault found one with head buried in the grub-box. His club landed heavily on the gaunt ribs, and the grub-box was capsized on the ground. On the instant a score of the famished brutes were scrambling for the bread and bacon. The clubs fell upon them unheeded. They yelped and howled under the rain of blows, but struggled none the less madly till the last crumb had been devoured.

In the meantime the astonished team-dogs had burst out of their nests only to be set upon by the fierce invaders. Never had Buck seen such dogs. It seemed as though their bones would burst through their skins. They were mere skeletons, draped loosely in draggled hides, with blazing eyes and slavered fangs. But the hunger-madness made them terrifying, irresistible. There was no opposing them. The team-dogs were swept back against the cliff at the first onset. Buck was beset by three huskies, and in a trice his head and shoulders were ripped and slashed. The din was frightful. Billee was crying as usual. Dave and Sol-leks, dripping blood from a score of wounds, were fighting bravely side by side. Joe was snapping like a demon. Once, his teeth closed on the fore leg of a husky, and he crunched down through the bone. Pike, the malingerer, leaped upon the crippled animal, breaking its neck with a quick flash of teeth and a jerk, Buck got a frothing adversary by the throat, and was sprayed with blood when his teeth sank through the jugular. The warm taste of it in his mouth goaded him to greater fierceness. He flung himself upon another, and at the same time felt teeth sink into his own throat. It was Spitz, treacherously attacking from the side.

Perrault and François, having cleaned out their part of the camp, hurried to save their sled-dogs. The wild wave of famished beasts rolled back before them, and Buck shook himself free. But it was only for a moment. The two men were compelled to run back to save the grub, upon which the huskies returned to the attack on the team. Billee, terrified into bravery, sprang through the savage circle and fled away over the ice. Pike and Dub followed on his heels, with the rest of the team behind. As Buck drew himself together to spring after them, out of the tail of his eye he saw Spitz rush upon him with the evident intention of overthrowing him. Once off his feet and under that mass of huskies, there was no hope for him. But he braced himself to the shock of Spitz’s charge, then joined the flight out on the lake.

Later, the nine team-dogs gathered together and sought shelter in the forest. Though unpursued, they were in a sorry plight. There was not one who was not wounded in four or five places, while some were wounded grievously. Dub was badly injured in a hind leg; Dolly, the last husky added to the team at Dyea, had a badly torn throat; Joe had lost an eye; while Billee, the good-natured, with an ear chewed and rent to ribbons, cried and whimpered throughout the night. At daybreak they limped warily back to camp, to find the marauders gone and the two men in bad tempers. Fully half their grub supply was gone. The huskies had chewed through the sled lashings and canvas coverings. In fact, nothing, no matter how remotely eatable, had escaped them. They had eaten a pair of Perrault’s moose-hide moccasins, chunks out of the leather traces, and even two feet of lash from the end of François’s whip. He broke from a mournful contemplation of it to look over his wounded dogs.

“Ah, my frien’s,” he said softly, “mebbe it mek you mad dog, dose many bites. Mebbe all mad dog, sacredam! Wot you t’ink, eh, Perrault?”

The courier shook his head dubiously. With four hundred miles of trail still between him and Dawson, he could ill afford to have madness break out among his dogs. Two hours of cursing and exertion got the harnesses into shape, and the wound-stiffened team was under way, struggling painfully over the hardest part of the trail they had yet encountered, and for that matter, the hardest between them and Dawson.

The Thirty Mile River was wide open. Its wild water defied the frost, and it was in the eddies only and in the quiet places that the ice held at all. Six days of exhausting toil were required to cover those thirty terrible miles. And terrible they were, for every foot of them was accomplished at the risk of life to dog and man. A dozen times, Perrault, nosing the way broke through the ice bridges, being saved by the long pole he carried, which he so held that it fell each time across the hole made by his body. But a cold snap was on, the thermometer registering fifty below zero, and each time he broke through he was compelled for very life to build a fire and dry his garments.

Nothing daunted him. It was because nothing daunted him that he had been chosen for government courier. He took all manner of risks, resolutely thrusting his little weazened face into the frost and struggling on from dim dawn to dark. He skirted the frowning shores on rim ice that bent and crackled under foot and upon which they dared not halt. Once, the sled broke through, with Dave and Buck, and they were half-frozen and all but drowned by the time they were dragged out. The usual fire was necessary to save them. They were coated solidly with ice, and the two men kept them on the run around the fire, sweating and thawing, so close that they were singed by the flames.

At another time Spitz went through, dragging the whole team after him up to Buck, who strained backward with all his strength, his fore paws on the slippery edge and the ice quivering and snapping all around. But behind him was Dave, likewise straining backward, and behind the sled was François, pulling till his tendons cracked.

Again, the rim ice broke away before and behind, and there was no escape except up the cliff. Perrault scaled it by a miracle, while François prayed for just that miracle; and with every thong and sled lashing and the last bit of harness rove into a long rope, the dogs were hoisted, one by one, to the cliff crest. François came up last, after the sled and load. Then came the search for a place to descend, which descent was ultimately made by the aid of the rope, and night found them back on the river with a quarter of a mile to the day’s credit.

By the time they made the Hootalinqua and good ice, Buck was played out. The rest of the dogs were in like condition; but Perrault, to make up lost time, pushed them late and early. The first day they covered thirty-five miles to the Big Salmon; the next day thirty-five more to the Little Salmon; the third day forty miles, which brought them well up toward the Five Fingers.

Buck’s feet were not so compact and hard as the feet of the huskies. His had softened during the many generations since the day his last wild ancestor was tamed by a cave-dweller or river man. All day long he limped in agony, and camp once made, lay down like a dead dog. Hungry as he was, he would not move to receive his ration of fish, which François had to bring to him. Also, the dog-driver rubbed Buck’s feet for half an hour each night after supper, and sacrificed the tops of his own moccasins to make four moccasins for Buck. This was a great relief, and Buck caused even the weazened face of Perrault to twist itself into a grin one morning, when François forgot the moccasins and Buck lay on his back, his four feet waving appealingly in the air, and refused to budge without them. Later his feet grew hard to the trail, and the worn-out foot-gear was thrown away.

At the Pelly one morning, as they were harnessing up, Dolly, who had never been conspicuous for anything, went suddenly mad. She announced her condition by a long, heartbreaking wolf howl that sent every dog bristling with fear, then sprang straight for Buck. He had never seen a dog go mad, nor did he have any reason to fear madness; yet he knew that here was horror, and fled away from it in a panic. Straight away he raced, with Dolly, panting and frothing, one leap behind; nor could she gain on him, so great was his terror, nor could he leave her, so great was her madness. He plunged through the wooded breast of the island, flew down to the lower end, crossed a back channel filled with rough ice to another island, gained a third island, curved back to the main river, and in desperation started to cross it. And all the time, though he did not look, he could hear her snarling just one leap behind. François called to him a quarter of a mile away and he doubled back, still one leap ahead, gasping painfully for air and putting all his faith in that François would save him. The dog-driver held the axe poised in his hand, and as Buck shot past him the axe crashed down upon mad Dolly’s head.

Buck staggered over against the sled, exhausted, sobbing for breath, helpless. This was Spitz’s opportunity. He sprang upon Buck, and twice his teeth sank into his unresisting foe and ripped and tore the flesh to the bone. Then François’s lash descended, and Buck had the satisfaction of watching Spitz receive the worst whipping as yet administered to any of the teams.

“One devil, dat Spitz,” remarked Perrault. “Some dam day heem keel dat Buck.”

“Dat Buck two devils,” was François’s rejoinder. “All de tam I watch dat Buck I know for sure. Lissen: some dam fine day heem get mad lak hell an’ den heem chew dat Spitz all up an’ spit heem out on de snow. Sure. I know.”

From then on it was war between them. Spitz, as lead-dog and acknowledged master of the team, felt his supremacy threatened by this strange Southland dog. And strange Buck was to him, for of the many Southland dogs he had known, not one had shown up worthily in camp and on trail. They were all too soft, dying under the toil, the frost, and starvation. Buck was the exception. He alone endured and prospered, matching the husky in strength, savagery, and cunning. Then he was a masterful dog, and what made him dangerous was the fact that the club of the man in the red sweater had knocked all blind pluck and rashness out of his desire for mastery. He was preeminently cunning, and could bide his time with a patience that was nothing less than primitive.

It was inevitable that the clash for leadership should come. Buck wanted it. He wanted it because it was his nature, because he had been gripped tight by that nameless, incomprehensible pride of the trail and trace—that pride which holds dogs in the toil to the last gasp, which lures them to die joyfully in the harness, and breaks their hearts if they are cut out of the harness. This was the pride of Dave as wheel-dog, of Sol-leks as he pulled with all his strength; the pride that laid hold of them at break of camp, transforming them from sour and sullen brutes into straining, eager, ambitious creatures; the pride that spurred them on all day and dropped them at pitch of camp at night, letting them fall back into gloomy unrest and uncontent. This was the pride that bore up Spitz and made him thrash the sled-dogs who blundered and shirked in the traces or hid away at harness-up time in the morning. Likewise it was this pride that made him fear Buck as a possible lead-dog. And this was Buck’s pride, too.

He openly threatened the other’s leadership. He came between him and the shirks he should have punished. And he did it deliberately. One night there was a heavy snowfall, and in the morning Pike, the malingerer, did not appear. He was securely hidden in his nest under a foot of snow. François called him and sought him in vain. Spitz was wild with wrath. He raged through the camp, smelling and digging in every likely place, snarling so frightfully that Pike heard and shivered in his hiding-place.

But when he was at last unearthed, and Spitz flew at him to punish him, Buck flew, with equal rage, in between. So unexpected was it, and so shrewdly managed, that Spitz was hurled backward and off his feet. Pike, who had been trembling abjectly, took heart at this open mutiny, and sprang upon his overthrown leader. Buck, to whom fair play was a forgotten code, likewise sprang upon Spitz. But François, chuckling at the incident while unswerving in the administration of justice, brought his lash down upon Buck with all his might. This failed to drive Buck from his prostrate rival, and the butt of the whip was brought into play. Half-stunned by the blow, Buck was knocked backward and the lash laid upon him again and again, while Spitz soundly punished the many times offending Pike.

In the days that followed, as Dawson grew closer and closer, Buck still continued to interfere between Spitz and the culprits; but he did it craftily, when François was not around, With the covert mutiny of Buck, a general insubordination sprang up and increased. Dave and Sol-leks were unaffected, but the rest of the team went from bad to worse. Things no longer went right. There was continual bickering and jangling. Trouble was always afoot, and at the bottom of it was Buck. He kept François busy, for the dog-driver was in constant apprehension of the life-and-death struggle between the two which he knew must take place sooner or later; and on more than one night the sounds of quarrelling and strife among the other dogs turned him out of his sleeping robe, fearful that Buck and Spitz were at it.

But the opportunity did not present itself, and they pulled into Dawson one dreary afternoon with the great fight still to come. Here were many men, and countless dogs, and Buck found them all at work. It seemed the ordained order of things that dogs should work. All day they swung up and down the main street in long teams, and in the night their jingling bells still went by. They hauled cabin logs and firewood, freighted up to the mines, and did all manner of work that horses did in the Santa Clara Valley. Here and there Buck met Southland dogs, but in the main they were the wild wolf husky breed. Every night, regularly, at nine, at twelve, at three, they lifted a nocturnal song, a weird and eerie chant, in which it was Buck’s delight to join.

With the aurora borealis flaming coldly overhead, or the stars leaping in the frost dance, and the land numb and frozen under its pall of snow, this song of the huskies might have been the defiance of life, only it was pitched in minor key, with long-drawn wailings and half-sobs, and was more the pleading of life, the articulate travail of existence. It was an old song, old as the breed itself—one of the first songs of the younger world in a day when songs were sad. It was invested with the woe of unnumbered generations, this plaint by which Buck was so strangely stirred. When he moaned and sobbed, it was with the pain of living that was of old the pain of his wild fathers, and the fear and mystery of the cold and dark that was to them fear and mystery. And that he should be stirred by it marked the completeness with which he harked back through the ages of fire and roof to the raw beginnings of life in the howling ages.

Seven days from the time they pulled into Dawson, they dropped down the steep bank by the Barracks to the Yukon Trail, and pulled for Dyea and Salt Water. Perrault was carrying despatches if anything more urgent than those he had brought in; also, the travel pride had gripped him, and he purposed to make the record trip of the year. Several things favored him in this. The week’s rest had recuperated the dogs and put them in thorough trim. The trail they had broken into the country was packed hard by later journeyers. And further, the police had arranged in two or three places deposits of grub for dog and man, and he was travelling light.

They made Sixty Mile, which is a fifty-mile run, on the first day; and the second day saw them booming up the Yukon well on their way to Pelly. But such splendid running was achieved not without great trouble and vexation on the part of François. The insidious revolt led by Buck had destroyed the solidarity of the team. It no longer was as one dog leaping in the traces. The encouragement Buck gave the rebels led them into all kinds of petty misdemeanors. No more was Spitz a leader greatly to be feared. The old awe departed, and they grew equal to challenging his authority. Pike robbed him of half a fish one night, and gulped it down under the protection of Buck. Another night Dub and Joe fought Spitz and made him forego the punishment they deserved. And even Billee, the good-natured, was less good-natured, and whined not half so placatingly as in former days. Buck never came near Spitz without snarling and bristling menacingly. In fact, his conduct approached that of a bully, and he was given to swaggering up and down before Spitz’s very nose.

The breaking down of discipline likewise affected the dogs in their relations with one another. They quarrelled and bickered more than ever among themselves, till at times the camp was a howling bedlam. Dave and Sol-leks alone were unaltered, though they were made irritable by the unending squabbling. François swore strange barbarous oaths, and stamped the snow in futile rage, and tore his hair. His lash was always singing among the dogs, but it was of small avail. Directly his back was turned they were at it again. He backed up Spitz with his whip, while Buck backed up the remainder of the team. François knew he was behind all the trouble, and Buck knew he knew; but Buck was too clever ever again to be caught red-handed. He worked faithfully in the harness, for the toil had become a delight to him; yet it was a greater delight slyly to precipitate a fight amongst his mates and tangle the traces.

At the mouth of the Tahkeena, one night after supper, Dub turned up a snowshoe rabbit, blundered it, and missed. In a second the whole team was in full cry. A hundred yards away was a camp of the Northwest Police, with fifty dogs, huskies all, who joined the chase. The rabbit sped down the river, turned off into a small creek, up the frozen bed of which it held steadily. It ran lightly on the surface of the snow, while the dogs ploughed through by main strength. Buck led the pack, sixty strong, around bend after bend, but he could not gain. He lay down low to the race, whining eagerly, his splendid body flashing forward, leap by leap, in the wan white moonlight. And leap by leap, like some pale frost wraith, the snowshoe rabbit flashed on ahead.

All that stirring of old instincts which at stated periods drives men out from the sounding cities to forest and plain to kill things by chemically propelled leaden pellets, the blood lust, the joy to kill—all this was Buck’s, only it was infinitely more intimate. He was ranging at the head of the pack, running the wild thing down, the living meat, to kill with his own teeth and wash his muzzle to the eyes in warm blood.

There is an ecstasy that marks the summit of life, and beyond which life cannot rise. And such is the paradox of living, this ecstasy comes when one is most alive, and it comes as a complete forgetfulness that one is alive. This ecstasy, this forgetfulness of living, comes to the artist, caught up and out of himself in a sheet of flame; it comes to the soldier, war-mad on a stricken field and refusing quarter; and it came to Buck, leading the pack, sounding the old wolf-cry, straining after the food that was alive and that fled swiftly before him through the moonlight. He was sounding the deeps of his nature, and of the parts of his nature that were deeper than he, going back into the womb of Time. He was mastered by the sheer surging of life, the tidal wave of being, the perfect joy of each separate muscle, joint, and sinew in that it was everything that was not death, that it was aglow and rampant, expressing itself in movement, flying exultantly under the stars and over the face of dead matter that did not move.

But Spitz, cold and calculating even in his supreme moods, left the pack and cut across a narrow neck of land where the creek made a long bend around. Buck did not know of this, and as he rounded the bend, the frost wraith of a rabbit still flitting before him, he saw another and larger frost wraith leap from the overhanging bank into the immediate path of the rabbit. It was Spitz. The rabbit could not turn, and as the white teeth broke its back in mid air it shrieked as loudly as a stricken man may shriek. At sound of this, the cry of Life plunging down from Life’s apex in the grip of Death, the full pack at Buck’s heels raised a hell’s chorus of delight.

Buck did not cry out. He did not check himself, but drove in upon Spitz, shoulder to shoulder, so hard that he missed the throat. They rolled over and over in the powdery snow. Spitz gained his feet almost as though he had not been overthrown, slashing Buck down the shoulder and leaping clear. Twice his teeth clipped together, like the steel jaws of a trap, as he backed away for better footing, with lean and lifting lips that writhed and snarled.

In a flash Buck knew it. The time had come. It was to the death. As they circled about, snarling, ears laid back, keenly watchful for the advantage, the scene came to Buck with a sense of familiarity. He seemed to remember it all,—the white woods, and earth, and moonlight, and the thrill of battle. Over the whiteness and silence brooded a ghostly calm. There was not the faintest whisper of air—nothing moved, not a leaf quivered, the visible breaths of the dogs rising slowly and lingering in the frosty air. They had made short work of the snowshoe rabbit, these dogs that were ill-tamed wolves; and they were now drawn up in an expectant circle. They, too, were silent, their eyes only gleaming and their breaths drifting slowly upward. To Buck it was nothing new or strange, this scene of old time. It was as though it had always been, the wonted way of things.

Spitz was a practised fighter. From Spitzbergen through the Arctic, and across Canada and the Barrens, he had held his own with all manner of dogs and achieved to mastery over them. Bitter rage was his, but never blind rage. In passion to rend and destroy, he never forgot that his enemy was in like passion to rend and destroy. He never rushed till he was prepared to receive a rush; never attacked till he had first defended that attack.

In vain Buck strove to sink his teeth in the neck of the big white dog. Wherever his fangs struck for the softer flesh, they were countered by the fangs of Spitz. Fang clashed fang, and lips were cut and bleeding, but Buck could not penetrate his enemy’s guard. Then he warmed up and enveloped Spitz in a whirlwind of rushes. Time and time again he tried for the snow-white throat, where life bubbled near to the surface, and each time and every time Spitz slashed him and got away. Then Buck took to rushing, as though for the throat, when, suddenly drawing back his head and curving in from the side, he would drive his shoulder at the shoulder of Spitz, as a ram by which to overthrow him. But instead, Buck’s shoulder was slashed down each time as Spitz leaped lightly away.

Spitz was untouched, while Buck was streaming with blood and panting hard. The fight was growing desperate. And all the while the silent and wolfish circle waited to finish off whichever dog went down. As Buck grew winded, Spitz took to rushing, and he kept him staggering for footing. Once Buck went over, and the whole circle of sixty dogs started up; but he recovered himself, almost in mid air, and the circle sank down again and waited.

But Buck possessed a quality that made for greatness—imagination. He fought by instinct, but he could fight by head as well. He rushed, as though attempting the old shoulder trick, but at the last instant swept low to the snow and in. His teeth closed on Spitz’s left fore leg. There was a crunch of breaking bone, and the white dog faced him on three legs. Thrice he tried to knock him over, then repeated the trick and broke the right fore leg. Despite the pain and helplessness, Spitz struggled madly to keep up. He saw the silent circle, with gleaming eyes, lolling tongues, and silvery breaths drifting upward, closing in upon him as he had seen similar circles close in upon beaten antagonists in the past. Only this time he was the one who was beaten.

There was no hope for him. Buck was inexorable. Mercy was a thing reserved for gentler climes. He manœuvred for the final rush. The circle had tightened till he could feel the breaths of the huskies on his flanks. He could see them, beyond Spitz and to either side, half crouching for the spring, their eyes fixed upon him. A pause seemed to fall. Every animal was motionless as though turned to stone. Only Spitz quivered and bristled as he staggered back and forth, snarling with horrible menace, as though to frighten off impending death. Then Buck sprang in and out; but while he was in, shoulder had at last squarely met shoulder. The dark circle became a dot on the moon-flooded snow as Spitz disappeared from view. Buck stood and looked on, the successful champion, the dominant primordial beast who had made his kill and found it good.$kitap$, 2463) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 3, $kitap$IV. Who Has Won to Mastership$kitap$, $kitap$“Eh? Wot I say? I spik true w’en I say dat Buck two devils.” This was François’s speech next morning when he discovered Spitz missing and Buck covered with wounds. He drew him to the fire and by its light pointed them out.

“Dat Spitz fight lak hell,” said Perrault, as he surveyed the gaping rips and cuts.

“An’ dat Buck fight lak two hells,” was François’s answer. “An’ now we make good time. No more Spitz, no more trouble, sure.”

While Perrault packed the camp outfit and loaded the sled, the dog-driver proceeded to harness the dogs. Buck trotted up to the place Spitz would have occupied as leader; but François, not noticing him, brought Sol-leks to the coveted position. In his judgment, Sol-leks was the best lead-dog left. Buck sprang upon Sol-leks in a fury, driving him back and standing in his place.

“Eh? eh?” François cried, slapping his thighs gleefully. “Look at dat Buck. Heem keel dat Spitz, heem t’ink to take de job.”

“Go ’way, Chook!” he cried, but Buck refused to budge.

He took Buck by the scruff of the neck, and though the dog growled threateningly, dragged him to one side and replaced Sol-leks. The old dog did not like it, and showed plainly that he was afraid of Buck. François was obdurate, but when he turned his back Buck again displaced Sol-leks, who was not at all unwilling to go.

François was angry. “Now, by Gar, I feex you!” he cried, coming back with a heavy club in his hand.

Buck remembered the man in the red sweater, and retreated slowly; nor did he attempt to charge in when Sol-leks was once more brought forward. But he circled just beyond the range of the club, snarling with bitterness and rage; and while he circled he watched the club so as to dodge it if thrown by François, for he was become wise in the way of clubs. The driver went about his work, and he called to Buck when he was ready to put him in his old place in front of Dave. Buck retreated two or three steps. François followed him up, whereupon he again retreated. After some time of this, François threw down the club, thinking that Buck feared a thrashing. But Buck was in open revolt. He wanted, not to escape a clubbing, but to have the leadership. It was his by right. He had earned it, and he would not be content with less.

Perrault took a hand. Between them they ran him about for the better part of an hour. They threw clubs at him. He dodged. They cursed him, and his fathers and mothers before him, and all his seed to come after him down to the remotest generation, and every hair on his body and drop of blood in his veins; and he answered curse with snarl and kept out of their reach. He did not try to run away, but retreated around and around the camp, advertising plainly that when his desire was met, he would come in and be good.

François sat down and scratched his head. Perrault looked at his watch and swore. Time was flying, and they should have been on the trail an hour gone. François scratched his head again. He shook it and grinned sheepishly at the courier, who shrugged his shoulders in sign that they were beaten. Then François went up to where Sol-leks stood and called to Buck. Buck laughed, as dogs laugh, yet kept his distance. François unfastened Sol-leks’s traces and put him back in his old place. The team stood harnessed to the sled in an unbroken line, ready for the trail. There was no place for Buck save at the front. Once more François called, and once more Buck laughed and kept away.

“T’row down de club,” Perrault commanded.

François complied, whereupon Buck trotted in, laughing triumphantly, and swung around into position at the head of the team. His traces were fastened, the sled broken out, and with both men running they dashed out on to the river trail.

Highly as the dog-driver had forevalued Buck, with his two devils, he found, while the day was yet young, that he had undervalued. At a bound Buck took up the duties of leadership; and where judgment was required, and quick thinking and quick acting, he showed himself the superior even of Spitz, of whom François had never seen an equal.

But it was in giving the law and making his mates live up to it, that Buck excelled. Dave and Sol-leks did not mind the change in leadership. It was none of their business. Their business was to toil, and toil mightily, in the traces. So long as that were not interfered with, they did not care what happened. Billee, the good-natured, could lead for all they cared, so long as he kept order. The rest of the team, however, had grown unruly during the last days of Spitz, and their surprise was great now that Buck proceeded to lick them into shape.

Pike, who pulled at Buck’s heels, and who never put an ounce more of his weight against the breast-band than he was compelled to do, was swiftly and repeatedly shaken for loafing; and ere the first day was done he was pulling more than ever before in his life. The first night in camp, Joe, the sour one, was punished roundly—a thing that Spitz had never succeeded in doing. Buck simply smothered him by virtue of superior weight, and cut him up till he ceased snapping and began to whine for mercy.

The general tone of the team picked up immediately. It recovered its old-time solidarity, and once more the dogs leaped as one dog in the traces. At the Rink Rapids two native huskies, Teek and Koona, were added; and the celerity with which Buck broke them in took away François’s breath.

“Nevaire such a dog as dat Buck!” he cried. “No, nevaire! Heem worth one t’ousan’ dollair, by Gar! Eh? Wot you say, Perrault?”

And Perrault nodded. He was ahead of the record then, and gaining day by day. The trail was in excellent condition, well packed and hard, and there was no new-fallen snow with which to contend. It was not too cold. The temperature dropped to fifty below zero and remained there the whole trip. The men rode and ran by turn, and the dogs were kept on the jump, with but infrequent stoppages.

The Thirty Mile River was comparatively coated with ice, and they covered in one day going out what had taken them ten days coming in. In one run they made a sixty-mile dash from the foot of Lake Le Barge to the White Horse Rapids. Across Marsh, Tagish, and Bennett (seventy miles of lakes), they flew so fast that the man whose turn it was to run towed behind the sled at the end of a rope. And on the last night of the second week they topped White Pass and dropped down the sea slope with the lights of Skaguay and of the shipping at their feet.

It was a record run. Each day for fourteen days they had averaged forty miles. For three days Perrault and François threw chests up and down the main street of Skaguay and were deluged with invitations to drink, while the team was the constant centre of a worshipful crowd of dog-busters and mushers. Then three or four western bad men aspired to clean out the town, were riddled like pepper-boxes for their pains, and public interest turned to other idols. Next came official orders. François called Buck to him, threw his arms around him, wept over him. And that was the last of François and Perrault. Like other men, they passed out of Buck’s life for good.

A Scotch half-breed took charge of him and his mates, and in company with a dozen other dog-teams he started back over the weary trail to Dawson. It was no light running now, nor record time, but heavy toil each day, with a heavy load behind; for this was the mail train, carrying word from the world to the men who sought gold under the shadow of the Pole.

Buck did not like it, but he bore up well to the work, taking pride in it after the manner of Dave and Sol-leks, and seeing that his mates, whether they prided in it or not, did their fair share. It was a monotonous life, operating with machine-like regularity. One day was very like another. At a certain time each morning the cooks turned out, fires were built, and breakfast was eaten. Then, while some broke camp, others harnessed the dogs, and they were under way an hour or so before the darkness fell which gave warning of dawn. At night, camp was made. Some pitched the flies, others cut firewood and pine boughs for the beds, and still others carried water or ice for the cooks. Also, the dogs were fed. To them, this was the one feature of the day, though it was good to loaf around, after the fish was eaten, for an hour or so with the other dogs, of which there were fivescore and odd. There were fierce fighters among them, but three battles with the fiercest brought Buck to mastery, so that when he bristled and showed his teeth they got out of his way.

Best of all, perhaps, he loved to lie near the fire, hind legs crouched under him, fore legs stretched out in front, head raised, and eyes blinking dreamily at the flames. Sometimes he thought of Judge Miller’s big house in the sun-kissed Santa Clara Valley, and of the cement swimming-tank, and Ysabel, the Mexican hairless, and Toots, the Japanese pug; but oftener he remembered the man in the red sweater, the death of Curly, the great fight with Spitz, and the good things he had eaten or would like to eat. He was not homesick. The Sunland was very dim and distant, and such memories had no power over him. Far more potent were the memories of his heredity that gave things he had never seen before a seeming familiarity; the instincts (which were but the memories of his ancestors become habits) which had lapsed in later days, and still later, in him, quickened and become alive again.

Sometimes as he crouched there, blinking dreamily at the flames, it seemed that the flames were of another fire, and that as he crouched by this other fire he saw another and different man from the half-breed cook before him. This other man was shorter of leg and longer of arm, with muscles that were stringy and knotty rather than rounded and swelling. The hair of this man was long and matted, and his head slanted back under it from the eyes. He uttered strange sounds, and seemed very much afraid of the darkness, into which he peered continually, clutching in his hand, which hung midway between knee and foot, a stick with a heavy stone made fast to the end. He was all but naked, a ragged and fire-scorched skin hanging part way down his back, but on his body there was much hair. In some places, across the chest and shoulders and down the outside of the arms and thighs, it was matted into almost a thick fur. He did not stand erect, but with trunk inclined forward from the hips, on legs that bent at the knees. About his body there was a peculiar springiness, or resiliency, almost catlike, and a quick alertness as of one who lived in perpetual fear of things seen and unseen.

At other times this hairy man squatted by the fire with head between his legs and slept. On such occasions his elbows were on his knees, his hands clasped above his head as though to shed rain by the hairy arms. And beyond that fire, in the circling darkness, Buck could see many gleaming coals, two by two, always two by two, which he knew to be the eyes of great beasts of prey. And he could hear the crashing of their bodies through the undergrowth, and the noises they made in the night. And dreaming there by the Yukon bank, with lazy eyes blinking at the fire, these sounds and sights of another world would make the hair to rise along his back and stand on end across his shoulders and up his neck, till he whimpered low and suppressedly, or growled softly, and the half-breed cook shouted at him, “Hey, you Buck, wake up!” Whereupon the other world would vanish and the real world come into his eyes, and he would get up and yawn and stretch as though he had been asleep.

It was a hard trip, with the mail behind them, and the heavy work wore them down. They were short of weight and in poor condition when they made Dawson, and should have had a ten days’ or a week’s rest at least. But in two days’ time they dropped down the Yukon bank from the Barracks, loaded with letters for the outside. The dogs were tired, the drivers grumbling, and to make matters worse, it snowed every day. This meant a soft trail, greater friction on the runners, and heavier pulling for the dogs; yet the drivers were fair through it all, and did their best for the animals.

Each night the dogs were attended to first. They ate before the drivers ate, and no man sought his sleeping-robe till he had seen to the feet of the dogs he drove. Still, their strength went down. Since the beginning of the winter they had travelled eighteen hundred miles, dragging sleds the whole weary distance; and eighteen hundred miles will tell upon life of the toughest. Buck stood it, keeping his mates up to their work and maintaining discipline, though he, too, was very tired. Billee cried and whimpered regularly in his sleep each night. Joe was sourer than ever, and Sol-leks was unapproachable, blind side or other side.

But it was Dave who suffered most of all. Something had gone wrong with him. He became more morose and irritable, and when camp was pitched at once made his nest, where his driver fed him. Once out of the harness and down, he did not get on his feet again till harness-up time in the morning. Sometimes, in the traces, when jerked by a sudden stoppage of the sled, or by straining to start it, he would cry out with pain. The driver examined him, but could find nothing. All the drivers became interested in his case. They talked it over at meal-time, and over their last pipes before going to bed, and one night they held a consultation. He was brought from his nest to the fire and was pressed and prodded till he cried out many times. Something was wrong inside, but they could locate no broken bones, could not make it out.

By the time Cassiar Bar was reached, he was so weak that he was falling repeatedly in the traces. The Scotch half-breed called a halt and took him out of the team, making the next dog, Sol-leks, fast to the sled. His intention was to rest Dave, letting him run free behind the sled. Sick as he was, Dave resented being taken out, grunting and growling while the traces were unfastened, and whimpering broken-heartedly when he saw Sol-leks in the position he had held and served so long. For the pride of trace and trail was his, and, sick unto death, he could not bear that another dog should do his work.

When the sled started, he floundered in the soft snow alongside the beaten trail, attacking Sol-leks with his teeth, rushing against him and trying to thrust him off into the soft snow on the other side, striving to leap inside his traces and get between him and the sled, and all the while whining and yelping and crying with grief and pain. The half-breed tried to drive him away with the whip; but he paid no heed to the stinging lash, and the man had not the heart to strike harder. Dave refused to run quietly on the trail behind the sled, where the going was easy, but continued to flounder alongside in the soft snow, where the going was most difficult, till exhausted. Then he fell, and lay where he fell, howling lugubriously as the long train of sleds churned by.

With the last remnant of his strength he managed to stagger along behind till the train made another stop, when he floundered past the sleds to his own, where he stood alongside Sol-leks. His driver lingered a moment to get a light for his pipe from the man behind. Then he returned and started his dogs. They swung out on the trail with remarkable lack of exertion, turned their heads uneasily, and stopped in surprise. The driver was surprised, too; the sled had not moved. He called his comrades to witness the sight. Dave had bitten through both of Sol-leks’s traces, and was standing directly in front of the sled in his proper place.

He pleaded with his eyes to remain there. The driver was perplexed. His comrades talked of how a dog could break its heart through being denied the work that killed it, and recalled instances they had known, where dogs, too old for the toil, or injured, had died because they were cut out of the traces. Also, they held it a mercy, since Dave was to die anyway, that he should die in the traces, heart-easy and content. So he was harnessed in again, and proudly he pulled as of old, though more than once he cried out involuntarily from the bite of his inward hurt. Several times he fell down and was dragged in the traces, and once the sled ran upon him so that he limped thereafter in one of his hind legs.

But he held out till camp was reached, when his driver made a place for him by the fire. Morning found him too weak to travel. At harness-up time he tried to crawl to his driver. By convulsive efforts he got on his feet, staggered, and fell. Then he wormed his way forward slowly toward where the harnesses were being put on his mates. He would advance his fore legs and drag up his body with a sort of hitching movement, when he would advance his fore legs and hitch ahead again for a few more inches. His strength left him, and the last his mates saw of him he lay gasping in the snow and yearning toward them. But they could hear him mournfully howling till they passed out of sight behind a belt of river timber.

Here the train was halted. The Scotch half-breed slowly retraced his steps to the camp they had left. The men ceased talking. A revolver-shot rang out. The man came back hurriedly. The whips snapped, the bells tinkled merrily, the sleds churned along the trail; but Buck knew, and every dog knew, what had taken place behind the belt of river trees.$kitap$, 1522) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 4, $kitap$V. The Toil of Trace and Trail$kitap$, $kitap$Thirty days from the time it left Dawson, the Salt Water Mail, with Buck and his mates at the fore, arrived at Skaguay. They were in a wretched state, worn out and worn down. Buck’s one hundred and forty pounds had dwindled to one hundred and fifteen. The rest of his mates, though lighter dogs, had relatively lost more weight than he. Pike, the malingerer, who, in his lifetime of deceit, had often successfully feigned a hurt leg, was now limping in earnest. Sol-leks was limping, and Dub was suffering from a wrenched shoulder-blade.

They were all terribly footsore. No spring or rebound was left in them. Their feet fell heavily on the trail, jarring their bodies and doubling the fatigue of a day’s travel. There was nothing the matter with them except that they were dead tired. It was not the dead-tiredness that comes through brief and excessive effort, from which recovery is a matter of hours; but it was the dead-tiredness that comes through the slow and prolonged strength drainage of months of toil. There was no power of recuperation left, no reserve strength to call upon. It had been all used, the last least bit of it. Every muscle, every fibre, every cell, was tired, dead tired. And there was reason for it. In less than five months they had travelled twenty-five hundred miles, during the last eighteen hundred of which they had had but five days’ rest. When they arrived at Skaguay they were apparently on their last legs. They could barely keep the traces taut, and on the down grades just managed to keep out of the way of the sled.

“Mush on, poor sore feets,” the driver encouraged them as they tottered down the main street of Skaguay. “Dis is de las’. Den we get one long res’. Eh? For sure. One bully long res’.”

The drivers confidently expected a long stopover. Themselves, they had covered twelve hundred miles with two days’ rest, and in the nature of reason and common justice they deserved an interval of loafing. But so many were the men who had rushed into the Klondike, and so many were the sweethearts, wives, and kin that had not rushed in, that the congested mail was taking on Alpine proportions; also, there were official orders. Fresh batches of Hudson Bay dogs were to take the places of those worthless for the trail. The worthless ones were to be got rid of, and, since dogs count for little against dollars, they were to be sold.

Three days passed, by which time Buck and his mates found how really tired and weak they were. Then, on the morning of the fourth day, two men from the States came along and bought them, harness and all, for a song. The men addressed each other as “Hal” and “Charles.” Charles was a middle-aged, lightish-colored man, with weak and watery eyes and a mustache that twisted fiercely and vigorously up, giving the lie to the limply drooping lip it concealed. Hal was a youngster of nineteen or twenty, with a big Colt’s revolver and a hunting-knife strapped about him on a belt that fairly bristled with cartridges. This belt was the most salient thing about him. It advertised his callowness—a callowness sheer and unutterable. Both men were manifestly out of place, and why such as they should adventure the North is part of the mystery of things that passes understanding.

Buck heard the chaffering, saw the money pass between the man and the Government agent, and knew that the Scotch half-breed and the mail-train drivers were passing out of his life on the heels of Perrault and François and the others who had gone before. When driven with his mates to the new owners’ camp, Buck saw a slipshod and slovenly affair, tent half stretched, dishes unwashed, everything in disorder; also, he saw a woman. “Mercedes” the men called her. She was Charles’s wife and Hal’s sister—a nice family party.

Buck watched them apprehensively as they proceeded to take down the tent and load the sled. There was a great deal of effort about their manner, but no businesslike method. The tent was rolled into an awkward bundle three times as large as it should have been. The tin dishes were packed away unwashed. Mercedes continually fluttered in the way of her men and kept up an unbroken chattering of remonstrance and advice. When they put a clothes-sack on the front of the sled, she suggested it should go on the back; and when they had put it on the back, and covered it over with a couple of other bundles, she discovered overlooked articles which could abide nowhere else but in that very sack, and they unloaded again.

Three men from a neighboring tent came out and looked on, grinning and winking at one another.

“You’ve got a right smart load as it is,” said one of them; “and it’s not me should tell you your business, but I wouldn’t tote that tent along if I was you.”

“Undreamed of!” cried Mercedes, throwing up her hands in dainty dismay. “However in the world could I manage without a tent?”

“It’s springtime, and you won’t get any more cold weather,” the man replied.

She shook her head decidedly, and Charles and Hal put the last odds and ends on top the mountainous load.

“Think it’ll ride?” one of the men asked.

“Why shouldn’t it?” Charles demanded rather shortly.

“Oh, that’s all right, that’s all right,” the man hastened meekly to say. “I was just a-wonderin’, that is all. It seemed a mite top-heavy.”

Charles turned his back and drew the lashings down as well as he could, which was not in the least well.

“An’ of course the dogs can hike along all day with that contraption behind them,” affirmed a second of the men.

“Certainly,” said Hal, with freezing politeness, taking hold of the gee-pole with one hand and swinging his whip from the other. “Mush!” he shouted. “Mush on there!”

The dogs sprang against the breast-bands, strained hard for a few moments, then relaxed. They were unable to move the sled.

“The lazy brutes, I’ll show them,” he cried, preparing to lash out at them with the whip.

But Mercedes interfered, crying, “Oh, Hal, you mustn’t,” as she caught hold of the whip and wrenched it from him. “The poor dears! Now you must promise you won’t be harsh with them for the rest of the trip, or I won’t go a step.”

“Precious lot you know about dogs,” her brother sneered; “and I wish you’d leave me alone. They’re lazy, I tell you, and you’ve got to whip them to get anything out of them. That’s their way. You ask any one. Ask one of those men.”

Mercedes looked at them imploringly, untold repugnance at sight of pain written in her pretty face.

“They’re weak as water, if you want to know,” came the reply from one of the men. “Plum tuckered out, that’s what’s the matter. They need a rest.”

“Rest be blanked,” said Hal, with his beardless lips; and Mercedes said, “Oh!” in pain and sorrow at the oath.

But she was a clannish creature, and rushed at once to the defence of her brother. “Never mind that man,” she said pointedly. “You’re driving our dogs, and you do what you think best with them.”

Again Hal’s whip fell upon the dogs. They threw themselves against the breast-bands, dug their feet into the packed snow, got down low to it, and put forth all their strength. The sled held as though it were an anchor. After two efforts, they stood still, panting. The whip was whistling savagely, when once more Mercedes interfered. She dropped on her knees before Buck, with tears in her eyes, and put her arms around his neck.

“You poor, poor dears,” she cried sympathetically, “why don’t you pull hard?—then you wouldn’t be whipped.” Buck did not like her, but he was feeling too miserable to resist her, taking it as part of the day’s miserable work.

One of the onlookers, who had been clenching his teeth to suppress hot speech, now spoke up:—

“It’s not that I care a whoop what becomes of you, but for the dogs’ sakes I just want to tell you, you can help them a mighty lot by breaking out that sled. The runners are froze fast. Throw your weight against the gee-pole, right and left, and break it out.”

A third time the attempt was made, but this time, following the advice, Hal broke out the runners which had been frozen to the snow. The overloaded and unwieldy sled forged ahead, Buck and his mates struggling frantically under the rain of blows. A hundred yards ahead the path turned and sloped steeply into the main street. It would have required an experienced man to keep the top-heavy sled upright, and Hal was not such a man. As they swung on the turn the sled went over, spilling half its load through the loose lashings. The dogs never stopped. The lightened sled bounded on its side behind them. They were angry because of the ill treatment they had received and the unjust load. Buck was raging. He broke into a run, the team following his lead. Hal cried “Whoa! whoa!” but they gave no heed. He tripped and was pulled off his feet. The capsized sled ground over him, and the dogs dashed on up the street, adding to the gayety of Skaguay as they scattered the remainder of the outfit along its chief thoroughfare.

Kind-hearted citizens caught the dogs and gathered up the scattered belongings. Also, they gave advice. Half the load and twice the dogs, if they ever expected to reach Dawson, was what was said. Hal and his sister and brother-in-law listened unwillingly, pitched tent, and overhauled the outfit. Canned goods were turned out that made men laugh, for canned goods on the Long Trail is a thing to dream about. “Blankets for a hotel” quoth one of the men who laughed and helped. “Half as many is too much; get rid of them. Throw away that tent, and all those dishes,—who’s going to wash them, anyway? Good Lord, do you think you’re travelling on a Pullman?”

And so it went, the inexorable elimination of the superfluous. Mercedes cried when her clothes-bags were dumped on the ground and article after article was thrown out. She cried in general, and she cried in particular over each discarded thing. She clasped hands about knees, rocking back and forth broken-heartedly. She averred she would not go an inch, not for a dozen Charleses. She appealed to everybody and to everything, finally wiping her eyes and proceeding to cast out even articles of apparel that were imperative necessaries. And in her zeal, when she had finished with her own, she attacked the belongings of her men and went through them like a tornado.

This accomplished, the outfit, though cut in half, was still a formidable bulk. Charles and Hal went out in the evening and bought six Outside dogs. These, added to the six of the original team, and Teek and Koona, the huskies obtained at the Rink Rapids on the record trip, brought the team up to fourteen. But the Outside dogs, though practically broken in since their landing, did not amount to much. Three were short-haired pointers, one was a Newfoundland, and the other two were mongrels of indeterminate breed. They did not seem to know anything, these newcomers. Buck and his comrades looked upon them with disgust, and though he speedily taught them their places and what not to do, he could not teach them what to do. They did not take kindly to trace and trail. With the exception of the two mongrels, they were bewildered and spirit-broken by the strange savage environment in which they found themselves and by the ill treatment they had received. The two mongrels were without spirit at all; bones were the only things breakable about them.

With the newcomers hopeless and forlorn, and the old team worn out by twenty-five hundred miles of continuous trail, the outlook was anything but bright. The two men, however, were quite cheerful. And they were proud, too. They were doing the thing in style, with fourteen dogs. They had seen other sleds depart over the Pass for Dawson, or come in from Dawson, but never had they seen a sled with so many as fourteen dogs. In the nature of Arctic travel there was a reason why fourteen dogs should not drag one sled, and that was that one sled could not carry the food for fourteen dogs. But Charles and Hal did not know this. They had worked the trip out with a pencil, so much to a dog, so many dogs, so many days, Q.E.D. Mercedes looked over their shoulders and nodded comprehensively, it was all so very simple.

Late next morning Buck led the long team up the street. There was nothing lively about it, no snap or go in him and his fellows. They were starting dead weary. Four times he had covered the distance between Salt Water and Dawson, and the knowledge that, jaded and tired, he was facing the same trail once more, made him bitter. His heart was not in the work, nor was the heart of any dog. The Outsides were timid and frightened, the Insides without confidence in their masters.

Buck felt vaguely that there was no depending upon these two men and the woman. They did not know how to do anything, and as the days went by it became apparent that they could not learn. They were slack in all things, without order or discipline. It took them half the night to pitch a slovenly camp, and half the morning to break that camp and get the sled loaded in fashion so slovenly that for the rest of the day they were occupied in stopping and rearranging the load. Some days they did not make ten miles. On other days they were unable to get started at all. And on no day did they succeed in making more than half the distance used by the men as a basis in their dog-food computation.

It was inevitable that they should go short on dog-food. But they hastened it by overfeeding, bringing the day nearer when underfeeding would commence. The Outside dogs, whose digestions had not been trained by chronic famine to make the most of little, had voracious appetites. And when, in addition to this, the worn-out huskies pulled weakly, Hal decided that the orthodox ration was too small. He doubled it. And to cap it all, when Mercedes, with tears in her pretty eyes and a quaver in her throat, could not cajole him into giving the dogs still more, she stole from the fish-sacks and fed them slyly. But it was not food that Buck and the huskies needed, but rest. And though they were making poor time, the heavy load they dragged sapped their strength severely.

Then came the underfeeding. Hal awoke one day to the fact that his dog-food was half gone and the distance only quarter covered; further, that for love or money no additional dog-food was to be obtained. So he cut down even the orthodox ration and tried to increase the day’s travel. His sister and brother-in-law seconded him; but they were frustrated by their heavy outfit and their own incompetence. It was a simple matter to give the dogs less food; but it was impossible to make the dogs travel faster, while their own inability to get under way earlier in the morning prevented them from travelling longer hours. Not only did they not know how to work dogs, but they did not know how to work themselves.

The first to go was Dub. Poor blundering thief that he was, always getting caught and punished, he had none the less been a faithful worker. His wrenched shoulder-blade, untreated and unrested, went from bad to worse, till finally Hal shot him with the big Colt’s revolver. It is a saying of the country that an Outside dog starves to death on the ration of the husky, so the six Outside dogs under Buck could do no less than die on half the ration of the husky. The Newfoundland went first, followed by the three short-haired pointers, the two mongrels hanging more grittily on to life, but going in the end.

By this time all the amenities and gentlenesses of the Southland had fallen away from the three people. Shorn of its glamour and romance, Arctic travel became to them a reality too harsh for their manhood and womanhood. Mercedes ceased weeping over the dogs, being too occupied with weeping over herself and with quarrelling with her husband and brother. To quarrel was the one thing they were never too weary to do. Their irritability arose out of their misery, increased with it, doubled upon it, outdistanced it. The wonderful patience of the trail which comes to men who toil hard and suffer sore, and remain sweet of speech and kindly, did not come to these two men and the woman. They had no inkling of such a patience. They were stiff and in pain; their muscles ached, their bones ached, their very hearts ached; and because of this they became sharp of speech, and hard words were first on their lips in the morning and last at night.

Charles and Hal wrangled whenever Mercedes gave them a chance. It was the cherished belief of each that he did more than his share of the work, and neither forbore to speak this belief at every opportunity. Sometimes Mercedes sided with her husband, sometimes with her brother. The result was a beautiful and unending family quarrel. Starting from a dispute as to which should chop a few sticks for the fire (a dispute which concerned only Charles and Hal), presently would be lugged in the rest of the family, fathers, mothers, uncles, cousins, people thousands of miles away, and some of them dead. That Hal’s views on art, or the sort of society plays his mother’s brother wrote, should have anything to do with the chopping of a few sticks of firewood, passes comprehension; nevertheless the quarrel was as likely to tend in that direction as in the direction of Charles’s political prejudices. And that Charles’s sister’s tale-bearing tongue should be relevant to the building of a Yukon fire, was apparent only to Mercedes, who disburdened herself of copious opinions upon that topic, and incidentally upon a few other traits unpleasantly peculiar to her husband’s family. In the meantime the fire remained unbuilt, the camp half pitched, and the dogs unfed.

Mercedes nursed a special grievance—the grievance of sex. She was pretty and soft, and had been chivalrously treated all her days. But the present treatment by her husband and brother was everything save chivalrous. It was her custom to be helpless. They complained. Upon which impeachment of what to her was her most essential sex-prerogative, she made their lives unendurable. She no longer considered the dogs, and because she was sore and tired, she persisted in riding on the sled. She was pretty and soft, but she weighed one hundred and twenty pounds—a lusty last straw to the load dragged by the weak and starving animals. She rode for days, till they fell in the traces and the sled stood still. Charles and Hal begged her to get off and walk, pleaded with her, entreated, the while she wept and importuned Heaven with a recital of their brutality.

On one occasion they took her off the sled by main strength. They never did it again. She let her legs go limp like a spoiled child, and sat down on the trail. They went on their way, but she did not move. After they had travelled three miles they unloaded the sled, came back for her, and by main strength put her on the sled again.

In the excess of their own misery they were callous to the suffering of their animals. Hal’s theory, which he practised on others, was that one must get hardened. He had started out preaching it to his sister and brother-in-law. Failing there, he hammered it into the dogs with a club. At the Five Fingers the dog-food gave out, and a toothless old squaw offered to trade them a few pounds of frozen horse-hide for the Colt’s revolver that kept the big hunting-knife company at Hal’s hip. A poor substitute for food was this hide, just as it had been stripped from the starved horses of the cattlemen six months back. In its frozen state it was more like strips of galvanized iron, and when a dog wrestled it into his stomach it thawed into thin and innutritious leathery strings and into a mass of short hair, irritating and indigestible.

And through it all Buck staggered along at the head of the team as in a nightmare. He pulled when he could; when he could no longer pull, he fell down and remained down till blows from whip or club drove him to his feet again. All the stiffness and gloss had gone out of his beautiful furry coat. The hair hung down, limp and draggled, or matted with dried blood where Hal’s club had bruised him. His muscles had wasted away to knotty strings, and the flesh pads had disappeared, so that each rib and every bone in his frame were outlined cleanly through the loose hide that was wrinkled in folds of emptiness. It was heartbreaking, only Buck’s heart was unbreakable. The man in the red sweater had proved that.

As it was with Buck, so was it with his mates. They were perambulating skeletons. There were seven all together, including him. In their very great misery they had become insensible to the bite of the lash or the bruise of the club. The pain of the beating was dull and distant, just as the things their eyes saw and their ears heard seemed dull and distant. They were not half living, or quarter living. They were simply so many bags of bones in which sparks of life fluttered faintly. When a halt was made, they dropped down in the traces like dead dogs, and the spark dimmed and paled and seemed to go out. And when the club or whip fell upon them, the spark fluttered feebly up, and they tottered to their feet and staggered on.

There came a day when Billee, the good-natured, fell and could not rise. Hal had traded off his revolver, so he took the axe and knocked Billee on the head as he lay in the traces, then cut the carcass out of the harness and dragged it to one side. Buck saw, and his mates saw, and they knew that this thing was very close to them. On the next day Koona went, and but five of them remained: Joe, too far gone to be malignant; Pike, crippled and limping, only half conscious and not conscious enough longer to malinger; Sol-leks, the one-eyed, still faithful to the toil of trace and trail, and mournful in that he had so little strength with which to pull; Teek, who had not travelled so far that winter and who was now beaten more than the others because he was fresher; and Buck, still at the head of the team, but no longer enforcing discipline or striving to enforce it, blind with weakness half the time and keeping the trail by the loom of it and by the dim feel of his feet.

It was beautiful spring weather, but neither dogs nor humans were aware of it. Each day the sun rose earlier and set later. It was dawn by three in the morning, and twilight lingered till nine at night. The whole long day was a blaze of sunshine. The ghostly winter silence had given way to the great spring murmur of awakening life. This murmur arose from all the land, fraught with the joy of living. It came from the things that lived and moved again, things which had been as dead and which had not moved during the long months of frost. The sap was rising in the pines. The willows and aspens were bursting out in young buds. Shrubs and vines were putting on fresh garbs of green. Crickets sang in the nights, and in the days all manner of creeping, crawling things rustled forth into the sun. Partridges and woodpeckers were booming and knocking in the forest. Squirrels were chattering, birds singing, and overhead honked the wild-fowl driving up from the south in cunning wedges that split the air.

From every hill slope came the trickle of running water, the music of unseen fountains. All things were thawing, bending, snapping. The Yukon was straining to break loose the ice that bound it down. It ate away from beneath; the sun ate from above. Air-holes formed, fissures sprang and spread apart, while thin sections of ice fell through bodily into the river. And amid all this bursting, rending, throbbing of awakening life, under the blazing sun and through the soft-sighing breezes, like wayfarers to death, staggered the two men, the woman, and the huskies.

With the dogs falling, Mercedes weeping and riding, Hal swearing innocuously, and Charles’s eyes wistfully watering, they staggered into John Thornton’s camp at the mouth of White River. When they halted, the dogs dropped down as though they had all been struck dead. Mercedes dried her eyes and looked at John Thornton. Charles sat down on a log to rest. He sat down very slowly and painstakingly what of his great stiffness. Hal did the talking. John Thornton was whittling the last touches on an axe-handle he had made from a stick of birch. He whittled and listened, gave monosyllabic replies, and, when it was asked, terse advice. He knew the breed, and he gave his advice in the certainty that it would not be followed.

“They told us up above that the bottom was dropping out of the trail and that the best thing for us to do was to lay over,” Hal said in response to Thornton’s warning to take no more chances on the rotten ice. “They told us we couldn’t make White River, and here we are.” This last with a sneering ring of triumph in it.

“And they told you true,” John Thornton answered. “The bottom’s likely to drop out at any moment. Only fools, with the blind luck of fools, could have made it. I tell you straight, I wouldn’t risk my carcass on that ice for all the gold in Alaska.”

“That’s because you’re not a fool, I suppose,” said Hal. “All the same, we’ll go on to Dawson.” He uncoiled his whip. “Get up there, Buck! Hi! Get up there! Mush on!”

Thornton went on whittling. It was idle, he knew, to get between a fool and his folly; while two or three fools more or less would not alter the scheme of things.

But the team did not get up at the command. It had long since passed into the stage where blows were required to rouse it. The whip flashed out, here and there, on its merciless errands. John Thornton compressed his lips. Sol-leks was the first to crawl to his feet. Teek followed. Joe came next, yelping with pain. Pike made painful efforts. Twice he fell over, when half up, and on the third attempt managed to rise. Buck made no effort. He lay quietly where he had fallen. The lash bit into him again and again, but he neither whined nor struggled. Several times Thornton started, as though to speak, but changed his mind. A moisture came into his eyes, and, as the whipping continued, he arose and walked irresolutely up and down.

This was the first time Buck had failed, in itself a sufficient reason to drive Hal into a rage. He exchanged the whip for the customary club. Buck refused to move under the rain of heavier blows which now fell upon him. Like his mates, he was barely able to get up, but, unlike them, he had made up his mind not to get up. He had a vague feeling of impending doom. This had been strong upon him when he pulled in to the bank, and it had not departed from him. What of the thin and rotten ice he had felt under his feet all day, it seemed that he sensed disaster close at hand, out there ahead on the ice where his master was trying to drive him. He refused to stir. So greatly had he suffered, and so far gone was he, that the blows did not hurt much. And as they continued to fall upon him, the spark of life within flickered and went down. It was nearly out. He felt strangely numb. As though from a great distance, he was aware that he was being beaten. The last sensations of pain left him. He no longer felt anything, though very faintly he could hear the impact of the club upon his body. But it was no longer his body, it seemed so far away.

And then, suddenly, without warning, uttering a cry that was inarticulate and more like the cry of an animal, John Thornton sprang upon the man who wielded the club. Hal was hurled backward, as though struck by a falling tree. Mercedes screamed. Charles looked on wistfully, wiped his watery eyes, but did not get up because of his stiffness.

John Thornton stood over Buck, struggling to control himself, too convulsed with rage to speak.

“If you strike that dog again, I’ll kill you,” he at last managed to say in a choking voice.

“It’s my dog,” Hal replied, wiping the blood from his mouth as he came back. “Get out of my way, or I’ll fix you. I’m going to Dawson.”

Thornton stood between him and Buck, and evinced no intention of getting out of the way. Hal drew his long hunting-knife. Mercedes screamed, cried, laughed, and manifested the chaotic abandonment of hysteria. Thornton rapped Hal’s knuckles with the axe-handle, knocking the knife to the ground. He rapped his knuckles again as he tried to pick it up. Then he stooped, picked it up himself, and with two strokes cut Buck’s traces.

Hal had no fight left in him. Besides, his hands were full with his sister, or his arms, rather; while Buck was too near dead to be of further use in hauling the sled. A few minutes later they pulled out from the bank and down the river. Buck heard them go and raised his head to see, Pike was leading, Sol-leks was at the wheel, and between were Joe and Teek. They were limping and staggering. Mercedes was riding the loaded sled. Hal guided at the gee-pole, and Charles stumbled along in the rear.

As Buck watched them, Thornton knelt beside him and with rough, kindly hands searched for broken bones. By the time his search had disclosed nothing more than many bruises and a state of terrible starvation, the sled was a quarter of a mile away. Dog and man watched it crawling along over the ice. Suddenly, they saw its back end drop down, as into a rut, and the gee-pole, with Hal clinging to it, jerk into the air. Mercedes’s scream came to their ears. They saw Charles turn and make one step to run back, and then a whole section of ice give way and dogs and humans disappear. A yawning hole was all that was to be seen. The bottom had dropped out of the trail.

John Thornton and Buck looked at each other.

“You poor devil,” said John Thornton, and Buck licked his hand.$kitap$, 2573) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 5, $kitap$VI. For the Love of a Man$kitap$, $kitap$When John Thornton froze his feet in the previous December his partners had made him comfortable and left him to get well, going on themselves up the river to get out a raft of saw-logs for Dawson. He was still limping slightly at the time he rescued Buck, but with the continued warm weather even the slight limp left him. And here, lying by the river bank through the long spring days, watching the running water, listening lazily to the songs of birds and the hum of nature, Buck slowly won back his strength.

A rest comes very good after one has travelled three thousand miles, and it must be confessed that Buck waxed lazy as his wounds healed, his muscles swelled out, and the flesh came back to cover his bones. For that matter, they were all loafing,—Buck, John Thornton, and Skeet and Nig,—waiting for the raft to come that was to carry them down to Dawson. Skeet was a little Irish setter who early made friends with Buck, who, in a dying condition, was unable to resent her first advances. She had the doctor trait which some dogs possess; and as a mother cat washes her kittens, so she washed and cleansed Buck’s wounds. Regularly, each morning after he had finished his breakfast, she performed her self-appointed task, till he came to look for her ministrations as much as he did for Thornton’s. Nig, equally friendly, though less demonstrative, was a huge black dog, half bloodhound and half deerhound, with eyes that laughed and a boundless good nature.

To Buck’s surprise these dogs manifested no jealousy toward him. They seemed to share the kindliness and largeness of John Thornton. As Buck grew stronger they enticed him into all sorts of ridiculous games, in which Thornton himself could not forbear to join; and in this fashion Buck romped through his convalescence and into a new existence. Love, genuine passionate love, was his for the first time. This he had never experienced at Judge Miller’s down in the sun-kissed Santa Clara Valley. With the Judge’s sons, hunting and tramping, it had been a working partnership; with the Judge’s grandsons, a sort of pompous guardianship; and with the Judge himself, a stately and dignified friendship. But love that was feverish and burning, that was adoration, that was madness, it had taken John Thornton to arouse.

This man had saved his life, which was something; but, further, he was the ideal master. Other men saw to the welfare of their dogs from a sense of duty and business expediency; he saw to the welfare of his as if they were his own children, because he could not help it. And he saw further. He never forgot a kindly greeting or a cheering word, and to sit down for a long talk with them (“gas” he called it) was as much his delight as theirs. He had a way of taking Buck’s head roughly between his hands, and resting his own head upon Buck’s, of shaking him back and forth, the while calling him ill names that to Buck were love names. Buck knew no greater joy than that rough embrace and the sound of murmured oaths, and at each jerk back and forth it seemed that his heart would be shaken out of his body so great was its ecstasy. And when, released, he sprang to his feet, his mouth laughing, his eyes eloquent, his throat vibrant with unuttered sound, and in that fashion remained without movement, John Thornton would reverently exclaim, “God! you can all but speak!”

Buck had a trick of love expression that was akin to hurt. He would often seize Thornton’s hand in his mouth and close so fiercely that the flesh bore the impress of his teeth for some time afterward. And as Buck understood the oaths to be love words, so the man understood this feigned bite for a caress.

For the most part, however, Buck’s love was expressed in adoration. While he went wild with happiness when Thornton touched him or spoke to him, he did not seek these tokens. Unlike Skeet, who was wont to shove her nose under Thornton’s hand and nudge and nudge till petted, or Nig, who would stalk up and rest his great head on Thornton’s knee, Buck was content to adore at a distance. He would lie by the hour, eager, alert, at Thornton’s feet, looking up into his face, dwelling upon it, studying it, following with keenest interest each fleeting expression, every movement or change of feature. Or, as chance might have it, he would lie farther away, to the side or rear, watching the outlines of the man and the occasional movements of his body. And often, such was the communion in which they lived, the strength of Buck’s gaze would draw John Thornton’s head around, and he would return the gaze, without speech, his heart shining out of his eyes as Buck’s heart shone out.

For a long time after his rescue, Buck did not like Thornton to get out of his sight. From the moment he left the tent to when he entered it again, Buck would follow at his heels. His transient masters since he had come into the Northland had bred in him a fear that no master could be permanent. He was afraid that Thornton would pass out of his life as Perrault and François and the Scotch half-breed had passed out. Even in the night, in his dreams, he was haunted by this fear. At such times he would shake off sleep and creep through the chill to the flap of the tent, where he would stand and listen to the sound of his master’s breathing.

But in spite of this great love he bore John Thornton, which seemed to bespeak the soft civilizing influence, the strain of the primitive, which the Northland had aroused in him, remained alive and active. Faithfulness and devotion, things born of fire and roof, were his; yet he retained his wildness and wiliness. He was a thing of the wild, come in from the wild to sit by John Thornton’s fire, rather than a dog of the soft Southland stamped with the marks of generations of civilization. Because of his very great love, he could not steal from this man, but from any other man, in any other camp, he did not hesitate an instant; while the cunning with which he stole enabled him to escape detection.

His face and body were scored by the teeth of many dogs, and he fought as fiercely as ever and more shrewdly. Skeet and Nig were too good-natured for quarrelling,—besides, they belonged to John Thornton; but the strange dog, no matter what the breed or valor, swiftly acknowledged Buck’s supremacy or found himself struggling for life with a terrible antagonist. And Buck was merciless. He had learned well the law of club and fang, and he never forewent an advantage or drew back from a foe he had started on the way to Death. He had lessoned from Spitz, and from the chief fighting dogs of the police and mail, and knew there was no middle course. He must master or be mastered; while to show mercy was a weakness. Mercy did not exist in the primordial life. It was misunderstood for fear, and such misunderstandings made for death. Kill or be killed, eat or be eaten, was the law; and this mandate, down out of the depths of Time, he obeyed.

He was older than the days he had seen and the breaths he had drawn. He linked the past with the present, and the eternity behind him throbbed through him in a mighty rhythm to which he swayed as the tides and seasons swayed. He sat by John Thornton’s fire, a broad-breasted dog, white-fanged and long-furred; but behind him were the shades of all manner of dogs, half-wolves and wild wolves, urgent and prompting, tasting the savor of the meat he ate, thirsting for the water he drank, scenting the wind with him, listening with him and telling him the sounds made by the wild life in the forest, dictating his moods, directing his actions, lying down to sleep with him when he lay down, and dreaming with him and beyond him and becoming themselves the stuff of his dreams.

So peremptorily did these shades beckon him, that each day mankind and the claims of mankind slipped farther from him. Deep in the forest a call was sounding, and as often as he heard this call, mysteriously thrilling and luring, he felt compelled to turn his back upon the fire and the beaten earth around it, and to plunge into the forest, and on and on, he knew not where or why; nor did he wonder where or why, the call sounding imperiously, deep in the forest. But as often as he gained the soft unbroken earth and the green shade, the love for John Thornton drew him back to the fire again.

Thornton alone held him. The rest of mankind was as nothing. Chance travellers might praise or pet him; but he was cold under it all, and from a too demonstrative man he would get up and walk away. When Thornton’s partners, Hans and Pete, arrived on the long-expected raft, Buck refused to notice them till he learned they were close to Thornton; after that he tolerated them in a passive sort of way, accepting favors from them as though he favored them by accepting. They were of the same large type as Thornton, living close to the earth, thinking simply and seeing clearly; and ere they swung the raft into the big eddy by the saw-mill at Dawson, they understood Buck and his ways, and did not insist upon an intimacy such as obtained with Skeet and Nig.

For Thornton, however, his love seemed to grow and grow. He, alone among men, could put a pack upon Buck’s back in the summer travelling. Nothing was too great for Buck to do, when Thornton commanded. One day (they had grub-staked themselves from the proceeds of the raft and left Dawson for the head-waters of the Tanana) the men and dogs were sitting on the crest of a cliff which fell away, straight down, to naked bed-rock three hundred feet below. John Thornton was sitting near the edge, Buck at his shoulder. A thoughtless whim seized Thornton, and he drew the attention of Hans and Pete to the experiment he had in mind. “Jump, Buck!” he commanded, sweeping his arm out and over the chasm. The next instant he was grappling with Buck on the extreme edge, while Hans and Pete were dragging them back into safety.

“It’s uncanny,” Pete said, after it was over and they had caught their speech.

Thornton shook his head. “No, it is splendid, and it is terrible, too. Do you know, it sometimes makes me afraid.”

“I’m not hankering to be the man that lays hands on you while he’s around,” Pete announced conclusively, nodding his head toward Buck.

“Py Jingo!” was Hans’s contribution. “Not mineself either.”

It was at Circle City, ere the year was out, that Pete’s apprehensions were realized. “Black” Burton, a man evil-tempered and malicious, had been picking a quarrel with a tenderfoot at the bar, when Thornton stepped good-naturedly between. Buck, as was his custom, was lying in a corner, head on paws, watching his master’s every action. Burton struck out, without warning, straight from the shoulder. Thornton was sent spinning, and saved himself from falling only by clutching the rail of the bar.

Those who were looking on heard what was neither bark nor yelp, but a something which is best described as a roar, and they saw Buck’s body rise up in the air as he left the floor for Burton’s throat. The man saved his life by instinctively throwing out his arm, but was hurled backward to the floor with Buck on top of him. Buck loosed his teeth from the flesh of the arm and drove in again for the throat. This time the man succeeded only in partly blocking, and his throat was torn open. Then the crowd was upon Buck, and he was driven off; but while a surgeon checked the bleeding, he prowled up and down, growling furiously, attempting to rush in, and being forced back by an array of hostile clubs. A “miners’ meeting,” called on the spot, decided that the dog had sufficient provocation, and Buck was discharged. But his reputation was made, and from that day his name spread through every camp in Alaska.

Later on, in the fall of the year, he saved John Thornton’s life in quite another fashion. The three partners were lining a long and narrow poling-boat down a bad stretch of rapids on the Forty-Mile Creek. Hans and Pete moved along the bank, snubbing with a thin Manila rope from tree to tree, while Thornton remained in the boat, helping its descent by means of a pole, and shouting directions to the shore. Buck, on the bank, worried and anxious, kept abreast of the boat, his eyes never off his master.

At a particularly bad spot, where a ledge of barely submerged rocks jutted out into the river, Hans cast off the rope, and, while Thornton poled the boat out into the stream, ran down the bank with the end in his hand to snub the boat when it had cleared the ledge. This it did, and was flying down-stream in a current as swift as a mill-race, when Hans checked it with the rope and checked too suddenly. The boat flirted over and snubbed in to the bank bottom up, while Thornton, flung sheer out of it, was carried down-stream toward the worst part of the rapids, a stretch of wild water in which no swimmer could live.

Buck had sprung in on the instant; and at the end of three hundred yards, amid a mad swirl of water, he overhauled Thornton. When he felt him grasp his tail, Buck headed for the bank, swimming with all his splendid strength. But the progress shoreward was slow; the progress down-stream amazingly rapid. From below came the fatal roaring where the wild current went wilder and was rent in shreds and spray by the rocks which thrust through like the teeth of an enormous comb. The suck of the water as it took the beginning of the last steep pitch was frightful, and Thornton knew that the shore was impossible. He scraped furiously over a rock, bruised across a second, and struck a third with crushing force. He clutched its slippery top with both hands, releasing Buck, and above the roar of the churning water shouted: “Go, Buck! Go!”

Buck could not hold his own, and swept on down-stream, struggling desperately, but unable to win back. When he heard Thornton’s command repeated, he partly reared out of the water, throwing his head high, as though for a last look, then turned obediently toward the bank. He swam powerfully and was dragged ashore by Pete and Hans at the very point where swimming ceased to be possible and destruction began.

They knew that the time a man could cling to a slippery rock in the face of that driving current was a matter of minutes, and they ran as fast as they could up the bank to a point far above where Thornton was hanging on. They attached the line with which they had been snubbing the boat to Buck’s neck and shoulders, being careful that it should neither strangle him nor impede his swimming, and launched him into the stream. He struck out boldly, but not straight enough into the stream. He discovered the mistake too late, when Thornton was abreast of him and a bare half-dozen strokes away while he was being carried helplessly past.

Hans promptly snubbed with the rope, as though Buck were a boat. The rope thus tightening on him in the sweep of the current, he was jerked under the surface, and under the surface he remained till his body struck against the bank and he was hauled out. He was half drowned, and Hans and Pete threw themselves upon him, pounding the breath into him and the water out of him. He staggered to his feet and fell down. The faint sound of Thornton’s voice came to them, and though they could not make out the words of it, they knew that he was in his extremity. His master’s voice acted on Buck like an electric shock. He sprang to his feet and ran up the bank ahead of the men to the point of his previous departure.

Again the rope was attached and he was launched, and again he struck out, but this time straight into the stream. He had miscalculated once, but he would not be guilty of it a second time. Hans paid out the rope, permitting no slack, while Pete kept it clear of coils. Buck held on till he was on a line straight above Thornton; then he turned, and with the speed of an express train headed down upon him. Thornton saw him coming, and, as Buck struck him like a battering ram, with the whole force of the current behind him, he reached up and closed with both arms around the shaggy neck. Hans snubbed the rope around the tree, and Buck and Thornton were jerked under the water. Strangling, suffocating, sometimes one uppermost and sometimes the other, dragging over the jagged bottom, smashing against rocks and snags, they veered in to the bank.

Thornton came to, belly downward and being violently propelled back and forth across a drift log by Hans and Pete. His first glance was for Buck, over whose limp and apparently lifeless body Nig was setting up a howl, while Skeet was licking the wet face and closed eyes. Thornton was himself bruised and battered, and he went carefully over Buck’s body, when he had been brought around, finding three broken ribs.

“That settles it,” he announced. “We camp right here.” And camp they did, till Buck’s ribs knitted and he was able to travel.

That winter, at Dawson, Buck performed another exploit, not so heroic, perhaps, but one that put his name many notches higher on the totem-pole of Alaskan fame. This exploit was particularly gratifying to the three men; for they stood in need of the outfit which it furnished, and were enabled to make a long-desired trip into the virgin East, where miners had not yet appeared. It was brought about by a conversation in the Eldorado Saloon, in which men waxed boastful of their favorite dogs. Buck, because of his record, was the target for these men, and Thornton was driven stoutly to defend him. At the end of half an hour one man stated that his dog could start a sled with five hundred pounds and walk off with it; a second bragged six hundred for his dog; and a third, seven hundred.

“Pooh! pooh!” said John Thornton; “Buck can start a thousand pounds.”

“And break it out? and walk off with it for a hundred yards?” demanded Matthewson, a Bonanza King, he of the seven hundred vaunt.

“And break it out, and walk off with it for a hundred yards,” John Thornton said coolly.

“Well,” Matthewson said, slowly and deliberately, so that all could hear, “I’ve got a thousand dollars that says he can’t. And there it is.” So saying, he slammed a sack of gold dust of the size of a bologna sausage down upon the bar.

Nobody spoke. Thornton’s bluff, if bluff it was, had been called. He could feel a flush of warm blood creeping up his face. His tongue had tricked him. He did not know whether Buck could start a thousand pounds. Half a ton! The enormousness of it appalled him. He had great faith in Buck’s strength and had often thought him capable of starting such a load; but never, as now, had he faced the possibility of it, the eyes of a dozen men fixed upon him, silent and waiting. Further, he had no thousand dollars; nor had Hans or Pete.

“I’ve got a sled standing outside now, with twenty fiftypound sacks of flour on it,” Matthewson went on with brutal directness; “so don’t let that hinder you.”

Thornton did not reply. He did not know what to say. He glanced from face to face in the absent way of a man who has lost the power of thought and is seeking somewhere to find the thing that will start it going again. The face of Jim O’Brien, a Mastodon King and old-time comrade, caught his eyes. It was as a cue to him, seeming to rouse him to do what he would never have dreamed of doing.

“Can you lend me a thousand?” he asked, almost in a whisper.

“Sure,” answered O’Brien, thumping down a plethoric sack by the side of Matthewson’s. “Though it’s little faith I’m having, John, that the beast can do the trick.”

The Eldorado emptied its occupants into the street to see the test. The tables were deserted, and the dealers and gamekeepers came forth to see the outcome of the wager and to lay odds. Several hundred men, furred and mittened, banked around the sled within easy distance. Matthewson’s sled, loaded with a thousand pounds of flour, had been standing for a couple of hours, and in the intense cold (it was sixty below zero) the runners had frozen fast to the hard-packed snow. Men offered odds of two to one that Buck could not budge the sled. A quibble arose concerning the phrase “break out.” O’Brien contended it was Thornton’s privilege to knock the runners loose, leaving Buck to “break it out” from a dead standstill. Matthewson insisted that the phrase included breaking the runners from the frozen grip of the snow. A majority of the men who had witnessed the making of the bet decided in his favor, whereat the odds went up to three to one against Buck.

There were no takers. Not a man believed him capable of the feat. Thornton had been hurried into the wager, heavy with doubt; and now that he looked at the sled itself, the concrete fact, with the regular team of ten dogs curled up in the snow before it, the more impossible the task appeared. Matthewson waxed jubilant.

“Three to one!” he proclaimed. “I’ll lay you another thousand at that figure, Thornton. What d’ye say?”

Thornton’s doubt was strong in his face, but his fighting spirit was aroused—the fighting spirit that soars above odds, fails to recognize the impossible, and is deaf to all save the clamor for battle. He called Hans and Pete to him. Their sacks were slim, and with his own the three partners could rake together only two hundred dollars. In the ebb of their fortunes, this sum was their total capital; yet they laid it unhesitatingly against Matthewson’s six hundred.

The team of ten dogs was unhitched, and Buck, with his own harness, was put into the sled. He had caught the contagion of the excitement, and he felt that in some way he must do a great thing for John Thornton. Murmurs of admiration at his splendid appearance went up. He was in perfect condition, without an ounce of superfluous flesh, and the one hundred and fifty pounds that he weighed were so many pounds of grit and virility. His furry coat shone with the sheen of silk. Down the neck and across the shoulders, his mane, in repose as it was, half bristled and seemed to lift with every movement, as though excess of vigor made each particular hair alive and active. The great breast and heavy fore legs were no more than in proportion with the rest of the body, where the muscles showed in tight rolls underneath the skin. Men felt these muscles and proclaimed them hard as iron, and the odds went down to two to one.

“Gad, sir! Gad, sir!” stuttered a member of the latest dynasty, a king of the Skookum Benches. “I offer you eight hundred for him, sir, before the test, sir; eight hundred just as he stands.”

Thornton shook his head and stepped to Buck’s side.

“You must stand off from him,” Matthewson protested. “Free play and plenty of room.”

The crowd fell silent; only could be heard the voices of the gamblers vainly offering two to one. Everybody acknowledged Buck a magnificent animal, but twenty fifty-pound sacks of flour bulked too large in their eyes for them to loosen their pouch-strings.

Thornton knelt down by Buck’s side. He took his head in his two hands and rested cheek on cheek. He did not playfully shake him, as was his wont, or murmur soft love curses; but he whispered in his ear. “As you love me, Buck. As you love me,” was what he whispered. Buck whined with suppressed eagerness.

The crowd was watching curiously. The affair was growing mysterious. It seemed like a conjuration. As Thornton got to his feet, Buck seized his mittened hand between his jaws, pressing in with his teeth and releasing slowly, half-reluctantly. It was the answer, in terms, not of speech, but of love. Thornton stepped well back.

“Now, Buck,” he said.

Buck tightened the traces, then slacked them for a matter of several inches. It was the way he had learned.

“Gee!” Thornton’s voice rang out, sharp in the tense silence.

Buck swung to the right, ending the movement in a plunge that took up the slack and with a sudden jerk arrested his one hundred and fifty pounds. The load quivered, and from under the runners arose a crisp crackling.

“Haw!” Thornton commanded.

Buck duplicated the manœuvre, this time to the left. The crackling turned into a snapping, the sled pivoting and the runners slipping and grating several inches to the side. The sled was broken out. Men were holding their breaths, intensely unconscious of the fact.

“Now, MUSH!”

Thornton’s command cracked out like a pistol-shot. Buck threw himself forward, tightening the traces with a jarring lunge. His whole body was gathered compactly together in the tremendous effort, the muscles writhing and knotting like live things under the silky fur. His great chest was low to the ground, his head forward and down, while his feet were flying like mad, the claws scarring the hard-packed snow in parallel grooves. The sled swayed and trembled, half-started forward. One of his feet slipped, and one man groaned aloud. Then the sled lurched ahead in what appeared a rapid succession of jerks, though it never really came to a dead stop again...half an inch...an inch... two inches... The jerks perceptibly diminished; as the sled gained momentum, he caught them up, till it was moving steadily along.

Men gasped and began to breathe again, unaware that for a moment they had ceased to breathe. Thornton was running behind, encouraging Buck with short, cheery words. The distance had been measured off, and as he neared the pile of firewood which marked the end of the hundred yards, a cheer began to grow and grow, which burst into a roar as he passed the firewood and halted at command. Every man was tearing himself loose, even Matthewson. Hats and mittens were flying in the air. Men were shaking hands, it did not matter with whom, and bubbling over in a general incoherent babel.

But Thornton fell on his knees beside Buck. Head was against head, and he was shaking him back and forth. Those who hurried up heard him cursing Buck, and he cursed him long and fervently, and softly and lovingly.

“Gad, sir! Gad, sir!” spluttered the Skookum Bench king. “I’ll give you a thousand for him, sir, a thousand, sir—twelve hundred, sir.”

Thornton rose to his feet. His eyes were wet. The tears were streaming frankly down his cheeks. “Sir,” he said to the Skookum Bench king, “no, sir. You can go to hell, sir. It’s the best I can do for you, sir.”

Buck seized Thornton’s hand in his teeth. Thornton shook him back and forth. As though animated by a common impulse, the onlookers drew back to a respectful distance; nor were they again indiscreet enough to interrupt.$kitap$, 2294) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('call-of-the-wild', 'en', 6, $kitap$VII. The Sounding of the Call$kitap$, $kitap$When Buck earned sixteen hundred dollars in five minutes for John Thornton, he made it possible for his master to pay off certain debts and to journey with his partners into the East after a fabled lost mine, the history of which was as old as the history of the country. Many men had sought it; few had found it; and more than a few there were who had never returned from the quest. This lost mine was steeped in tragedy and shrouded in mystery. No one knew of the first man. The oldest tradition stopped before it got back to him. From the beginning there had been an ancient and ramshackle cabin. Dying men had sworn to it, and to the mine the site of which it marked, clinching their testimony with nuggets that were unlike any known grade of gold in the Northland.

But no living man had looted this treasure house, and the dead were dead; wherefore John Thornton and Pete and Hans, with Buck and half a dozen other dogs, faced into the East on an unknown trail to achieve where men and dogs as good as themselves had failed. They sledded seventy miles up the Yukon, swung to the left into the Stewart River, passed the Mayo and the McQuestion, and held on until the Stewart itself became a streamlet, threading the upstanding peaks which marked the backbone of the continent.

John Thornton asked little of man or nature. He was unafraid of the wild. With a handful of salt and a rifle he could plunge into the wilderness and fare wherever he pleased and as long as he pleased. Being in no haste, Indian fashion, he hunted his dinner in the course of the day’s travel; and if he failed to find it, like the Indian, he kept on travelling, secure in the knowledge that sooner or later he would come to it. So, on this great journey into the East, straight meat was the bill of fare, ammunition and tools principally made up the load on the sled, and the time-card was drawn upon the limitless future.

To Buck it was boundless delight, this hunting, fishing, and indefinite wandering through strange places. For weeks at a time they would hold on steadily, day after day; and for weeks upon end they would camp, here and there, the dogs loafing and the men burning holes through frozen muck and gravel and washing countless pans of dirt by the heat of the fire. Sometimes they went hungry, sometimes they feasted riotously, all according to the abundance of game and the fortune of hunting. Summer arrived, and dogs and men packed on their backs, rafted across blue mountain lakes, and descended or ascended unknown rivers in slender boats whipsawed from the standing forest.

The months came and went, and back and forth they twisted through the uncharted vastness, where no men were and yet where men had been if the Lost Cabin were true. They went across divides in summer blizzards, shivered under the midnight sun on naked mountains between the timber line and the eternal snows, dropped into summer valleys amid swarming gnats and flies, and in the shadows of glaciers picked strawberries and flowers as ripe and fair as any the Southland could boast. In the fall of the year they penetrated a weird lake country, sad and silent, where wildfowl had been, but where then there was no life nor sign of life—only the blowing of chill winds, the forming of ice in sheltered places, and the melancholy rippling of waves on lonely beaches.

And through another winter they wandered on the obliterated trails of men who had gone before. Once, they came upon a path blazed through the forest, an ancient path, and the Lost Cabin seemed very near. But the path began nowhere and ended nowhere, and it remained mystery, as the man who made it and the reason he made it remained mystery. Another time they chanced upon the time-graven wreckage of a hunting lodge, and amid the shreds of rotted blankets John Thornton found a long-barrelled flint-lock. He knew it for a Hudson Bay Company gun of the young days in the Northwest, when such a gun was worth its height in beaver skins packed flat, And that was all—no hint as to the man who in an early day had reared the lodge and left the gun among the blankets.

Spring came on once more, and at the end of all their wandering they found, not the Lost Cabin, but a shallow placer in a broad valley where the gold showed like yellow butter across the bottom of the washing-pan. They sought no farther. Each day they worked earned them thousands of dollars in clean dust and nuggets, and they worked every day. The gold was sacked in moose-hide bags, fifty pounds to the bag, and piled like so much firewood outside the spruce-bough lodge. Like giants they toiled, days flashing on the heels of days like dreams as they heaped the treasure up.

There was nothing for the dogs to do, save the hauling in of meat now and again that Thornton killed, and Buck spent long hours musing by the fire. The vision of the short-legged hairy man came to him more frequently, now that there was little work to be done; and often, blinking by the fire, Buck wandered with him in that other world which he remembered.

The salient thing of this other world seemed fear. When he watched the hairy man sleeping by the fire, head between his knees and hands clasped above, Buck saw that he slept restlessly, with many starts and awakenings, at which times he would peer fearfully into the darkness and fling more wood upon the fire. Did they walk by the beach of a sea, where the hairy man gathered shellfish and ate them as he gathered, it was with eyes that roved everywhere for hidden danger and with legs prepared to run like the wind at its first appearance. Through the forest they crept noiselessly, Buck at the hairy man’s heels; and they were alert and vigilant, the pair of them, ears twitching and moving and nostrils quivering, for the man heard and smelled as keenly as Buck. The hairy man could spring up into the trees and travel ahead as fast as on the ground, swinging by the arms from limb to limb, sometimes a dozen feet apart, letting go and catching, never falling, never missing his grip. In fact, he seemed as much at home among the trees as on the ground; and Buck had memories of nights of vigil spent beneath trees wherein the hairy man roosted, holding on tightly as he slept.

And closely akin to the visions of the hairy man was the call still sounding in the depths of the forest. It filled him with a great unrest and strange desires. It caused him to feel a vague, sweet gladness, and he was aware of wild yearnings and stirrings for he knew not what. Sometimes he pursued the call into the forest, looking for it as though it were a tangible thing, barking softly or defiantly, as the mood might dictate. He would thrust his nose into the cool wood moss, or into the black soil where long grasses grew, and snort with joy at the fat earth smells; or he would crouch for hours, as if in concealment, behind fungus-covered trunks of fallen trees, wide-eyed and wide-eared to all that moved and sounded about him. It might be, lying thus, that he hoped to surprise this call he could not understand. But he did not know why he did these various things. He was impelled to do them, and did not reason about them at all.

Irresistible impulses seized him. He would be lying in camp, dozing lazily in the heat of the day, when suddenly his head would lift and his ears cock up, intent and listening, and he would spring to his feet and dash away, and on and on, for hours, through the forest aisles and across the open spaces where the niggerheads bunched. He loved to run down dry watercourses, and to creep and spy upon the bird life in the woods. For a day at a time he would lie in the underbrush where he could watch the partridges drumming and strutting up and down. But especially he loved to run in the dim twilight of the summer midnights, listening to the subdued and sleepy murmurs of the forest, reading signs and sounds as man may read a book, and seeking for the mysterious something that called—called, waking or sleeping, at all times, for him to come.

One night he sprang from sleep with a start, eager-eyed, nostrils quivering and scenting, his mane bristling in recurrent waves. From the forest came the call (or one note of it, for the call was many noted), distinct and definite as never before,—a long-drawn howl, like, yet unlike, any noise made by husky dog. And he knew it, in the old familiar way, as a sound heard before. He sprang through the sleeping camp and in swift silence dashed through the woods. As he drew closer to the cry he went more slowly, with caution in every movement, till he came to an open place among the trees, and looking out saw, erect on haunches, with nose pointed to the sky, a long, lean, timber wolf.

He had made no noise, yet it ceased from its howling and tried to sense his presence. Buck stalked into the open, half crouching, body gathered compactly together, tail straight and stiff, feet falling with unwonted care. Every movement advertised commingled threatening and overture of friendliness. It was the menacing truce that marks the meeting of wild beasts that prey. But the wolf fled at sight of him. He followed, with wild leapings, in a frenzy to overtake. He ran him into a blind channel, in the bed of the creek where a timber jam barred the way. The wolf whirled about, pivoting on his hind legs after the fashion of Joe and of all cornered husky dogs, snarling and bristling, clipping his teeth together in a continuous and rapid succession of snaps.

Buck did not attack, but circled him about and hedged him in with friendly advances. The wolf was suspicious and afraid; for Buck made three of him in weight, while his head barely reached Buck’s shoulder. Watching his chance, he darted away, and the chase was resumed. Time and again he was cornered, and the thing repeated, though he was in poor condition, or Buck could not so easily have overtaken him. He would run till Buck’s head was even with his flank, when he would whirl around at bay, only to dash away again at the first opportunity.

But in the end Buck’s pertinacity was rewarded; for the wolf, finding that no harm was intended, finally sniffed noses with him. Then they became friendly, and played about in the nervous, half-coy way with which fierce beasts belie their fierceness. After some time of this the wolf started off at an easy lope in a manner that plainly showed he was going somewhere. He made it clear to Buck that he was to come, and they ran side by side through the sombre twilight, straight up the creek bed, into the gorge from which it issued, and across the bleak divide where it took its rise.

On the opposite slope of the watershed they came down into a level country where were great stretches of forest and many streams, and through these great stretches they ran steadily, hour after hour, the sun rising higher and the day growing warmer. Buck was wildly glad. He knew he was at last answering the call, running by the side of his wood brother toward the place from where the call surely came. Old memories were coming upon him fast, and he was stirring to them as of old he stirred to the realities of which they were the shadows. He had done this thing before, somewhere in that other and dimly remembered world, and he was doing it again, now, running free in the open, the unpacked earth underfoot, the wide sky overhead.

They stopped by a running stream to drink, and, stopping, Buck remembered John Thornton. He sat down. The wolf started on toward the place from where the call surely came, then returned to him, sniffing noses and making actions as though to encourage him. But Buck turned about and started slowly on the back track. For the better part of an hour the wild brother ran by his side, whining softly. Then he sat down, pointed his nose upward, and howled. It was a mournful howl, and as Buck held steadily on his way he heard it grow faint and fainter until it was lost in the distance.

John Thornton was eating dinner when Buck dashed into camp and sprang upon him in a frenzy of affection, overturning him, scrambling upon him, licking his face, biting his hand—“playing the general tom-fool,” as John Thornton characterized it, the while he shook Buck back and forth and cursed him lovingly.

For two days and nights Buck never left camp, never let Thornton out of his sight. He followed him about at his work, watched him while he ate, saw him into his blankets at night and out of them in the morning. But after two days the call in the forest began to sound more imperiously than ever. Buck’s restlessness came back on him, and he was haunted by recollections of the wild brother, and of the smiling land beyond the divide and the run side by side through the wide forest stretches. Once again he took to wandering in the woods, but the wild brother came no more; and though he listened through long vigils, the mournful howl was never raised.

He began to sleep out at night, staying away from camp for days at a time; and once he crossed the divide at the head of the creek and went down into the land of timber and streams. There he wandered for a week, seeking vainly for fresh sign of the wild brother, killing his meat as he travelled and travelling with the long, easy lope that seems never to tire. He fished for salmon in a broad stream that emptied somewhere into the sea, and by this stream he killed a large black bear, blinded by the mosquitoes while likewise fishing, and raging through the forest helpless and terrible. Even so, it was a hard fight, and it aroused the last latent remnants of Buck’s ferocity. And two days later, when he returned to his kill and found a dozen wolverenes quarrelling over the spoil, he scattered them like chaff; and those that fled left two behind who would quarrel no more.

The blood-longing became stronger than ever before. He was a killer, a thing that preyed, living on the things that lived, unaided, alone, by virtue of his own strength and prowess, surviving triumphantly in a hostile environment where only the strong survived. Because of all this he became possessed of a great pride in himself, which communicated itself like a contagion to his physical being. It advertised itself in all his movements, was apparent in the play of every muscle, spoke plainly as speech in the way he carried himself, and made his glorious furry coat if anything more glorious. But for the stray brown on his muzzle and above his eyes, and for the splash of white hair that ran midmost down his chest, he might well have been mistaken for a gigantic wolf, larger than the largest of the breed. From his St. Bernard father he had inherited size and weight, but it was his shepherd mother who had given shape to that size and weight. His muzzle was the long wolf muzzle, save that it was larger than the muzzle of any wolf; and his head, somewhat broader, was the wolf head on a massive scale.

His cunning was wolf cunning, and wild cunning; his intelligence, shepherd intelligence and St. Bernard intelligence; and all this, plus an experience gained in the fiercest of schools, made him as formidable a creature as any that roamed the wild. A carnivorous animal living on a straight meat diet, he was in full flower, at the high tide of his life, overspilling with vigor and virility. When Thornton passed a caressing hand along his back, a snapping and crackling followed the hand, each hair discharging its pent magnetism at the contact. Every part, brain and body, nerve tissue and fibre, was keyed to the most exquisite pitch; and between all the parts there was a perfect equilibrium or adjustment. To sights and sounds and events which required action, he responded with lightning-like rapidity. Quickly as a husky dog could leap to defend from attack or to attack, he could leap twice as quickly. He saw the movement, or heard sound, and responded in less time than another dog required to compass the mere seeing or hearing. He perceived and determined and responded in the same instant. In point of fact the three actions of perceiving, determining, and responding were sequential; but so infinitesimal were the intervals of time between them that they appeared simultaneous. His muscles were surcharged with vitality, and snapped into play sharply, like steel springs. Life streamed through him in splendid flood, glad and rampant, until it seemed that it would burst him asunder in sheer ecstasy and pour forth generously over the world.

“Never was there such a dog,” said John Thornton one day, as the partners watched Buck marching out of camp.

“When he was made, the mould was broke,” said Pete.

“Py jingo! I t’ink so mineself,” Hans affirmed.

They saw him marching out of camp, but they did not see the instant and terrible transformation which took place as soon as he was within the secrecy of the forest. He no longer marched. At once he became a thing of the wild, stealing along softly, cat-footed, a passing shadow that appeared and disappeared among the shadows. He knew how to take advantage of every cover, to crawl on his belly like a snake, and like a snake to leap and strike. He could take a ptarmigan from its nest, kill a rabbit as it slept, and snap in mid air the little chipmunks fleeing a second too late for the trees. Fish, in open pools, were not too quick for him; nor were beaver, mending their dams, too wary. He killed to eat, not from wantonness; but he preferred to eat what he killed himself. So a lurking humor ran through his deeds, and it was his delight to steal upon the squirrels, and, when he all but had them, to let them go, chattering in mortal fear to the treetops.

As the fall of the year came on, the moose appeared in greater abundance, moving slowly down to meet the winter in the lower and less rigorous valleys. Buck had already dragged down a stray part-grown calf; but he wished strongly for larger and more formidable quarry, and he came upon it one day on the divide at the head of the creek. A band of twenty moose had crossed over from the land of streams and timber, and chief among them was a great bull. He was in a savage temper, and, standing over six feet from the ground, was as formidable an antagonist as even Buck could desire. Back and forth the bull tossed his great palmated antlers, branching to fourteen points and embracing seven feet within the tips. His small eyes burned with a vicious and bitter light, while he roared with fury at sight of Buck.

From the bull’s side, just forward of the flank, protruded a feathered arrow-end, which accounted for his savageness. Guided by that instinct which came from the old hunting days of the primordial world, Buck proceeded to cut the bull out from the herd. It was no slight task. He would bark and dance about in front of the bull, just out of reach of the great antlers and of the terrible splay hoofs which could have stamped his life out with a single blow. Unable to turn his back on the fanged danger and go on, the bull would be driven into paroxysms of rage. At such moments he charged Buck, who retreated craftily, luring him on by a simulated inability to escape. But when he was thus separated from his fellows, two or three of the younger bulls would charge back upon Buck and enable the wounded bull to rejoin the herd.

There is a patience of the wild—dogged, tireless, persistent as life itself—that holds motionless for endless hours the spider in its web, the snake in its coils, the panther in its ambuscade; this patience belongs peculiarly to life when it hunts its living food; and it belonged to Buck as he clung to the flank of the herd, retarding its march, irritating the young bulls, worrying the cows with their half-grown calves, and driving the wounded bull mad with helpless rage. For half a day this continued. Buck multiplied himself, attacking from all sides, enveloping the herd in a whirlwind of menace, cutting out his victim as fast as it could rejoin its mates, wearing out the patience of creatures preyed upon, which is a lesser patience than that of creatures preying.

As the day wore along and the sun dropped to its bed in the northwest (the darkness had come back and the fall nights were six hours long), the young bulls retraced their steps more and more reluctantly to the aid of their beset leader. The down-coming winter was harrying them on to the lower levels, and it seemed they could never shake off this tireless creature that held them back. Besides, it was not the life of the herd, or of the young bulls, that was threatened. The life of only one member was demanded, which was a remoter interest than their lives, and in the end they were content to pay the toll.

As twilight fell the old bull stood with lowered head, watching his mates—the cows he had known, the calves he had fathered, the bulls he had mastered—as they shambled on at a rapid pace through the fading light. He could not follow, for before his nose leaped the merciless fanged terror that would not let him go. Three hundredweight more than half a ton he weighed; he had lived a long, strong life, full of fight and struggle, and at the end he faced death at the teeth of a creature whose head did not reach beyond his great knuckled knees.

From then on, night and day, Buck never left his prey, never gave it a moment’s rest, never permitted it to browse the leaves of trees or the shoots of young birch and willow. Nor did he give the wounded bull opportunity to slake his burning thirst in the slender trickling streams they crossed. Often, in desperation, he burst into long stretches of flight. At such times Buck did not attempt to stay him, but loped easily at his heels, satisfied with the way the game was played, lying down when the moose stood still, attacking him fiercely when he strove to eat or drink.

The great head drooped more and more under its tree of horns, and the shambling trot grew weak and weaker. He took to standing for long periods, with nose to the ground and dejected ears dropped limply; and Buck found more time in which to get water for himself and in which to rest. At such moments, panting with red lolling tongue and with eyes fixed upon the big bull, it appeared to Buck that a change was coming over the face of things. He could feel a new stir in the land. As the moose were coming into the land, other kinds of life were coming in. Forest and stream and air seemed palpitant with their presence. The news of it was borne in upon him, not by sight, or sound, or smell, but by some other and subtler sense. He heard nothing, saw nothing, yet knew that the land was somehow different; that through it strange things were afoot and ranging; and he resolved to investigate after he had finished the business in hand.

At last, at the end of the fourth day, he pulled the great moose down. For a day and a night he remained by the kill, eating and sleeping, turn and turn about. Then, rested, refreshed and strong, he turned his face toward camp and John Thornton. He broke into the long easy lope, and went on, hour after hour, never at loss for the tangled way, heading straight home through strange country with a certitude of direction that put man and his magnetic needle to shame.

As he held on he became more and more conscious of the new stir in the land. There was life abroad in it different from the life which had been there throughout the summer. No longer was this fact borne in upon him in some subtle, mysterious way. The birds talked of it, the squirrels chattered about it, the very breeze whispered of it. Several times he stopped and drew in the fresh morning air in great sniffs, reading a message which made him leap on with greater speed. He was oppressed with a sense of calamity happening, if it were not calamity already happened; and as he crossed the last watershed and dropped down into the valley toward camp, he proceeded with greater caution.

Three miles away he came upon a fresh trail that sent his neck hair rippling and bristling, It led straight toward camp and John Thornton. Buck hurried on, swiftly and stealthily, every nerve straining and tense, alert to the multitudinous details which told a story—all but the end. His nose gave him a varying description of the passage of the life on the heels of which he was travelling. He remarked the pregnant silence of the forest. The bird life had flitted. The squirrels were in hiding. One only he saw,—a sleek gray fellow, flattened against a gray dead limb so that he seemed a part of it, a woody excrescence upon the wood itself.

As Buck slid along with the obscureness of a gliding shadow, his nose was jerked suddenly to the side as though a positive force had gripped and pulled it. He followed the new scent into a thicket and found Nig. He was lying on his side, dead where he had dragged himself, an arrow protruding, head and feathers, from either side of his body.

A hundred yards farther on, Buck came upon one of the sled-dogs Thornton had bought in Dawson. This dog was thrashing about in a death-struggle, directly on the trail, and Buck passed around him without stopping. From the camp came the faint sound of many voices, rising and falling in a sing-song chant. Bellying forward to the edge of the clearing, he found Hans, lying on his face, feathered with arrows like a porcupine. At the same instant Buck peered out where the spruce-bough lodge had been and saw what made his hair leap straight up on his neck and shoulders. A gust of overpowering rage swept over him. He did not know that he growled, but he growled aloud with a terrible ferocity. For the last time in his life he allowed passion to usurp cunning and reason, and it was because of his great love for John Thornton that he lost his head.

The Yeehats were dancing about the wreckage of the spruce-bough lodge when they heard a fearful roaring and saw rushing upon them an animal the like of which they had never seen before. It was Buck, a live hurricane of fury, hurling himself upon them in a frenzy to destroy. He sprang at the foremost man (it was the chief of the Yeehats), ripping the throat wide open till the rent jugular spouted a fountain of blood. He did not pause to worry the victim, but ripped in passing, with the next bound tearing wide the throat of a second man. There was no withstanding him. He plunged about in their very midst, tearing, rending, destroying, in constant and terrific motion which defied the arrows they discharged at him. In fact, so inconceivably rapid were his movements, and so closely were the Indians tangled together, that they shot one another with the arrows; and one young hunter, hurling a spear at Buck in mid air, drove it through the chest of another hunter with such force that the point broke through the skin of the back and stood out beyond. Then a panic seized the Yeehats, and they fled in terror to the woods, proclaiming as they fled the advent of the Evil Spirit.

And truly Buck was the Fiend incarnate, raging at their heels and dragging them down like deer as they raced through the trees. It was a fateful day for the Yeehats. They scattered far and wide over the country, and it was not till a week later that the last of the survivors gathered together in a lower valley and counted their losses. As for Buck, wearying of the pursuit, he returned to the desolated camp. He found Pete where he had been killed in his blankets in the first moment of surprise. Thornton’s desperate struggle was fresh-written on the earth, and Buck scented every detail of it down to the edge of a deep pool. By the edge, head and fore feet in the water, lay Skeet, faithful to the last. The pool itself, muddy and discolored from the sluice boxes, effectually hid what it contained, and it contained John Thornton; for Buck followed his trace into the water, from which no trace led away.

All day Buck brooded by the pool or roamed restlessly about the camp. Death, as a cessation of movement, as a passing out and away from the lives of the living, he knew, and he knew John Thornton was dead. It left a great void in him, somewhat akin to hunger, but a void which ached and ached, and which food could not fill. At times, when he paused to contemplate the carcasses of the Yeehats, he forgot the pain of it; and at such times he was aware of a great pride in himself,—a pride greater than any he had yet experienced. He had killed man, the noblest game of all, and he had killed in the face of the law of club and fang. He sniffed the bodies curiously. They had died so easily. It was harder to kill a husky dog than them. They were no match at all, were it not for their arrows and spears and clubs. Thenceforward he would be unafraid of them except when they bore in their hands their arrows, spears, and clubs.

Night came on, and a full moon rose high over the trees into the sky, lighting the land till it lay bathed in ghostly day. And with the coming of the night, brooding and mourning by the pool, Buck became alive to a stirring of the new life in the forest other than that which the Yeehats had made, He stood up, listening and scenting. From far away drifted a faint, sharp yelp, followed by a chorus of similar sharp yelps. As the moments passed the yelps grew closer and louder. Again Buck knew them as things heard in that other world which persisted in his memory. He walked to the centre of the open space and listened. It was the call, the many-noted call, sounding more luringly and compellingly than ever before. And as never before, he was ready to obey. John Thornton was dead. The last tie was broken. Man and the claims of man no longer bound him.

Hunting their living meat, as the Yeehats were hunting it, on the flanks of the migrating moose, the wolf pack had at last crossed over from the land of streams and timber and invaded Buck’s valley. Into the clearing where the moonlight streamed, they poured in a silvery flood; and in the centre of the clearing stood Buck, motionless as a statue, waiting their coming. They were awed, so still and large he stood, and a moment’s pause fell, till the boldest one leaped straight for him. Like a flash Buck struck, breaking the neck. Then he stood, without movement, as before, the stricken wolf rolling in agony behind him. Three others tried it in sharp succession; and one after the other they drew back, streaming blood from slashed throats or shoulders.

This was sufficient to fling the whole pack forward, pell-mell, crowded together, blocked and confused by its eagerness to pull down the prey. Buck’s marvellous quickness and agility stood him in good stead. Pivoting on his hind legs, and snapping and gashing, he was everywhere at once, presenting a front which was apparently unbroken so swiftly did he whirl and guard from side to side. But to prevent them from getting behind him, he was forced back, down past the pool and into the creek bed, till he brought up against a high gravel bank. He worked along to a right angle in the bank which the men had made in the course of mining, and in this angle he came to bay, protected on three sides and with nothing to do but face the front.

And so well did he face it, that at the end of half an hour the wolves drew back discomfited. The tongues of all were out and lolling, the white fangs showing cruelly white in the moonlight. Some were lying down with heads raised and ears pricked forward; others stood on their feet, watching him; and still others were lapping water from the pool. One wolf, long and lean and gray, advanced cautiously, in a friendly manner, and Buck recognized the wild brother with whom he had run for a night and a day. He was whining softly, and, as Buck whined, they touched noses.

Then an old wolf, gaunt and battle-scarred, came forward. Buck writhed his lips into the preliminary of a snarl, but sniffed noses with him, Whereupon the old wolf sat down, pointed nose at the moon, and broke out the long wolf howl. The others sat down and howled. And now the call came to Buck in unmistakable accents. He, too, sat down and howled. This over, he came out of his angle and the pack crowded around him, sniffing in half-friendly, half-savage manner. The leaders lifted the yelp of the pack and sprang away into the woods. The wolves swung in behind, yelping in chorus. And Buck ran with them, side by side with the wild brother, yelping as he ran.

And here may well end the story of Buck. The years were not many when the Yeehats noted a change in the breed of timber wolves; for some were seen with splashes of brown on head and muzzle, and with a rift of white centring down the chest. But more remarkable than this, the Yeehats tell of a Ghost Dog that runs at the head of the pack. They are afraid of this Ghost Dog, for it has cunning greater than they, stealing from their camps in fierce winters, robbing their traps, slaying their dogs, and defying their bravest hunters.

Nay, the tale grows worse. Hunters there are who fail to return to the camp, and hunters there have been whom their tribesmen found with throats slashed cruelly open and with wolf prints about them in the snow greater than the prints of any wolf. Each fall, when the Yeehats follow the movement of the moose, there is a certain valley which they never enter. And women there are who become sad when the word goes over the fire of how the Evil Spirit came to select that valley for an abiding-place.

In the summers there is one visitor, however, to that valley, of which the Yeehats do not know. It is a great, gloriously coated wolf, like, and yet unlike, all other wolves. He crosses alone from the smiling timber land and comes down into an open space among the trees. Here a yellow stream flows from rotted moose-hide sacks and sinks into the ground, with long grasses growing through it and vegetable mould overrunning it and hiding its yellow from the sun; and here he muses for a time, howling once, long and mournfully, ere he departs.

But he is not always alone. When the long winter nights come on and the wolves follow their meat into the lower valleys, he may be seen running at the head of the pack through the pale moonlight or glimmering borealis, leaping gigantic above his fellows, his great throat a-bellow as he sings a song of the younger world, which is the song of the pack.$kitap$, 2981) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- tom-sawyer (36 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('tom-sawyer', $kitap$Mark Twain$kitap$, array['roman', 'klasik']::text[], '#5A4A2A', '#F6F0E2', null, $kitap${"en": "Whitewashed fences, a buried treasure and a murder in a midnight graveyard: Tom Sawyer's boyhood adventures on the Mississippi.", "tr": "Badanalanan çitler, gömülü bir hazine ve gece yarısı mezarlıkta işlenen bir cinayet: Tom Sawyer'ın Mississippi kıyısındaki çocukluk maceraları.", "uz": "Oqlangan devor, ko‘milgan xazina va yarim tunda qabristondagi qotillik: Tom Soyerning Missisipi bo‘yidagi bolalik sarguzashtlari."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('tom-sawyer', 'en', $kitap$The Adventures of Tom Sawyer$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'tom-sawyer' and lang = 'en' and idx >= 36;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 0, $kitap$Chapter I$kitap$, $kitap$“Tom!”

No answer.

“TOM!”

No answer.

“What’s gone with that boy, I wonder? You TOM!”

No answer.

The old lady pulled her spectacles down and looked over them about the room; then she put them up and looked out under them. She seldom or never looked through them for so small a thing as a boy; they were her state pair, the pride of her heart, and were built for “style,” not service—she could have seen through a pair of stove-lids just as well. She looked perplexed for a moment, and then said, not fiercely, but still loud enough for the furniture to hear:

“Well, I lay if I get hold of you I’ll—”

She did not finish, for by this time she was bending down and punching under the bed with the broom, and so she needed breath to punctuate the punches with. She resurrected nothing but the cat.

“I never did see the beat of that boy!”

She went to the open door and stood in it and looked out among the tomato vines and “jimpson” weeds that constituted the garden. No Tom. So she lifted up her voice at an angle calculated for distance and shouted:

“Y-o-u-u TOM!”

There was a slight noise behind her and she turned just in time to seize a small boy by the slack of his roundabout and arrest his flight.

“There! I might ’a’ thought of that closet. What you been doing in there?”

“Nothing.”

“Nothing! Look at your hands. And look at your mouth. What is that truck?”

“I don’t know, aunt.”

“Well, I know. It’s jam—that’s what it is. Forty times I’ve said if you didn’t let that jam alone I’d skin you. Hand me that switch.”

The switch hovered in the air—the peril was desperate—

“My! Look behind you, aunt!”

The old lady whirled round, and snatched her skirts out of danger. The lad fled on the instant, scrambled up the high board-fence, and disappeared over it.

His aunt Polly stood surprised a moment, and then broke into a gentle laugh.

“Hang the boy, can’t I never learn anything? Ain’t he played me tricks enough like that for me to be looking out for him by this time? But old fools is the biggest fools there is. Can’t learn an old dog new tricks, as the saying is. But my goodness, he never plays them alike, two days, and how is a body to know what’s coming? He ’pears to know just how long he can torment me before I get my dander up, and he knows if he can make out to put me off for a minute or make me laugh, it’s all down again and I can’t hit him a lick. I ain’t doing my duty by that boy, and that’s the Lord’s truth, goodness knows. Spare the rod and spile the child, as the Good Book says. I’m a laying up sin and suffering for us both, I know. He’s full of the Old Scratch, but laws-a-me! he’s my own dead sister’s boy, poor thing, and I ain’t got the heart to lash him, somehow. Every time I let him off, my conscience does hurt me so, and every time I hit him my old heart most breaks. Well-a-well, man that is born of woman is of few days and full of trouble, as the Scripture says, and I reckon it’s so. He’ll play hookey this evening,[*] and I’ll just be obleeged to make him work, tomorrow, to punish him. It’s mighty hard to make him work Saturdays, when all the boys is having holiday, but he hates work more than he hates anything else, and I’ve got to do some of my duty by him, or I’ll be the ruination of the child.”

[*] Southwestern for “afternoon”

Tom did play hookey, and he had a very good time. He got back home barely in season to help Jim, the small colored boy, saw next-day’s wood and split the kindlings before supper—at least he was there in time to tell his adventures to Jim while Jim did three-fourths of the work. Tom’s younger brother (or rather half-brother) Sid was already through with his part of the work (picking up chips), for he was a quiet boy, and had no adventurous, trouble-some ways.

While Tom was eating his supper, and stealing sugar as opportunity offered, Aunt Polly asked him questions that were full of guile, and very deep—for she wanted to trap him into damaging revealments. Like many other simple-hearted souls, it was her pet vanity to believe she was endowed with a talent for dark and mysterious diplomacy, and she loved to contemplate her most transparent devices as marvels of low cunning. Said she:

“Tom, it was middling warm in school, warn’t it?”

“Yes’m.”

“Powerful warm, warn’t it?”

“Yes’m.”

“Didn’t you want to go in a-swimming, Tom?”

A bit of a scare shot through Tom—a touch of uncomfortable suspicion. He searched Aunt Polly’s face, but it told him nothing. So he said:

“No’m—well, not very much.”

The old lady reached out her hand and felt Tom’s shirt, and said:

“But you ain’t too warm now, though.” And it flattered her to reflect that she had discovered that the shirt was dry without anybody knowing that that was what she had in her mind. But in spite of her, Tom knew where the wind lay, now. So he forestalled what might be the next move:

“Some of us pumped on our heads—mine’s damp yet. See?”

Aunt Polly was vexed to think she had overlooked that bit of circumstantial evidence, and missed a trick. Then she had a new inspiration:

“Tom, you didn’t have to undo your shirt collar where I sewed it, to pump on your head, did you? Unbutton your jacket!”

The trouble vanished out of Tom’s face. He opened his jacket. His shirt collar was securely sewed.

“Bother! Well, go ’long with you. I’d made sure you’d played hookey and been a-swimming. But I forgive ye, Tom. I reckon you’re a kind of a singed cat, as the saying is—better’n you look. This time.”

She was half sorry her sagacity had miscarried, and half glad that Tom had stumbled into obedient conduct for once.

But Sidney said:

“Well, now, if I didn’t think you sewed his collar with white thread, but it’s black.”

“Why, I did sew it with white! Tom!”

But Tom did not wait for the rest. As he went out at the door he said:

“Siddy, I’ll lick you for that.”

In a safe place Tom examined two large needles which were thrust into the lapels of his jacket, and had thread bound about them—one needle carried white thread and the other black. He said:

“She’d never noticed if it hadn’t been for Sid. Confound it! sometimes she sews it with white, and sometimes she sews it with black. I wish to gee-miny she’d stick to one or t’other—I can’t keep the run of ’em. But I bet you I’ll lam Sid for that. I’ll learn him!”

He was not the Model Boy of the village. He knew the model boy very well though—and loathed him.

Within two minutes, or even less, he had forgotten all his troubles. Not because his troubles were one whit less heavy and bitter to him than a man’s are to a man, but because a new and powerful interest bore them down and drove them out of his mind for the time—just as men’s misfortunes are forgotten in the excitement of new enterprises. This new interest was a valued novelty in whistling, which he had just acquired from a negro, and he was suffering to practise it undisturbed. It consisted in a peculiar bird-like turn, a sort of liquid warble, produced by touching the tongue to the roof of the mouth at short intervals in the midst of the music—the reader probably remembers how to do it, if he has ever been a boy. Diligence and attention soon gave him the knack of it, and he strode down the street with his mouth full of harmony and his soul full of gratitude. He felt much as an astronomer feels who has discovered a new planet—no doubt, as far as strong, deep, unalloyed pleasure is concerned, the advantage was with the boy, not the astronomer.

The summer evenings were long. It was not dark, yet. Presently Tom checked his whistle. A stranger was before him—a boy a shade larger than himself. A new-comer of any age or either sex was an impressive curiosity in the poor little shabby village of St. Petersburg. This boy was well dressed, too—well dressed on a week-day. This was simply astounding. His cap was a dainty thing, his close-buttoned blue cloth roundabout was new and natty, and so were his pantaloons. He had shoes on—and it was only Friday. He even wore a necktie, a bright bit of ribbon. He had a citified air about him that ate into Tom’s vitals. The more Tom stared at the splendid marvel, the higher he turned up his nose at his finery and the shabbier and shabbier his own outfit seemed to him to grow. Neither boy spoke. If one moved, the other moved—but only sidewise, in a circle; they kept face to face and eye to eye all the time. Finally Tom said:

“I can lick you!”

“I’d like to see you try it.”

“Well, I can do it.”

“No you can’t, either.”

“Yes I can.”

“No you can’t.”

“I can.”

“You can’t.”

“Can!”

“Can’t!”

An uncomfortable pause. Then Tom said:

“What’s your name?”

“’Tisn’t any of your business, maybe.”

“Well I ’low I’ll make it my business.”

“Well why don’t you?”

“If you say much, I will.”

“Much—much—much. There now.”

“Oh, you think you’re mighty smart, don’t you? I could lick you with one hand tied behind me, if I wanted to.”

“Well why don’t you do it? You say you can do it.”

“Well I will, if you fool with me.”

“Oh yes—I’ve seen whole families in the same fix.”

“Smarty! You think you’re some, now, don’t you? Oh, what a hat!”

“You can lump that hat if you don’t like it. I dare you to knock it off—and anybody that’ll take a dare will suck eggs.”

“You’re a liar!”

“You’re another.”

“You’re a fighting liar and dasn’t take it up.”

“Aw—take a walk!”

“Say—if you give me much more of your sass I’ll take and bounce a rock off’n your head.”

“Oh, of course you will.”

“Well I will.”

“Well why don’t you do it then? What do you keep saying you will for? Why don’t you do it? It’s because you’re afraid.”

“I ain’t afraid.”

“You are.”

“I ain’t.”

“You are.”

Another pause, and more eying and sidling around each other. Presently they were shoulder to shoulder. Tom said:

“Get away from here!”

“Go away yourself!”

“I won’t.”

“I won’t either.”

So they stood, each with a foot placed at an angle as a brace, and both shoving with might and main, and glowering at each other with hate. But neither could get an advantage. After struggling till both were hot and flushed, each relaxed his strain with watchful caution, and Tom said:

“You’re a coward and a pup. I’ll tell my big brother on you, and he can thrash you with his little finger, and I’ll make him do it, too.”

“What do I care for your big brother? I’ve got a brother that’s bigger than he is—and what’s more, he can throw him over that fence, too.” [Both brothers were imaginary.]

“That’s a lie.”

“Your saying so don’t make it so.”

Tom drew a line in the dust with his big toe, and said:

“I dare you to step over that, and I’ll lick you till you can’t stand up. Anybody that’ll take a dare will steal sheep.”

The new boy stepped over promptly, and said:

“Now you said you’d do it, now let’s see you do it.”

“Don’t you crowd me now; you better look out.”

“Well, you said you’d do it—why don’t you do it?”

“By jingo! for two cents I will do it.”

The new boy took two broad coppers out of his pocket and held them out with derision. Tom struck them to the ground. In an instant both boys were rolling and tumbling in the dirt, gripped together like cats; and for the space of a minute they tugged and tore at each other’s hair and clothes, punched and scratched each other’s nose, and covered themselves with dust and glory. Presently the confusion took form, and through the fog of battle Tom appeared, seated astride the new boy, and pounding him with his fists. “Holler ’nuff!” said he.

The boy only struggled to free himself. He was crying—mainly from rage.

“Holler ’nuff!”—and the pounding went on.

At last the stranger got out a smothered “’Nuff!” and Tom let him up and said:

“Now that’ll learn you. Better look out who you’re fooling with next time.”

The new boy went off brushing the dust from his clothes, sobbing, snuffling, and occasionally looking back and shaking his head and threatening what he would do to Tom the “next time he caught him out.” To which Tom responded with jeers, and started off in high feather, and as soon as his back was turned the new boy snatched up a stone, threw it and hit him between the shoulders and then turned tail and ran like an antelope. Tom chased the traitor home, and thus found out where he lived. He then held a position at the gate for some time, daring the enemy to come outside, but the enemy only made faces at him through the window and declined. At last the enemy’s mother appeared, and called Tom a bad, vicious, vulgar child, and ordered him away. So he went away; but he said he “’lowed” to “lay” for that boy.

He got home pretty late that night, and when he climbed cautiously in at the window, he uncovered an ambuscade, in the person of his aunt; and when she saw the state his clothes were in her resolution to turn his Saturday holiday into captivity at hard labor became adamantine in its firmness.$kitap$, 1115) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 1, $kitap$Chapter II$kitap$, $kitap$Saturday morning was come, and all the summer world was bright and fresh, and brimming with life. There was a song in every heart; and if the heart was young the music issued at the lips. There was cheer in every face and a spring in every step. The locust-trees were in bloom and the fragrance of the blossoms filled the air. Cardiff Hill, beyond the village and above it, was green with vegetation and it lay just far enough away to seem a Delectable Land, dreamy, reposeful, and inviting.

Tom appeared on the sidewalk with a bucket of whitewash and a long-handled brush. He surveyed the fence, and all gladness left him and a deep melancholy settled down upon his spirit. Thirty yards of board fence nine feet high. Life to him seemed hollow, and existence but a burden. Sighing, he dipped his brush and passed it along the topmost plank; repeated the operation; did it again; compared the insignificant whitewashed streak with the far-reaching continent of unwhitewashed fence, and sat down on a tree-box discouraged. Jim came skipping out at the gate with a tin pail, and singing Buffalo Gals. Bringing water from the town pump had always been hateful work in Tom’s eyes, before, but now it did not strike him so. He remembered that there was company at the pump. White, mulatto, and negro boys and girls were always there waiting their turns, resting, trading playthings, quarrelling, fighting, skylarking. And he remembered that although the pump was only a hundred and fifty yards off, Jim never got back with a bucket of water under an hour—and even then somebody generally had to go after him. Tom said:

“Say, Jim, I’ll fetch the water if you’ll whitewash some.”

Jim shook his head and said:

“Can’t, Mars Tom. Ole missis, she tole me I got to go an’ git dis water an’ not stop foolin’ roun’ wid anybody. She say she spec’ Mars Tom gwine to ax me to whitewash, an’ so she tole me go ’long an’ ’tend to my own business—she ’lowed she’d ’tend to de whitewashin’.”

“Oh, never you mind what she said, Jim. That’s the way she always talks. Gimme the bucket—I won’t be gone only a a minute. She won’t ever know.”

“Oh, I dasn’t, Mars Tom. Ole missis she’d take an’ tar de head off’n me. ’Deed she would.”

“She! She never licks anybody—whacks ’em over the head with her thimble—and who cares for that, I’d like to know. She talks awful, but talk don’t hurt—anyways it don’t if she don’t cry. Jim, I’ll give you a marvel. I’ll give you a white alley!”

Jim began to waver.

“White alley, Jim! And it’s a bully taw.”

“My! Dat’s a mighty gay marvel, I tell you! But Mars Tom I’s powerful ’fraid ole missis—”

“And besides, if you will I’ll show you my sore toe.”

Jim was only human—this attraction was too much for him. He put down his pail, took the white alley, and bent over the toe with absorbing interest while the bandage was being unwound. In another moment he was flying down the street with his pail and a tingling rear, Tom was whitewashing with vigor, and Aunt Polly was retiring from the field with a slipper in her hand and triumph in her eye.

But Tom’s energy did not last. He began to think of the fun he had planned for this day, and his sorrows multiplied. Soon the free boys would come tripping along on all sorts of delicious expeditions, and they would make a world of fun of him for having to work—the very thought of it burnt him like fire. He got out his worldly wealth and examined it—bits of toys, marbles, and trash; enough to buy an exchange of work, maybe, but not half enough to buy so much as half an hour of pure freedom. So he returned his straitened means to his pocket, and gave up the idea of trying to buy the boys. At this dark and hopeless moment an inspiration burst upon him! Nothing less than a great, magnificent inspiration.

He took up his brush and went tranquilly to work. Ben Rogers hove in sight presently—the very boy, of all boys, whose ridicule he had been dreading. Ben’s gait was the hop-skip-and-jump—proof enough that his heart was light and his anticipations high. He was eating an apple, and giving a long, melodious whoop, at intervals, followed by a deep-toned ding-dong-dong, ding-dong-dong, for he was personating a steamboat. As he drew near, he slackened speed, took the middle of the street, leaned far over to starboard and rounded to ponderously and with laborious pomp and circumstance—for he was personating the Big Missouri, and considered himself to be drawing nine feet of water. He was boat and captain and engine-bells combined, so he had to imagine himself standing on his own hurricane-deck giving the orders and executing them:

“Stop her, sir! Ting-a-ling-ling!” The headway ran almost out, and he drew up slowly toward the sidewalk.

“Ship up to back! Ting-a-ling-ling!” His arms straightened and stiffened down his sides.

“Set her back on the stabboard! Ting-a-ling-ling! Chow! ch-chow-wow! Chow!” His right hand, mean-time, describing stately circles—for it was representing a forty-foot wheel.

“Let her go back on the labboard! Ting-a-ling-ling! Chow-ch-chow-chow!” The left hand began to describe circles.

“Stop the stabboard! Ting-a-ling-ling! Stop the labboard! Come ahead on the stabboard! Stop her! Let your outside turn over slow! Ting-a-ling-ling! Chow-ow-ow! Get out that head-line! lively now! Come—out with your spring-line—what’re you about there! Take a turn round that stump with the bight of it! Stand by that stage, now—let her go! Done with the engines, sir! Ting-a-ling-ling! SH’T! S’H’T! SH’T!” (trying the gauge-cocks).

Tom went on whitewashing—paid no attention to the steamboat. Ben stared a moment and then said: “Hi-Yi! You’re up a stump, ain’t you!”

No answer. Tom surveyed his last touch with the eye of an artist, then he gave his brush another gentle sweep and surveyed the result, as before. Ben ranged up alongside of him. Tom’s mouth watered for the apple, but he stuck to his work. Ben said:

“Hello, old chap, you got to work, hey?”

Tom wheeled suddenly and said:

“Why, it’s you, Ben! I warn’t noticing.”

“Say—I’m going in a-swimming, I am. Don’t you wish you could? But of course you’d druther work—wouldn’t you? Course you would!”

Tom contemplated the boy a bit, and said:

“What do you call work?”

“Why, ain’t that work?”

Tom resumed his whitewashing, and answered carelessly:

“Well, maybe it is, and maybe it ain’t. All I know, is, it suits Tom Sawyer.”

“Oh come, now, you don’t mean to let on that you like it?”

The brush continued to move.

“Like it? Well, I don’t see why I oughtn’t to like it. Does a boy get a chance to whitewash a fence every day?”

That put the thing in a new light. Ben stopped nibbling his apple. Tom swept his brush daintily back and forth—stepped back to note the effect—added a touch here and there—criticised the effect again—Ben watching every move and getting more and more interested, more and more absorbed. Presently he said:

“Say, Tom, let me whitewash a little.”

Tom considered, was about to consent; but he altered his mind:

“No—no—I reckon it wouldn’t hardly do, Ben. You see, Aunt Polly’s awful particular about this fence—right here on the street, you know—but if it was the back fence I wouldn’t mind and she wouldn’t. Yes, she’s awful particular about this fence; it’s got to be done very careful; I reckon there ain’t one boy in a thousand, maybe two thousand, that can do it the way it’s got to be done.”

“No—is that so? Oh come, now—lemme just try. Only just a little—I’d let you, if you was me, Tom.”

“Ben, I’d like to, honest injun; but Aunt Polly—well, Jim wanted to do it, but she wouldn’t let him; Sid wanted to do it, and she wouldn’t let Sid. Now don’t you see how I’m fixed? If you was to tackle this fence and anything was to happen to it—”

“Oh, shucks, I’ll be just as careful. Now lemme try. Say—I’ll give you the core of my apple.”

“Well, here—No, Ben, now don’t. I’m afeard—”

“I’ll give you all of it!”

Tom gave up the brush with reluctance in his face, but alacrity in his heart. And while the late steamer Big Missouri worked and sweated in the sun, the retired artist sat on a barrel in the shade close by, dangled his legs, munched his apple, and planned the slaughter of more innocents. There was no lack of material; boys happened along every little while; they came to jeer, but remained to whitewash. By the time Ben was fagged out, Tom had traded the next chance to Billy Fisher for a kite, in good repair; and when he played out, Johnny Miller bought in for a dead rat and a string to swing it with—and so on, and so on, hour after hour. And when the middle of the afternoon came, from being a poor poverty-stricken boy in the morning, Tom was literally rolling in wealth. He had besides the things before mentioned, twelve marbles, part of a jews-harp, a piece of blue bottle-glass to look through, a spool cannon, a key that wouldn’t unlock anything, a fragment of chalk, a glass stopper of a decanter, a tin soldier, a couple of tadpoles, six fire-crackers, a kitten with only one eye, a brass door-knob, a dog-collar—but no dog—the handle of a knife, four pieces of orange-peel, and a dilapidated old window sash.

He had had a nice, good, idle time all the while—plenty of company—and the fence had three coats of whitewash on it! If he hadn’t run out of whitewash he would have bankrupted every boy in the village.

Tom said to himself that it was not such a hollow world, after all. He had discovered a great law of human action, without knowing it—namely, that in order to make a man or a boy covet a thing, it is only necessary to make the thing difficult to attain. If he had been a great and wise philosopher, like the writer of this book, he would now have comprehended that Work consists of whatever a body is obliged to do, and that Play consists of whatever a body is not obliged to do. And this would help him to understand why constructing artificial flowers or performing on a tread-mill is work, while rolling ten-pins or climbing Mont Blanc is only amusement. There are wealthy gentlemen in England who drive four-horse passenger-coaches twenty or thirty miles on a daily line, in the summer, because the privilege costs them considerable money; but if they were offered wages for the service, that would turn it into work and then they would resign.

The boy mused awhile over the substantial change which had taken place in his worldly circumstances, and then wended toward headquarters to report.$kitap$, 907) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 2, $kitap$Chapter III$kitap$, $kitap$Tom presented himself before Aunt Polly, who was sitting by an open window in a pleasant rearward apartment, which was bedroom, breakfast-room, dining-room, and library, combined. The balmy summer air, the restful quiet, the odor of the flowers, and the drowsing murmur of the bees had had their effect, and she was nodding over her knitting—for she had no company but the cat, and it was asleep in her lap. Her spectacles were propped up on her gray head for safety. She had thought that of course Tom had deserted long ago, and she wondered at seeing him place himself in her power again in this intrepid way. He said: “Mayn’t I go and play now, aunt?”

“What, a’ready? How much have you done?”

“It’s all done, aunt.”

“Tom, don’t lie to me—I can’t bear it.”

“I ain’t, aunt; it is all done.”

Aunt Polly placed small trust in such evidence. She went out to see for herself; and she would have been content to find twenty per cent. of Tom’s statement true. When she found the entire fence white-washed, and not only whitewashed but elaborately coated and recoated, and even a streak added to the ground, her astonishment was almost unspeakable. She said:

“Well, I never! There’s no getting round it, you can work when you’re a mind to, Tom.” And then she diluted the compliment by adding, “But it’s powerful seldom you’re a mind to, I’m bound to say. Well, go ’long and play; but mind you get back some time in a week, or I’ll tan you.”

She was so overcome by the splendor of his achievement that she took him into the closet and selected a choice apple and delivered it to him, along with an improving lecture upon the added value and flavor a treat took to itself when it came without sin through virtuous effort. And while she closed with a happy Scriptural flourish, he “hooked” a doughnut.

Then he skipped out, and saw Sid just starting up the outside stairway that led to the back rooms on the second floor. Clods were handy and the air was full of them in a twinkling. They raged around Sid like a hail-storm; and before Aunt Polly could collect her surprised faculties and sally to the rescue, six or seven clods had taken personal effect, and Tom was over the fence and gone. There was a gate, but as a general thing he was too crowded for time to make use of it. His soul was at peace, now that he had settled with Sid for calling attention to his black thread and getting him into trouble.

Tom skirted the block, and came round into a muddy alley that led by the back of his aunt’s cow-stable. He presently got safely beyond the reach of capture and punishment, and hastened toward the public square of the village, where two “military” companies of boys had met for conflict, according to previous appointment. Tom was General of one of these armies, Joe Harper (a bosom friend) General of the other. These two great commanders did not condescend to fight in person—that being better suited to the still smaller fry—but sat together on an eminence and conducted the field operations by orders delivered through aides-de-camp. Tom’s army won a great victory, after a long and hard-fought battle. Then the dead were counted, prisoners exchanged, the terms of the next disagreement agreed upon, and the day for the necessary battle appointed; after which the armies fell into line and marched away, and Tom turned homeward alone.

As he was passing by the house where Jeff Thatcher lived, he saw a new girl in the garden—a lovely little blue-eyed creature with yellow hair plaited into two long-tails, white summer frock and embroidered pantalettes. The fresh-crowned hero fell without firing a shot. A certain Amy Lawrence vanished out of his heart and left not even a memory of herself behind. He had thought he loved her to distraction; he had regarded his passion as adoration; and behold it was only a poor little evanescent partiality. He had been months winning her; she had confessed hardly a week ago; he had been the happiest and the proudest boy in the world only seven short days, and here in one instant of time she had gone out of his heart like a casual stranger whose visit is done.

He worshipped this new angel with furtive eye, till he saw that she had discovered him; then he pretended he did not know she was present, and began to “show off” in all sorts of absurd boyish ways, in order to win her admiration. He kept up this grotesque foolishness for some time; but by-and-by, while he was in the midst of some dangerous gymnastic performances, he glanced aside and saw that the little girl was wending her way toward the house. Tom came up to the fence and leaned on it, grieving, and hoping she would tarry yet awhile longer. She halted a moment on the steps and then moved toward the door. Tom heaved a great sigh as she put her foot on the threshold. But his face lit up, right away, for she tossed a pansy over the fence a moment before she disappeared.

The boy ran around and stopped within a foot or two of the flower, and then shaded his eyes with his hand and began to look down street as if he had discovered something of interest going on in that direction. Presently he picked up a straw and began trying to balance it on his nose, with his head tilted far back; and as he moved from side to side, in his efforts, he edged nearer and nearer toward the pansy; finally his bare foot rested upon it, his pliant toes closed upon it, and he hopped away with the treasure and disappeared round the corner. But only for a minute—only while he could button the flower inside his jacket, next his heart—or next his stomach, possibly, for he was not much posted in anatomy, and not hypercritical, anyway.

He returned, now, and hung about the fence till nightfall, “showing off,” as before; but the girl never exhibited herself again, though Tom comforted himself a little with the hope that she had been near some window, meantime, and been aware of his attentions. Finally he strode home reluctantly, with his poor head full of visions.

All through supper his spirits were so high that his aunt wondered “what had got into the child.” He took a good scolding about clodding Sid, and did not seem to mind it in the least. He tried to steal sugar under his aunt’s very nose, and got his knuckles rapped for it. He said:

“Aunt, you don’t whack Sid when he takes it.”

“Well, Sid don’t torment a body the way you do. You’d be always into that sugar if I warn’t watching you.”

Presently she stepped into the kitchen, and Sid, happy in his immunity, reached for the sugar-bowl—a sort of glorying over Tom which was wellnigh unbearable. But Sid’s fingers slipped and the bowl dropped and broke. Tom was in ecstasies. In such ecstasies that he even controlled his tongue and was silent. He said to himself that he would not speak a word, even when his aunt came in, but would sit perfectly still till she asked who did the mischief; and then he would tell, and there would be nothing so good in the world as to see that pet model “catch it.” He was so brimful of exultation that he could hardly hold himself when the old lady came back and stood above the wreck discharging lightnings of wrath from over her spectacles. He said to himself, “Now it’s coming!” And the next instant he was sprawling on the floor! The potent palm was uplifted to strike again when Tom cried out:

“Hold on, now, what ’er you belting me for?—Sid broke it!”

Aunt Polly paused, perplexed, and Tom looked for healing pity. But when she got her tongue again, she only said:

“Umf! Well, you didn’t get a lick amiss, I reckon. You been into some other audacious mischief when I wasn’t around, like enough.”

Then her conscience reproached her, and she yearned to say something kind and loving; but she judged that this would be construed into a confession that she had been in the wrong, and discipline forbade that. So she kept silence, and went about her affairs with a troubled heart. Tom sulked in a corner and exalted his woes. He knew that in her heart his aunt was on her knees to him, and he was morosely gratified by the consciousness of it. He would hang out no signals, he would take notice of none. He knew that a yearning glance fell upon him, now and then, through a film of tears, but he refused recognition of it. He pictured himself lying sick unto death and his aunt bending over him beseeching one little forgiving word, but he would turn his face to the wall, and die with that word unsaid. Ah, how would she feel then? And he pictured himself brought home from the river, dead, with his curls all wet, and his sore heart at rest. How she would throw herself upon him, and how her tears would fall like rain, and her lips pray God to give her back her boy and she would never, never abuse him any more! But he would lie there cold and white and make no sign—a poor little sufferer, whose griefs were at an end. He so worked upon his feelings with the pathos of these dreams, that he had to keep swallowing, he was so like to choke; and his eyes swam in a blur of water, which overflowed when he winked, and ran down and trickled from the end of his nose. And such a luxury to him was this petting of his sorrows, that he could not bear to have any worldly cheeriness or any grating delight intrude upon it; it was too sacred for such contact; and so, presently, when his cousin Mary danced in, all alive with the joy of seeing home again after an age-long visit of one week to the country, he got up and moved in clouds and darkness out at one door as she brought song and sunshine in at the other.

He wandered far from the accustomed haunts of boys, and sought desolate places that were in harmony with his spirit. A log raft in the river invited him, and he seated himself on its outer edge and contemplated the dreary vastness of the stream, wishing, the while, that he could only be drowned, all at once and unconsciously, without undergoing the uncomfortable routine devised by nature. Then he thought of his flower. He got it out, rumpled and wilted, and it mightily increased his dismal felicity. He wondered if she would pity him if she knew? Would she cry, and wish that she had a right to put her arms around his neck and comfort him? Or would she turn coldly away like all the hollow world? This picture brought such an agony of pleasurable suffering that he worked it over and over again in his mind and set it up in new and varied lights, till he wore it threadbare. At last he rose up sighing and departed in the darkness.

About half-past nine or ten o’clock he came along the deserted street to where the Adored Unknown lived; he paused a moment; no sound fell upon his listening ear; a candle was casting a dull glow upon the curtain of a second-story window. Was the sacred presence there? He climbed the fence, threaded his stealthy way through the plants, till he stood under that window; he looked up at it long, and with emotion; then he laid him down on the ground under it, disposing himself upon his back, with his hands clasped upon his breast and holding his poor wilted flower. And thus he would die—out in the cold world, with no shelter over his homeless head, no friendly hand to wipe the death-damps from his brow, no loving face to bend pityingly over him when the great agony came. And thus she would see him when she looked out upon the glad morning, and oh! would she drop one little tear upon his poor, lifeless form, would she heave one little sigh to see a bright young life so rudely blighted, so untimely cut down?

The window went up, a maid-servant’s discordant voice profaned the holy calm, and a deluge of water drenched the prone martyr’s remains!

The strangling hero sprang up with a relieving snort. There was a whiz as of a missile in the air, mingled with the murmur of a curse, a sound as of shivering glass followed, and a small, vague form went over the fence and shot away in the gloom.

Not long after, as Tom, all undressed for bed, was surveying his drenched garments by the light of a tallow dip, Sid woke up; but if he had any dim idea of making any “references to allusions,” he thought better of it and held his peace, for there was danger in Tom’s eye.

Tom turned in without the added vexation of prayers, and Sid made mental note of the omission.$kitap$, 1065) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 3, $kitap$Chapter IV$kitap$, $kitap$The sun rose upon a tranquil world, and beamed down upon the peaceful village like a benediction. Breakfast over, Aunt Polly had family worship: it began with a prayer built from the ground up of solid courses of Scriptural quotations, welded together with a thin mortar of originality; and from the summit of this she delivered a grim chapter of the Mosaic Law, as from Sinai.

Then Tom girded up his loins, so to speak, and went to work to “get his verses.” Sid had learned his lesson days before. Tom bent all his energies to the memorizing of five verses, and he chose part of the Sermon on the Mount, because he could find no verses that were shorter. At the end of half an hour Tom had a vague general idea of his lesson, but no more, for his mind was traversing the whole field of human thought, and his hands were busy with distracting recreations. Mary took his book to hear him recite, and he tried to find his way through the fog:

“Blessed are the—a—a—”

“Poor”—

“Yes—poor; blessed are the poor—a—a—”

“In spirit—”

“In spirit; blessed are the poor in spirit, for they—they—”

“Theirs—”

“For theirs. Blessed are the poor in spirit, for theirs is the kingdom of heaven. Blessed are they that mourn, for they—they—”

“Sh—”

“For they—a—”

“S, H, A—”

“For they S, H—Oh, I don’t know what it is!”

“Shall!”

“Oh, shall! for they shall—for they shall—a—a—shall mourn—a—a—blessed are they that shall—they that—a—they that shall mourn, for they shall—a—shall what? Why don’t you tell me, Mary?—what do you want to be so mean for?”

“Oh, Tom, you poor thick-headed thing, I’m not teasing you. I wouldn’t do that. You must go and learn it again. Don’t you be discouraged, Tom, you’ll manage it—and if you do, I’ll give you something ever so nice. There, now, that’s a good boy.”

“All right! What is it, Mary, tell me what it is.”

“Never you mind, Tom. You know if I say it’s nice, it is nice.”

“You bet you that’s so, Mary. All right, I’ll tackle it again.”

And he did “tackle it again”—and under the double pressure of curiosity and prospective gain he did it with such spirit that he accomplished a shining success. Mary gave him a brand-new “Barlow” knife worth twelve and a half cents; and the convulsion of delight that swept his system shook him to his foundations. True, the knife would not cut anything, but it was a “sure-enough” Barlow, and there was inconceivable grandeur in that—though where the Western boys ever got the idea that such a weapon could possibly be counterfeited to its injury is an imposing mystery and will always remain so, perhaps. Tom contrived to scarify the cupboard with it, and was arranging to begin on the bureau, when he was called off to dress for Sunday-school.

Mary gave him a tin basin of water and a piece of soap, and he went outside the door and set the basin on a little bench there; then he dipped the soap in the water and laid it down; turned up his sleeves; poured out the water on the ground, gently, and then entered the kitchen and began to wipe his face diligently on the towel behind the door. But Mary removed the towel and said:

“Now ain’t you ashamed, Tom. You mustn’t be so bad. Water won’t hurt you.”

Tom was a trifle disconcerted. The basin was refilled, and this time he stood over it a little while, gathering resolution; took in a big breath and began. When he entered the kitchen presently, with both eyes shut and groping for the towel with his hands, an honorable testimony of suds and water was dripping from his face. But when he emerged from the towel, he was not yet satisfactory, for the clean territory stopped short at his chin and his jaws, like a mask; below and beyond this line there was a dark expanse of unirrigated soil that spread downward in front and backward around his neck. Mary took him in hand, and when she was done with him he was a man and a brother, without distinction of color, and his saturated hair was neatly brushed, and its short curls wrought into a dainty and symmetrical general effect. [He privately smoothed out the curls, with labor and difficulty, and plastered his hair close down to his head; for he held curls to be effeminate, and his own filled his life with bitterness.] Then Mary got out a suit of his clothing that had been used only on Sundays during two years—they were simply called his “other clothes”—and so by that we know the size of his wardrobe. The girl “put him to rights” after he had dressed himself; she buttoned his neat roundabout up to his chin, turned his vast shirt collar down over his shoulders, brushed him off and crowned him with his speckled straw hat. He now looked exceedingly improved and uncomfortable. He was fully as uncomfortable as he looked; for there was a restraint about whole clothes and cleanliness that galled him. He hoped that Mary would forget his shoes, but the hope was blighted; she coated them thoroughly with tallow, as was the custom, and brought them out. He lost his temper and said he was always being made to do everything he didn’t want to do. But Mary said, persuasively:

“Please, Tom—that’s a good boy.”

So he got into the shoes snarling. Mary was soon ready, and the three children set out for Sunday-school—a place that Tom hated with his whole heart; but Sid and Mary were fond of it.

Sabbath-school hours were from nine to half-past ten; and then church service. Two of the children always remained for the sermon voluntarily, and the other always remained too—for stronger reasons. The church’s high-backed, uncushioned pews would seat about three hundred persons; the edifice was but a small, plain affair, with a sort of pine board tree-box on top of it for a steeple. At the door Tom dropped back a step and accosted a Sunday-dressed comrade:

“Say, Billy, got a yaller ticket?”

“Yes.”

“What’ll you take for her?”

“What’ll you give?”

“Piece of lickrish and a fish-hook.”

“Less see ’em.”

Tom exhibited. They were satisfactory, and the property changed hands. Then Tom traded a couple of white alleys for three red tickets, and some small trifle or other for a couple of blue ones. He waylaid other boys as they came, and went on buying tickets of various colors ten or fifteen minutes longer. He entered the church, now, with a swarm of clean and noisy boys and girls, proceeded to his seat and started a quarrel with the first boy that came handy. The teacher, a grave, elderly man, interfered; then turned his back a moment and Tom pulled a boy’s hair in the next bench, and was absorbed in his book when the boy turned around; stuck a pin in another boy, presently, in order to hear him say “Ouch!” and got a new reprimand from his teacher. Tom’s whole class were of a pattern—restless, noisy, and troublesome. When they came to recite their lessons, not one of them knew his verses perfectly, but had to be prompted all along. However, they worried through, and each got his reward—in small blue tickets, each with a passage of Scripture on it; each blue ticket was pay for two verses of the recitation. Ten blue tickets equalled a red one, and could be exchanged for it; ten red tickets equalled a yellow one; for ten yellow tickets the superintendent gave a very plainly bound Bible (worth forty cents in those easy times) to the pupil. How many of my readers would have the industry and application to memorize two thousand verses, even for a Doré Bible? And yet Mary had acquired two Bibles in this way—it was the patient work of two years—and a boy of German parentage had won four or five. He once recited three thousand verses without stopping; but the strain upon his mental faculties was too great, and he was little better than an idiot from that day forth—a grievous misfortune for the school, for on great occasions, before company, the superintendent (as Tom expressed it) had always made this boy come out and “spread himself.” Only the older pupils managed to keep their tickets and stick to their tedious work long enough to get a Bible, and so the delivery of one of these prizes was a rare and noteworthy circumstance; the successful pupil was so great and conspicuous for that day that on the spot every scholar’s heart was fired with a fresh ambition that often lasted a couple of weeks. It is possible that Tom’s mental stomach had never really hungered for one of those prizes, but unquestionably his entire being had for many a day longed for the glory and the eclat that came with it.

In due course the superintendent stood up in front of the pulpit, with a closed hymn-book in his hand and his forefinger inserted between its leaves, and commanded attention. When a Sunday-school superintendent makes his customary little speech, a hymn-book in the hand is as necessary as is the inevitable sheet of music in the hand of a singer who stands forward on the platform and sings a solo at a concert—though why, is a mystery: for neither the hymn-book nor the sheet of music is ever referred to by the sufferer. This superintendent was a slim creature of thirty-five, with a sandy goatee and short sandy hair; he wore a stiff standing-collar whose upper edge almost reached his ears and whose sharp points curved forward abreast the corners of his mouth—a fence that compelled a straight lookout ahead, and a turning of the whole body when a side view was required; his chin was propped on a spreading cravat which was as broad and as long as a bank-note, and had fringed ends; his boot toes were turned sharply up, in the fashion of the day, like sleigh-runners—an effect patiently and laboriously produced by the young men by sitting with their toes pressed against a wall for hours together. Mr. Walters was very earnest of mien, and very sincere and honest at heart; and he held sacred things and places in such reverence, and so separated them from worldly matters, that unconsciously to himself his Sunday-school voice had acquired a peculiar intonation which was wholly absent on week-days. He began after this fashion:

“Now, children, I want you all to sit up just as straight and pretty as you can and give me all your attention for a minute or two. There—that is it. That is the way good little boys and girls should do. I see one little girl who is looking out of the window—I am afraid she thinks I am out there somewhere—perhaps up in one of the trees making a speech to the little birds. [Applausive titter.] I want to tell you how good it makes me feel to see so many bright, clean little faces assembled in a place like this, learning to do right and be good.” And so forth and so on. It is not necessary to set down the rest of the oration. It was of a pattern which does not vary, and so it is familiar to us all.

The latter third of the speech was marred by the resumption of fights and other recreations among certain of the bad boys, and by fidgetings and whisperings that extended far and wide, washing even to the bases of isolated and incorruptible rocks like Sid and Mary. But now every sound ceased suddenly, with the subsidence of Mr. Walters’ voice, and the conclusion of the speech was received with a burst of silent gratitude.

A good part of the whispering had been occasioned by an event which was more or less rare—the entrance of visitors: lawyer Thatcher, accompanied by a very feeble and aged man; a fine, portly, middle-aged gentleman with iron-gray hair; and a dignified lady who was doubtless the latter’s wife. The lady was leading a child. Tom had been restless and full of chafings and repinings; conscience-smitten, too—he could not meet Amy Lawrence’s eye, he could not brook her loving gaze. But when he saw this small newcomer his soul was all ablaze with bliss in a moment. The next moment he was “showing off” with all his might—cuffing boys, pulling hair, making faces—in a word, using every art that seemed likely to fascinate a girl and win her applause. His exaltation had but one alloy—the memory of his humiliation in this angel’s garden—and that record in sand was fast washing out, under the waves of happiness that were sweeping over it now.

The visitors were given the highest seat of honor, and as soon as Mr. Walters’ speech was finished, he introduced them to the school. The middle-aged man turned out to be a prodigious personage—no less a one than the county judge—altogether the most august creation these children had ever looked upon—and they wondered what kind of material he was made of—and they half wanted to hear him roar, and were half afraid he might, too. He was from Constantinople, twelve miles away—so he had travelled, and seen the world—these very eyes had looked upon the county court-house—which was said to have a tin roof. The awe which these reflections inspired was attested by the impressive silence and the ranks of staring eyes. This was the great Judge Thatcher, brother of their own lawyer. Jeff Thatcher immediately went forward, to be familiar with the great man and be envied by the school. It would have been music to his soul to hear the whisperings:

“Look at him, Jim! He’s a going up there. Say—look! he’s a going to shake hands with him—he is shaking hands with him! By jings, don’t you wish you was Jeff?”

Mr. Walters fell to “showing off,” with all sorts of official bustlings and activities, giving orders, delivering judgments, discharging directions here, there, everywhere that he could find a target. The librarian “showed off”—running hither and thither with his arms full of books and making a deal of the splutter and fuss that insect authority delights in. The young lady teachers “showed off”—bending sweetly over pupils that were lately being boxed, lifting pretty warning fingers at bad little boys and patting good ones lovingly. The young gentlemen teachers “showed off” with small scoldings and other little displays of authority and fine attention to discipline—and most of the teachers, of both sexes, found business up at the library, by the pulpit; and it was business that frequently had to be done over again two or three times (with much seeming vexation). The little girls “showed off” in various ways, and the little boys “showed off” with such diligence that the air was thick with paper wads and the murmur of scufflings. And above it all the great man sat and beamed a majestic judicial smile upon all the house, and warmed himself in the sun of his own grandeur—for he was “showing off,” too.

There was only one thing wanting to make Mr. Walters’ ecstasy complete, and that was a chance to deliver a Bible-prize and exhibit a prodigy. Several pupils had a few yellow tickets, but none had enough—he had been around among the star pupils inquiring. He would have given worlds, now, to have that German lad back again with a sound mind.

And now at this moment, when hope was dead, Tom Sawyer came forward with nine yellow tickets, nine red tickets, and ten blue ones, and demanded a Bible. This was a thunderbolt out of a clear sky. Walters was not expecting an application from this source for the next ten years. But there was no getting around it—here were the certified checks, and they were good for their face. Tom was therefore elevated to a place with the Judge and the other elect, and the great news was announced from headquarters. It was the most stunning surprise of the decade, and so profound was the sensation that it lifted the new hero up to the judicial one’s altitude, and the school had two marvels to gaze upon in place of one. The boys were all eaten up with envy—but those that suffered the bitterest pangs were those who perceived too late that they themselves had contributed to this hated splendor by trading tickets to Tom for the wealth he had amassed in selling whitewashing privileges. These despised themselves, as being the dupes of a wily fraud, a guileful snake in the grass.

The prize was delivered to Tom with as much effusion as the superintendent could pump up under the circumstances; but it lacked somewhat of the true gush, for the poor fellow’s instinct taught him that there was a mystery here that could not well bear the light, perhaps; it was simply preposterous that this boy had warehoused two thousand sheaves of Scriptural wisdom on his premises—a dozen would strain his capacity, without a doubt.

Amy Lawrence was proud and glad, and she tried to make Tom see it in her face—but he wouldn’t look. She wondered; then she was just a grain troubled; next a dim suspicion came and went—came again; she watched; a furtive glance told her worlds—and then her heart broke, and she was jealous, and angry, and the tears came and she hated everybody. Tom most of all (she thought).

Tom was introduced to the Judge; but his tongue was tied, his breath would hardly come, his heart quaked—partly because of the awful greatness of the man, but mainly because he was her parent. He would have liked to fall down and worship him, if it were in the dark. The Judge put his hand on Tom’s head and called him a fine little man, and asked him what his name was. The boy stammered, gasped, and got it out:

“Tom.”

“Oh, no, not Tom—it is—”

“Thomas.”

“Ah, that’s it. I thought there was more to it, maybe. That’s very well. But you’ve another one I daresay, and you’ll tell it to me, won’t you?”

“Tell the gentleman your other name, Thomas,” said Walters, “and say sir. You mustn’t forget your manners.”

“Thomas Sawyer—sir.”

“That’s it! That’s a good boy. Fine boy. Fine, manly little fellow. Two thousand verses is a great many—very, very great many. And you never can be sorry for the trouble you took to learn them; for knowledge is worth more than anything there is in the world; it’s what makes great men and good men; you’ll be a great man and a good man yourself, some day, Thomas, and then you’ll look back and say, It’s all owing to the precious Sunday-school privileges of my boyhood—it’s all owing to my dear teachers that taught me to learn—it’s all owing to the good superintendent, who encouraged me, and watched over me, and gave me a beautiful Bible—a splendid elegant Bible—to keep and have it all for my own, always—it’s all owing to right bringing up! That is what you will say, Thomas—and you wouldn’t take any money for those two thousand verses—no indeed you wouldn’t. And now you wouldn’t mind telling me and this lady some of the things you’ve learned—no, I know you wouldn’t—for we are proud of little boys that learn. Now, no doubt you know the names of all the twelve disciples. Won’t you tell us the names of the first two that were appointed?”

Tom was tugging at a button-hole and looking sheepish. He blushed, now, and his eyes fell. Mr. Walters’ heart sank within him. He said to himself, it is not possible that the boy can answer the simplest question—why did the Judge ask him? Yet he felt obliged to speak up and say:

“Answer the gentleman, Thomas—don’t be afraid.”

Tom still hung fire.

“Now I know you’ll tell me,” said the lady. “The names of the first two disciples were—”

“David and Goliah!”

Let us draw the curtain of charity over the rest of the scene.$kitap$, 1652) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 4, $kitap$Chapter V$kitap$, $kitap$About half-past ten the cracked bell of the small church began to ring, and presently the people began to gather for the morning sermon. The Sunday-school children distributed themselves about the house and occupied pews with their parents, so as to be under supervision. Aunt Polly came, and Tom and Sid and Mary sat with her—Tom being placed next the aisle, in order that he might be as far away from the open window and the seductive outside summer scenes as possible. The crowd filed up the aisles: the aged and needy postmaster, who had seen better days; the mayor and his wife—for they had a mayor there, among other unnecessaries; the justice of the peace; the widow Douglas, fair, smart, and forty, a generous, good-hearted soul and well-to-do, her hill mansion the only palace in the town, and the most hospitable and much the most lavish in the matter of festivities that St. Petersburg could boast; the bent and venerable Major and Mrs. Ward; lawyer Riverson, the new notable from a distance; next the belle of the village, followed by a troop of lawn-clad and ribbon-decked young heart-breakers; then all the young clerks in town in a body—for they had stood in the vestibule sucking their cane-heads, a circling wall of oiled and simpering admirers, till the last girl had run their gantlet; and last of all came the Model Boy, Willie Mufferson, taking as heedful care of his mother as if she were cut glass. He always brought his mother to church, and was the pride of all the matrons. The boys all hated him, he was so good. And besides, he had been “thrown up to them” so much. His white handkerchief was hanging out of his pocket behind, as usual on Sundays—accidentally. Tom had no handkerchief, and he looked upon boys who had as snobs.

The congregation being fully assembled, now, the bell rang once more, to warn laggards and stragglers, and then a solemn hush fell upon the church which was only broken by the tittering and whispering of the choir in the gallery. The choir always tittered and whispered all through service. There was once a church choir that was not ill-bred, but I have forgotten where it was, now. It was a great many years ago, and I can scarcely remember anything about it, but I think it was in some foreign country.

The minister gave out the hymn, and read it through with a relish, in a peculiar style which was much admired in that part of the country. His voice began on a medium key and climbed steadily up till it reached a certain point, where it bore with strong emphasis upon the topmost word and then plunged down as if from a spring-board:

Shall I be car-ri-ed toe the skies, on flow’ry beds
of ease,

Whilst others fight to win the prize, and sail thro’ blood
-y seas?

He was regarded as a wonderful reader. At church “sociables” he was always called upon to read poetry; and when he was through, the ladies would lift up their hands and let them fall helplessly in their laps, and “wall” their eyes, and shake their heads, as much as to say, “Words cannot express it; it is too beautiful, TOO beautiful for this mortal earth.”

After the hymn had been sung, the Rev. Mr. Sprague turned himself into a bulletin-board, and read off “notices” of meetings and societies and things till it seemed that the list would stretch out to the crack of doom—a queer custom which is still kept up in America, even in cities, away here in this age of abundant newspapers. Often, the less there is to justify a traditional custom, the harder it is to get rid of it.

And now the minister prayed. A good, generous prayer it was, and went into details: it pleaded for the church, and the little children of the church; for the other churches of the village; for the village itself; for the county; for the State; for the State officers; for the United States; for the churches of the United States; for Congress; for the President; for the officers of the Government; for poor sailors, tossed by stormy seas; for the oppressed millions groaning under the heel of European monarchies and Oriental despotisms; for such as have the light and the good tidings, and yet have not eyes to see nor ears to hear withal; for the heathen in the far islands of the sea; and closed with a supplication that the words he was about to speak might find grace and favor, and be as seed sown in fertile ground, yielding in time a grateful harvest of good. Amen.

There was a rustling of dresses, and the standing congregation sat down. The boy whose history this book relates did not enjoy the prayer, he only endured it—if he even did that much. He was restive all through it; he kept tally of the details of the prayer, unconsciously—for he was not listening, but he knew the ground of old, and the clergyman’s regular route over it—and when a little trifle of new matter was interlarded, his ear detected it and his whole nature resented it; he considered additions unfair, and scoundrelly. In the midst of the prayer a fly had lit on the back of the pew in front of him and tortured his spirit by calmly rubbing its hands together, embracing its head with its arms, and polishing it so vigorously that it seemed to almost part company with the body, and the slender thread of a neck was exposed to view; scraping its wings with its hind legs and smoothing them to its body as if they had been coat-tails; going through its whole toilet as tranquilly as if it knew it was perfectly safe. As indeed it was; for as sorely as Tom’s hands itched to grab for it they did not dare—he believed his soul would be instantly destroyed if he did such a thing while the prayer was going on. But with the closing sentence his hand began to curve and steal forward; and the instant the “Amen” was out the fly was a prisoner of war. His aunt detected the act and made him let it go.

The minister gave out his text and droned along monotonously through an argument that was so prosy that many a head by and by began to nod—and yet it was an argument that dealt in limitless fire and brimstone and thinned the predestined elect down to a company so small as to be hardly worth the saving. Tom counted the pages of the sermon; after church he always knew how many pages there had been, but he seldom knew anything else about the discourse. However, this time he was really interested for a little while. The minister made a grand and moving picture of the assembling together of the world’s hosts at the millennium when the lion and the lamb should lie down together and a little child should lead them. But the pathos, the lesson, the moral of the great spectacle were lost upon the boy; he only thought of the conspicuousness of the principal character before the on-looking nations; his face lit with the thought, and he said to himself that he wished he could be that child, if it was a tame lion.

Now he lapsed into suffering again, as the dry argument was resumed. Presently he bethought him of a treasure he had and got it out. It was a large black beetle with formidable jaws—a “pinchbug,” he called it. It was in a percussion-cap box. The first thing the beetle did was to take him by the finger. A natural fillip followed, the beetle went floundering into the aisle and lit on its back, and the hurt finger went into the boy’s mouth. The beetle lay there working its helpless legs, unable to turn over. Tom eyed it, and longed for it; but it was safe out of his reach. Other people uninterested in the sermon found relief in the beetle, and they eyed it too. Presently a vagrant poodle dog came idling along, sad at heart, lazy with the summer softness and the quiet, weary of captivity, sighing for change. He spied the beetle; the drooping tail lifted and wagged. He surveyed the prize; walked around it; smelt at it from a safe distance; walked around it again; grew bolder, and took a closer smell; then lifted his lip and made a gingerly snatch at it, just missing it; made another, and another; began to enjoy the diversion; subsided to his stomach with the beetle between his paws, and continued his experiments; grew weary at last, and then indifferent and absent-minded. His head nodded, and little by little his chin descended and touched the enemy, who seized it. There was a sharp yelp, a flirt of the poodle’s head, and the beetle fell a couple of yards away, and lit on its back once more. The neighboring spectators shook with a gentle inward joy, several faces went behind fans and hand-kerchiefs, and Tom was entirely happy. The dog looked foolish, and probably felt so; but there was resentment in his heart, too, and a craving for revenge. So he went to the beetle and began a wary attack on it again; jumping at it from every point of a circle, lighting with his fore-paws within an inch of the creature, making even closer snatches at it with his teeth, and jerking his head till his ears flapped again. But he grew tired once more, after a while; tried to amuse himself with a fly but found no relief; followed an ant around, with his nose close to the floor, and quickly wearied of that; yawned, sighed, forgot the beetle entirely, and sat down on it. Then there was a wild yelp of agony and the poodle went sailing up the aisle; the yelps continued, and so did the dog; he crossed the house in front of the altar; he flew down the other aisle; he crossed before the doors; he clamored up the home-stretch; his anguish grew with his progress, till presently he was but a woolly comet moving in its orbit with the gleam and the speed of light. At last the frantic sufferer sheered from its course, and sprang into its master’s lap; he flung it out of the window, and the voice of distress quickly thinned away and died in the distance.

By this time the whole church was red-faced and suffocating with suppressed laughter, and the sermon had come to a dead standstill. The discourse was resumed presently, but it went lame and halting, all possibility of impressiveness being at an end; for even the gravest sentiments were constantly being received with a smothered burst of unholy mirth, under cover of some remote pew-back, as if the poor parson had said a rarely facetious thing. It was a genuine relief to the whole congregation when the ordeal was over and the benediction pronounced.

Tom Sawyer went home quite cheerful, thinking to himself that there was some satisfaction about divine service when there was a bit of variety in it. He had but one marring thought; he was willing that the dog should play with his pinchbug, but he did not think it was upright in him to carry it off.$kitap$, 916) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 5, $kitap$Chapter VI$kitap$, $kitap$Monday morning found Tom Sawyer miserable. Monday morning always found him so—because it began another week’s slow suffering in school. He generally began that day with wishing he had had no intervening holiday, it made the going into captivity and fetters again so much more odious.

Tom lay thinking. Presently it occurred to him that he wished he was sick; then he could stay home from school. Here was a vague possibility. He canvassed his system. No ailment was found, and he investigated again. This time he thought he could detect colicky symptoms, and he began to encourage them with considerable hope. But they soon grew feeble, and presently died wholly away. He reflected further. Suddenly he discovered something. One of his upper front teeth was loose. This was lucky; he was about to begin to groan, as a “starter,” as he called it, when it occurred to him that if he came into court with that argument, his aunt would pull it out, and that would hurt. So he thought he would hold the tooth in reserve for the present, and seek further. Nothing offered for some little time, and then he remembered hearing the doctor tell about a certain thing that laid up a patient for two or three weeks and threatened to make him lose a finger. So the boy eagerly drew his sore toe from under the sheet and held it up for inspection. But now he did not know the necessary symptoms. However, it seemed well worth while to chance it, so he fell to groaning with considerable spirit.

But Sid slept on unconscious.

Tom groaned louder, and fancied that he began to feel pain in the toe.

No result from Sid.

Tom was panting with his exertions by this time. He took a rest and then swelled himself up and fetched a succession of admirable groans.

Sid snored on.

Tom was aggravated. He said, “Sid, Sid!” and shook him. This course worked well, and Tom began to groan again. Sid yawned, stretched, then brought himself up on his elbow with a snort, and began to stare at Tom. Tom went on groaning. Sid said:

“Tom! Say, Tom!” [No response.] “Here, Tom! TOM! What is the matter, Tom?” And he shook him and looked in his face anxiously.

Tom moaned out:

“Oh, don’t, Sid. Don’t joggle me.”

“Why, what’s the matter, Tom? I must call auntie.”

“No—never mind. It’ll be over by and by, maybe. Don’t call anybody.”

“But I must! Don’t groan so, Tom, it’s awful. How long you been this way?”

“Hours. Ouch! Oh, don’t stir so, Sid, you’ll kill me.”

“Tom, why didn’t you wake me sooner? Oh, Tom, don’t! It makes my flesh crawl to hear you. Tom, what is the matter?”

“I forgive you everything, Sid. [Groan.] Everything you’ve ever done to me. When I’m gone—”

“Oh, Tom, you ain’t dying, are you? Don’t, Tom—oh, don’t. Maybe—”

“I forgive everybody, Sid. [Groan.] Tell ’em so, Sid. And Sid, you give my window-sash and my cat with one eye to that new girl that’s come to town, and tell her—”

But Sid had snatched his clothes and gone. Tom was suffering in reality, now, so handsomely was his imagination working, and so his groans had gathered quite a genuine tone.

Sid flew downstairs and said:

“Oh, Aunt Polly, come! Tom’s dying!”

“Dying!”

“Yes’m. Don’t wait—come quick!”

“Rubbage! I don’t believe it!”

But she fled upstairs, nevertheless, with Sid and Mary at her heels. And her face grew white, too, and her lip trembled. When she reached the bedside she gasped out:

“You, Tom! Tom, what’s the matter with you?”

“Oh, auntie, I’m—”

“What’s the matter with you—what is the matter with you, child?”

“Oh, auntie, my sore toe’s mortified!”

The old lady sank down into a chair and laughed a little, then cried a little, then did both together. This restored her and she said:

“Tom, what a turn you did give me. Now you shut up that nonsense and climb out of this.”

The groans ceased and the pain vanished from the toe. The boy felt a little foolish, and he said:

“Aunt Polly, it seemed mortified, and it hurt so I never minded my tooth at all.”

“Your tooth, indeed! What’s the matter with your tooth?”

“One of them’s loose, and it aches perfectly awful.”

“There, there, now, don’t begin that groaning again. Open your mouth. Well—your tooth is loose, but you’re not going to die about that. Mary, get me a silk thread, and a chunk of fire out of the kitchen.”

Tom said:

“Oh, please, auntie, don’t pull it out. It don’t hurt any more. I wish I may never stir if it does. Please don’t, auntie. I don’t want to stay home from school.”

“Oh, you don’t, don’t you? So all this row was because you thought you’d get to stay home from school and go a-fishing? Tom, Tom, I love you so, and you seem to try every way you can to break my old heart with your outrageousness.” By this time the dental instruments were ready. The old lady made one end of the silk thread fast to Tom’s tooth with a loop and tied the other to the bedpost. Then she seized the chunk of fire and suddenly thrust it almost into the boy’s face. The tooth hung dangling by the bedpost, now.

But all trials bring their compensations. As Tom wended to school after breakfast, he was the envy of every boy he met because the gap in his upper row of teeth enabled him to expectorate in a new and admirable way. He gathered quite a following of lads interested in the exhibition; and one that had cut his finger and had been a centre of fascination and homage up to this time, now found himself suddenly without an adherent, and shorn of his glory. His heart was heavy, and he said with a disdain which he did not feel that it wasn’t anything to spit like Tom Sawyer; but another boy said, “Sour grapes!” and he wandered away a dismantled hero.

Shortly Tom came upon the juvenile pariah of the village, Huckleberry Finn, son of the town drunkard. Huckleberry was cordially hated and dreaded by all the mothers of the town, because he was idle and lawless and vulgar and bad—and because all their children admired him so, and delighted in his forbidden society, and wished they dared to be like him. Tom was like the rest of the respectable boys, in that he envied Huckleberry his gaudy outcast condition, and was under strict orders not to play with him. So he played with him every time he got a chance. Huckleberry was always dressed in the cast-off clothes of full-grown men, and they were in perennial bloom and fluttering with rags. His hat was a vast ruin with a wide crescent lopped out of its brim; his coat, when he wore one, hung nearly to his heels and had the rearward buttons far down the back; but one suspender supported his trousers; the seat of the trousers bagged low and contained nothing, the fringed legs dragged in the dirt when not rolled up.

Huckleberry came and went, at his own free will. He slept on doorsteps in fine weather and in empty hogsheads in wet; he did not have to go to school or to church, or call any being master or obey anybody; he could go fishing or swimming when and where he chose, and stay as long as it suited him; nobody forbade him to fight; he could sit up as late as he pleased; he was always the first boy that went barefoot in the spring and the last to resume leather in the fall; he never had to wash, nor put on clean clothes; he could swear wonderfully. In a word, everything that goes to make life precious that boy had. So thought every harassed, hampered, respectable boy in St. Petersburg.

Tom hailed the romantic outcast:

“Hello, Huckleberry!”

“Hello yourself, and see how you like it.”

“What’s that you got?”

“Dead cat.”

“Lemme see him, Huck. My, he’s pretty stiff. Where’d you get him?”

“Bought him off’n a boy.”

“What did you give?”

“I give a blue ticket and a bladder that I got at the slaughter-house.”

“Where’d you get the blue ticket?”

“Bought it off’n Ben Rogers two weeks ago for a hoop-stick.”

“Say—what is dead cats good for, Huck?”

“Good for? Cure warts with.”

“No! Is that so? I know something that’s better.”

“I bet you don’t. What is it?”

“Why, spunk-water.”

“Spunk-water! I wouldn’t give a dern for spunk-water.”

“You wouldn’t, wouldn’t you? D’you ever try it?”

“No, I hain’t. But Bob Tanner did.”

“Who told you so!”

“Why, he told Jeff Thatcher, and Jeff told Johnny Baker, and Johnny told Jim Hollis, and Jim told Ben Rogers, and Ben told a nigger, and the nigger told me. There now!”

“Well, what of it? They’ll all lie. Leastways all but the nigger. I don’t know him. But I never see a nigger that wouldn’t lie. Shucks! Now you tell me how Bob Tanner done it, Huck.”

“Why, he took and dipped his hand in a rotten stump where the rain-water was.”

“In the daytime?”

“Certainly.”

“With his face to the stump?”

“Yes. Least I reckon so.”

“Did he say anything?”

“I don’t reckon he did. I don’t know.”

“Aha! Talk about trying to cure warts with spunk-water such a blame fool way as that! Why, that ain’t a-going to do any good. You got to go all by yourself, to the middle of the woods, where you know there’s a spunk-water stump, and just as it’s midnight you back up against the stump and jam your hand in and say:

‘Barley-corn, barley-corn, injun-meal shorts,
Spunk-water, spunk-water, swaller these warts,’

and then walk away quick, eleven steps, with your eyes shut, and then turn around three times and walk home without speaking to anybody. Because if you speak the charm’s busted.”

“Well, that sounds like a good way; but that ain’t the way Bob Tanner done.”

“No, sir, you can bet he didn’t, becuz he’s the wartiest boy in this town; and he wouldn’t have a wart on him if he’d knowed how to work spunk-water. I’ve took off thousands of warts off of my hands that way, Huck. I play with frogs so much that I’ve always got considerable many warts. Sometimes I take ’em off with a bean.”

“Yes, bean’s good. I’ve done that.”

“Have you? What’s your way?”

“You take and split the bean, and cut the wart so as to get some blood, and then you put the blood on one piece of the bean and take and dig a hole and bury it ’bout midnight at the crossroads in the dark of the moon, and then you burn up the rest of the bean. You see that piece that’s got the blood on it will keep drawing and drawing, trying to fetch the other piece to it, and so that helps the blood to draw the wart, and pretty soon off she comes.”

“Yes, that’s it, Huck—that’s it; though when you’re burying it if you say ‘Down bean; off wart; come no more to bother me!’ it’s better. That’s the way Joe Harper does, and he’s been nearly to Coonville and most everywheres. But say—how do you cure ’em with dead cats?”

“Why, you take your cat and go and get in the grave-yard ’long about midnight when somebody that was wicked has been buried; and when it’s midnight a devil will come, or maybe two or three, but you can’t see ’em, you can only hear something like the wind, or maybe hear ’em talk; and when they’re taking that feller away, you heave your cat after ’em and say, ‘Devil follow corpse, cat follow devil, warts follow cat, I’m done with ye!’ That’ll fetch any wart.”

“Sounds right. D’you ever try it, Huck?”

“No, but old Mother Hopkins told me.”

“Well, I reckon it’s so, then. Becuz they say she’s a witch.”

“Say! Why, Tom, I know she is. She witched pap. Pap says so his own self. He come along one day, and he see she was a-witching him, so he took up a rock, and if she hadn’t dodged, he’d a got her. Well, that very night he rolled off’n a shed wher’ he was a layin drunk, and broke his arm.”

“Why, that’s awful. How did he know she was a-witching him?”

“Lord, pap can tell, easy. Pap says when they keep looking at you right stiddy, they’re a-witching you. Specially if they mumble. Becuz when they mumble they’re saying the Lord’s Prayer backards.”

“Say, Hucky, when you going to try the cat?”

“To-night. I reckon they’ll come after old Hoss Williams to-night.”

“But they buried him Saturday. Didn’t they get him Saturday night?”

“Why, how you talk! How could their charms work till midnight?—and then it’s Sunday. Devils don’t slosh around much of a Sunday, I don’t reckon.”

“I never thought of that. That’s so. Lemme go with you?”

“Of course—if you ain’t afeard.”

“Afeard! ’Tain’t likely. Will you meow?”

“Yes—and you meow back, if you get a chance. Last time, you kep’ me a-meowing around till old Hays went to throwing rocks at me and says ‘Dern that cat!’ and so I hove a brick through his window—but don’t you tell.”

“I won’t. I couldn’t meow that night, becuz auntie was watching me, but I’ll meow this time. Say—what’s that?”

“Nothing but a tick.”

“Where’d you get him?”

“Out in the woods.”

“What’ll you take for him?”

“I don’t know. I don’t want to sell him.”

“All right. It’s a mighty small tick, anyway.”

“Oh, anybody can run a tick down that don’t belong to them. I’m satisfied with it. It’s a good enough tick for me.”

“Sho, there’s ticks a plenty. I could have a thousand of ’em if I wanted to.”

“Well, why don’t you? Becuz you know mighty well you can’t. This is a pretty early tick, I reckon. It’s the first one I’ve seen this year.”

“Say, Huck—I’ll give you my tooth for him.”

“Less see it.”

Tom got out a bit of paper and carefully unrolled it. Huckleberry viewed it wistfully. The temptation was very strong. At last he said:

“Is it genuwyne?”

Tom lifted his lip and showed the vacancy.

“Well, all right,” said Huckleberry, “it’s a trade.”

Tom enclosed the tick in the percussion-cap box that had lately been the pinchbug’s prison, and the boys separated, each feeling wealthier than before.

When Tom reached the little isolated frame school-house, he strode in briskly, with the manner of one who had come with all honest speed. He hung his hat on a peg and flung himself into his seat with business-like alacrity. The master, throned on high in his great splint-bottom arm-chair, was dozing, lulled by the drowsy hum of study. The interruption roused him.

“Thomas Sawyer!”

Tom knew that when his name was pronounced in full, it meant trouble.

“Sir!”

“Come up here. Now, sir, why are you late again, as usual?”

Tom was about to take refuge in a lie, when he saw two long tails of yellow hair hanging down a back that he recognized by the electric sympathy of love; and by that form was the only vacant place on the girls’ side of the school-house. He instantly said:

“I stopped to talk with Huckleberry Finn!”

The master’s pulse stood still, and he stared helplessly. The buzz of study ceased. The pupils wondered if this foolhardy boy had lost his mind. The master said:

“You—you did what?”

“Stopped to talk with Huckleberry Finn.”

There was no mistaking the words.

“Thomas Sawyer, this is the most astounding confession I have ever listened to. No mere ferule will answer for this offence. Take off your jacket.”

The master’s arm performed until it was tired and the stock of switches notably diminished. Then the order followed:

“Now, sir, go and sit with the girls! And let this be a warning to you.”

The titter that rippled around the room appeared to abash the boy, but in reality that result was caused rather more by his worshipful awe of his unknown idol and the dread pleasure that lay in his high good fortune. He sat down upon the end of the pine bench and the girl hitched herself away from him with a toss of her head. Nudges and winks and whispers traversed the room, but Tom sat still, with his arms upon the long, low desk before him, and seemed to study his book.

By and by attention ceased from him, and the accustomed school murmur rose upon the dull air once more. Presently the boy began to steal furtive glances at the girl. She observed it, “made a mouth” at him and gave him the back of her head for the space of a minute. When she cautiously faced around again, a peach lay before her. She thrust it away. Tom gently put it back. She thrust it away again, but with less animosity. Tom patiently returned it to its place. Then she let it remain. Tom scrawled on his slate, “Please take it—I got more.” The girl glanced at the words, but made no sign. Now the boy began to draw something on the slate, hiding his work with his left hand. For a time the girl refused to notice; but her human curiosity presently began to manifest itself by hardly perceptible signs. The boy worked on, apparently unconscious. The girl made a sort of non-committal attempt to see, but the boy did not betray that he was aware of it. At last she gave in and hesitatingly whispered:

“Let me see it.”

Tom partly uncovered a dismal caricature of a house with two gable ends to it and a corkscrew of smoke issuing from the chimney. Then the girl’s interest began to fasten itself upon the work and she forgot everything else. When it was finished, she gazed a moment, then whispered:

“It’s nice—make a man.”

The artist erected a man in the front yard, that resembled a derrick. He could have stepped over the house; but the girl was not hypercritical; she was satisfied with the monster, and whispered:

“It’s a beautiful man—now make me coming along.”

Tom drew an hour-glass with a full moon and straw limbs to it and armed the spreading fingers with a portentous fan. The girl said:

“It’s ever so nice—I wish I could draw.”

“It’s easy,” whispered Tom, “I’ll learn you.”

“Oh, will you? When?”

“At noon. Do you go home to dinner?”

“I’ll stay if you will.”

“Good—that’s a whack. What’s your name?”

“Becky Thatcher. What’s yours? Oh, I know. It’s Thomas Sawyer.”

“That’s the name they lick me by. I’m Tom when I’m good. You call me Tom, will you?”

“Yes.”

Now Tom began to scrawl something on the slate, hiding the words from the girl. But she was not backward this time. She begged to see. Tom said:

“Oh, it ain’t anything.”

“Yes it is.”

“No it ain’t. You don’t want to see.”

“Yes I do, indeed I do. Please let me.”

“You’ll tell.”

“No I won’t—deed and deed and double deed won’t.”

“You won’t tell anybody at all? Ever, as long as you live?”

“No, I won’t ever tell _any_body. Now let me.”

“Oh, you don’t want to see!”

“Now that you treat me so, I will see.” And she put her small hand upon his and a little scuffle ensued, Tom pretending to resist in earnest but letting his hand slip by degrees till these words were revealed: “I love you.”

“Oh, you bad thing!” And she hit his hand a smart rap, but reddened and looked pleased, nevertheless.

Just at this juncture the boy felt a slow, fateful grip closing on his ear, and a steady lifting impulse. In that wise he was borne across the house and deposited in his own seat, under a peppering fire of giggles from the whole school. Then the master stood over him during a few awful moments, and finally moved away to his throne without saying a word. But although Tom’s ear tingled, his heart was jubilant.

As the school quieted down Tom made an honest effort to study, but the turmoil within him was too great. In turn he took his place in the reading class and made a botch of it; then in the geography class and turned lakes into mountains, mountains into rivers, and rivers into continents, till chaos was come again; then in the spelling class, and got “turned down,” by a succession of mere baby words, till he brought up at the foot and yielded up the pewter medal which he had worn with ostentation for months.$kitap$, 1663) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 6, $kitap$Chapter VII$kitap$, $kitap$The harder Tom tried to fasten his mind on his book, the more his ideas wandered. So at last, with a sigh and a yawn, he gave it up. It seemed to him that the noon recess would never come. The air was utterly dead. There was not a breath stirring. It was the sleepiest of sleepy days. The drowsing murmur of the five and twenty studying scholars soothed the soul like the spell that is in the murmur of bees. Away off in the flaming sunshine, Cardiff Hill lifted its soft green sides through a shimmering veil of heat, tinted with the purple of distance; a few birds floated on lazy wing high in the air; no other living thing was visible but some cows, and they were asleep. Tom’s heart ached to be free, or else to have something of interest to do to pass the dreary time. His hand wandered into his pocket and his face lit up with a glow of gratitude that was prayer, though he did not know it. Then furtively the percussion-cap box came out. He released the tick and put him on the long flat desk. The creature probably glowed with a gratitude that amounted to prayer, too, at this moment, but it was premature: for when he started thankfully to travel off, Tom turned him aside with a pin and made him take a new direction.

Tom’s bosom friend sat next him, suffering just as Tom had been, and now he was deeply and gratefully interested in this entertainment in an instant. This bosom friend was Joe Harper. The two boys were sworn friends all the week, and embattled enemies on Saturdays. Joe took a pin out of his lapel and began to assist in exercising the prisoner. The sport grew in interest momently. Soon Tom said that they were interfering with each other, and neither getting the fullest benefit of the tick. So he put Joe’s slate on the desk and drew a line down the middle of it from top to bottom.

“Now,” said he, “as long as he is on your side you can stir him up and I’ll let him alone; but if you let him get away and get on my side, you’re to leave him alone as long as I can keep him from crossing over.”

“All right, go ahead; start him up.”

The tick escaped from Tom, presently, and crossed the equator. Joe harassed him awhile, and then he got away and crossed back again. This change of base occurred often. While one boy was worrying the tick with absorbing interest, the other would look on with interest as strong, the two heads bowed together over the slate, and the two souls dead to all things else. At last luck seemed to settle and abide with Joe. The tick tried this, that, and the other course, and got as excited and as anxious as the boys themselves, but time and again just as he would have victory in his very grasp, so to speak, and Tom’s fingers would be twitching to begin, Joe’s pin would deftly head him off, and keep possession. At last Tom could stand it no longer. The temptation was too strong. So he reached out and lent a hand with his pin. Joe was angry in a moment. Said he:

“Tom, you let him alone.”

“I only just want to stir him up a little, Joe.”

“No, sir, it ain’t fair; you just let him alone.”

“Blame it, I ain’t going to stir him much.”

“Let him alone, I tell you.”

“I won’t!”

“You shall—he’s on my side of the line.”

“Look here, Joe Harper, whose is that tick?”

“I don’t care whose tick he is—he’s on my side of the line, and you sha’n’t touch him.”

“Well, I’ll just bet I will, though. He’s my tick and I’ll do what I blame please with him, or die!”

A tremendous whack came down on Tom’s shoulders, and its duplicate on Joe’s; and for the space of two minutes the dust continued to fly from the two jackets and the whole school to enjoy it. The boys had been too absorbed to notice the hush that had stolen upon the school awhile before when the master came tiptoeing down the room and stood over them. He had contemplated a good part of the performance before he contributed his bit of variety to it.

When school broke up at noon, Tom flew to Becky Thatcher, and whispered in her ear:

“Put on your bonnet and let on you’re going home; and when you get to the corner, give the rest of ’em the slip, and turn down through the lane and come back. I’ll go the other way and come it over ’em the same way.”

So the one went off with one group of scholars, and the other with another. In a little while the two met at the bottom of the lane, and when they reached the school they had it all to themselves. Then they sat together, with a slate before them, and Tom gave Becky the pencil and held her hand in his, guiding it, and so created another surprising house. When the interest in art began to wane, the two fell to talking. Tom was swimming in bliss. He said:

“Do you love rats?”

“No! I hate them!”

“Well, I do, too—live ones. But I mean dead ones, to swing round your head with a string.”

“No, I don’t care for rats much, anyway. What I like is chewing-gum.”

“Oh, I should say so! I wish I had some now.”

“Do you? I’ve got some. I’ll let you chew it awhile, but you must give it back to me.”

That was agreeable, so they chewed it turn about, and dangled their legs against the bench in excess of contentment.

“Was you ever at a circus?” said Tom.

“Yes, and my pa’s going to take me again some time, if I’m good.”

“I been to the circus three or four times—lots of times. Church ain’t shucks to a circus. There’s things going on at a circus all the time. I’m going to be a clown in a circus when I grow up.”

“Oh, are you! That will be nice. They’re so lovely, all spotted up.”

“Yes, that’s so. And they get slathers of money—most a dollar a day, Ben Rogers says. Say, Becky, was you ever engaged?”

“What’s that?”

“Why, engaged to be married.”

“No.”

“Would you like to?”

“I reckon so. I don’t know. What is it like?”

“Like? Why it ain’t like anything. You only just tell a boy you won’t ever have anybody but him, ever ever ever, and then you kiss and that’s all. Anybody can do it.”

“Kiss? What do you kiss for?”

“Why, that, you know, is to—well, they always do that.”

“Everybody?”

“Why, yes, everybody that’s in love with each other. Do you remember what I wrote on the slate?”

“Ye—yes.”

“What was it?”

“I sha’n’t tell you.”

“Shall I tell you?”

“Ye—yes—but some other time.”

“No, now.”

“No, not now—to-morrow.”

“Oh, no, now. Please, Becky—I’ll whisper it, I’ll whisper it ever so easy.”

Becky hesitating, Tom took silence for consent, and passed his arm about her waist and whispered the tale ever so softly, with his mouth close to her ear. And then he added:

“Now you whisper it to me—just the same.”

She resisted, for a while, and then said:

“You turn your face away so you can’t see, and then I will. But you mustn’t ever tell anybody—will you, Tom? Now you won’t, will you?”

“No, indeed, indeed I won’t. Now, Becky.”

He turned his face away. She bent timidly around till her breath stirred his curls and whispered, “I—love—you!”

Then she sprang away and ran around and around the desks and benches, with Tom after her, and took refuge in a corner at last, with her little white apron to her face. Tom clasped her about her neck and pleaded:

“Now, Becky, it’s all done—all over but the kiss. Don’t you be afraid of that—it ain’t anything at all. Please, Becky.” And he tugged at her apron and the hands.

By and by she gave up, and let her hands drop; her face, all glowing with the struggle, came up and submitted. Tom kissed the red lips and said:

“Now it’s all done, Becky. And always after this, you know, you ain’t ever to love anybody but me, and you ain’t ever to marry anybody but me, ever never and forever. Will you?”

“No, I’ll never love anybody but you, Tom, and I’ll never marry anybody but you—and you ain’t to ever marry anybody but me, either.”

“Certainly. Of course. That’s part of it. And always coming to school or when we’re going home, you’re to walk with me, when there ain’t anybody looking—and you choose me and I choose you at parties, because that’s the way you do when you’re engaged.”

“It’s so nice. I never heard of it before.”

“Oh, it’s ever so gay! Why, me and Amy Lawrence—”

The big eyes told Tom his blunder and he stopped, confused.

“Oh, Tom! Then I ain’t the first you’ve ever been engaged to!”

The child began to cry. Tom said:

“Oh, don’t cry, Becky, I don’t care for her any more.”

“Yes, you do, Tom—you know you do.”

Tom tried to put his arm about her neck, but she pushed him away and turned her face to the wall, and went on crying. Tom tried again, with soothing words in his mouth, and was repulsed again. Then his pride was up, and he strode away and went outside. He stood about, restless and uneasy, for a while, glancing at the door, every now and then, hoping she would repent and come to find him. But she did not. Then he began to feel badly and fear that he was in the wrong. It was a hard struggle with him to make new advances, now, but he nerved himself to it and entered. She was still standing back there in the corner, sobbing, with her face to the wall. Tom’s heart smote him. He went to her and stood a moment, not knowing exactly how to proceed. Then he said hesitatingly:

“Becky, I—I don’t care for anybody but you.”

No reply—but sobs.

“Becky”—pleadingly. “Becky, won’t you say something?”

More sobs.

Tom got out his chiefest jewel, a brass knob from the top of an andiron, and passed it around her so that she could see it, and said:

“Please, Becky, won’t you take it?”

She struck it to the floor. Then Tom marched out of the house and over the hills and far away, to return to school no more that day. Presently Becky began to suspect. She ran to the door; he was not in sight; she flew around to the play-yard; he was not there. Then she called:

“Tom! Come back, Tom!”

She listened intently, but there was no answer. She had no companions but silence and loneliness. So she sat down to cry again and upbraid herself; and by this time the scholars began to gather again, and she had to hide her griefs and still her broken heart and take up the cross of a long, dreary, aching afternoon, with none among the strangers about her to exchange sorrows with.$kitap$, 874) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 7, $kitap$Chapter VIII$kitap$, $kitap$Tom dodged hither and thither through lanes until he was well out of the track of returning scholars, and then fell into a moody jog. He crossed a small “branch” two or three times, because of a prevailing juvenile superstition that to cross water baffled pursuit. Half an hour later he was disappearing behind the Douglas mansion on the summit of Cardiff Hill, and the school-house was hardly distinguishable away off in the valley behind him. He entered a dense wood, picked his pathless way to the centre of it, and sat down on a mossy spot under a spreading oak. There was not even a zephyr stirring; the dead noonday heat had even stilled the songs of the birds; nature lay in a trance that was broken by no sound but the occasional far-off hammering of a wood-pecker, and this seemed to render the pervading silence and sense of loneliness the more profound. The boy’s soul was steeped in melancholy; his feelings were in happy accord with his surroundings. He sat long with his elbows on his knees and his chin in his hands, meditating. It seemed to him that life was but a trouble, at best, and he more than half envied Jimmy Hodges, so lately released; it must be very peaceful, he thought, to lie and slumber and dream forever and ever, with the wind whispering through the trees and caressing the grass and the flowers over the grave, and nothing to bother and grieve about, ever any more. If he only had a clean Sunday-school record he could be willing to go, and be done with it all. Now as to this girl. What had he done? Nothing. He had meant the best in the world, and been treated like a dog—like a very dog. She would be sorry some day—maybe when it was too late. Ah, if he could only die temporarily!

But the elastic heart of youth cannot be compressed into one constrained shape long at a time. Tom presently began to drift insensibly back into the concerns of this life again. What if he turned his back, now, and disappeared mysteriously? What if he went away—ever so far away, into unknown countries beyond the seas—and never came back any more! How would she feel then! The idea of being a clown recurred to him now, only to fill him with disgust. For frivolity and jokes and spotted tights were an offense, when they intruded themselves upon a spirit that was exalted into the vague august realm of the romantic. No, he would be a soldier, and return after long years, all war-worn and illustrious. No—better still, he would join the Indians, and hunt buffaloes and go on the warpath in the mountain ranges and the trackless great plains of the Far West, and away in the future come back a great chief, bristling with feathers, hideous with paint, and prance into Sunday-school, some drowsy summer morning, with a blood-curdling war-whoop, and sear the eyeballs of all his companions with unappeasable envy. But no, there was something gaudier even than this. He would be a pirate! That was it! now his future lay plain before him, and glowing with unimaginable splendor. How his name would fill the world, and make people shudder! How gloriously he would go plowing the dancing seas, in his long, low, black-hulled racer, the Spirit of the Storm, with his grisly flag flying at the fore! And at the zenith of his fame, how he would suddenly appear at the old village and stalk into church, brown and weather-beaten, in his black velvet doublet and trunks, his great jack-boots, his crimson sash, his belt bristling with horse-pistols, his crime-rusted cutlass at his side, his slouch hat with waving plumes, his black flag unfurled, with the skull and crossbones on it, and hear with swelling ecstasy the whisperings, “It’s Tom Sawyer the Pirate!—the Black Avenger of the Spanish Main!”

Yes, it was settled; his career was determined. He would run away from home and enter upon it. He would start the very next morning. Therefore he must now begin to get ready. He would collect his resources together. He went to a rotten log near at hand and began to dig under one end of it with his Barlow knife. He soon struck wood that sounded hollow. He put his hand there and uttered this incantation impressively:

“What hasn’t come here, come! What’s here, stay here!”

Then he scraped away the dirt, and exposed a pine shingle. He took it up and disclosed a shapely little treasure-house whose bottom and sides were of shingles. In it lay a marble. Tom’s astonishment was boundless! He scratched his head with a perplexed air, and said:

“Well, that beats anything!”

Then he tossed the marble away pettishly, and stood cogitating. The truth was, that a superstition of his had failed, here, which he and all his comrades had always looked upon as infallible. If you buried a marble with certain necessary incantations, and left it alone a fortnight, and then opened the place with the incantation he had just used, you would find that all the marbles you had ever lost had gathered themselves together there, meantime, no matter how widely they had been separated. But now, this thing had actually and unquestionably failed. Tom’s whole structure of faith was shaken to its foundations. He had many a time heard of this thing succeeding but never of its failing before. It did not occur to him that he had tried it several times before, himself, but could never find the hiding-places afterward. He puzzled over the matter some time, and finally decided that some witch had interfered and broken the charm. He thought he would satisfy himself on that point; so he searched around till he found a small sandy spot with a little funnel-shaped depression in it. He laid himself down and put his mouth close to this depression and called—

“Doodle-bug, doodle-bug, tell me what I want to know! Doodle-bug, doodle-bug, tell me what I want to know!”

The sand began to work, and presently a small black bug appeared for a second and then darted under again in a fright.

“He dasn’t tell! So it was a witch that done it. I just knowed it.”

He well knew the futility of trying to contend against witches, so he gave up discouraged. But it occurred to him that he might as well have the marble he had just thrown away, and therefore he went and made a patient search for it. But he could not find it. Now he went back to his treasure-house and carefully placed himself just as he had been standing when he tossed the marble away; then he took another marble from his pocket and tossed it in the same way, saying:

“Brother, go find your brother!”

He watched where it stopped, and went there and looked. But it must have fallen short or gone too far; so he tried twice more. The last repetition was successful. The two marbles lay within a foot of each other.

Just here the blast of a toy tin trumpet came faintly down the green aisles of the forest. Tom flung off his jacket and trousers, turned a suspender into a belt, raked away some brush behind the rotten log, disclosing a rude bow and arrow, a lath sword and a tin trumpet, and in a moment had seized these things and bounded away, barelegged, with fluttering shirt. He presently halted under a great elm, blew an answering blast, and then began to tiptoe and look warily out, this way and that. He said cautiously—to an imaginary company:

“Hold, my merry men! Keep hid till I blow.”

Now appeared Joe Harper, as airily clad and elaborately armed as Tom. Tom called:

“Hold! Who comes here into Sherwood Forest without my pass?”

“Guy of Guisborne wants no man’s pass. Who art thou that—that—”

“Dares to hold such language,” said Tom, prompting—for they talked “by the book,” from memory.

“Who art thou that dares to hold such language?”

“I, indeed! I am Robin Hood, as thy caitiff carcase soon shall know.”

“Then art thou indeed that famous outlaw? Right gladly will I dispute with thee the passes of the merry wood. Have at thee!”

They took their lath swords, dumped their other traps on the ground, struck a fencing attitude, foot to foot, and began a grave, careful combat, “two up and two down.” Presently Tom said:

“Now, if you’ve got the hang, go it lively!”

So they “went it lively,” panting and perspiring with the work. By and by Tom shouted:

“Fall! fall! Why don’t you fall?”

“I sha’n’t! Why don’t you fall yourself? You’re getting the worst of it.”

“Why, that ain’t anything. I can’t fall; that ain’t the way it is in the book. The book says, ‘Then with one back-handed stroke he slew poor Guy of Guisborne.’ You’re to turn around and let me hit you in the back.”

There was no getting around the authorities, so Joe turned, received the whack and fell.

“Now,” said Joe, getting up, “you got to let me kill you. That’s fair.”

“Why, I can’t do that, it ain’t in the book.”

“Well, it’s blamed mean—that’s all.”

“Well, say, Joe, you can be Friar Tuck or Much the miller’s son, and lam me with a quarter-staff; or I’ll be the Sheriff of Nottingham and you be Robin Hood a little while and kill me.”

This was satisfactory, and so these adventures were carried out. Then Tom became Robin Hood again, and was allowed by the treacherous nun to bleed his strength away through his neglected wound. And at last Joe, representing a whole tribe of weeping outlaws, dragged him sadly forth, gave his bow into his feeble hands, and Tom said, “Where this arrow falls, there bury poor Robin Hood under the greenwood tree.” Then he shot the arrow and fell back and would have died, but he lit on a nettle and sprang up too gaily for a corpse.

The boys dressed themselves, hid their accoutrements, and went off grieving that there were no outlaws any more, and wondering what modern civilization could claim to have done to compensate for their loss. They said they would rather be outlaws a year in Sherwood Forest than President of the United States forever.$kitap$, 847) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 8, $kitap$Chapter IX$kitap$, $kitap$At half-past nine, that night, Tom and Sid were sent to bed, as usual. They said their prayers, and Sid was soon asleep. Tom lay awake and waited, in restless impatience. When it seemed to him that it must be nearly daylight, he heard the clock strike ten! This was despair. He would have tossed and fidgeted, as his nerves demanded, but he was afraid he might wake Sid. So he lay still, and stared up into the dark. Everything was dismally still. By and by, out of the stillness, little, scarcely perceptible noises began to emphasize themselves. The ticking of the clock began to bring itself into notice. Old beams began to crack mysteriously. The stairs creaked faintly. Evidently spirits were abroad. A measured, muffled snore issued from Aunt Polly’s chamber. And now the tiresome chirping of a cricket that no human ingenuity could locate, began. Next the ghastly ticking of a death-watch in the wall at the bed’s head made Tom shudder—it meant that somebody’s days were numbered. Then the howl of a far-off dog rose on the night air, and was answered by a fainter howl from a remoter distance. Tom was in an agony. At last he was satisfied that time had ceased and eternity begun; he began to doze, in spite of himself; the clock chimed eleven, but he did not hear it. And then there came, mingling with his half-formed dreams, a most melancholy caterwauling. The raising of a neighboring window disturbed him. A cry of “Scat! you devil!” and the crash of an empty bottle against the back of his aunt’s woodshed brought him wide awake, and a single minute later he was dressed and out of the window and creeping along the roof of the “ell” on all fours. He “meow’d” with caution once or twice, as he went; then jumped to the roof of the woodshed and thence to the ground. Huckleberry Finn was there, with his dead cat. The boys moved off and disappeared in the gloom. At the end of half an hour they were wading through the tall grass of the graveyard.

It was a graveyard of the old-fashioned Western kind. It was on a hill, about a mile and a half from the village. It had a crazy board fence around it, which leaned inward in places, and outward the rest of the time, but stood upright nowhere. Grass and weeds grew rank over the whole cemetery. All the old graves were sunken in, there was not a tombstone on the place; round-topped, worm-eaten boards staggered over the graves, leaning for support and finding none. “Sacred to the memory of” So-and-So had been painted on them once, but it could no longer have been read, on the most of them, now, even if there had been light.

A faint wind moaned through the trees, and Tom feared it might be the spirits of the dead, complaining at being disturbed. The boys talked little, and only under their breath, for the time and the place and the pervading solemnity and silence oppressed their spirits. They found the sharp new heap they were seeking, and ensconced themselves within the protection of three great elms that grew in a bunch within a few feet of the grave.

Then they waited in silence for what seemed a long time. The hooting of a distant owl was all the sound that troubled the dead stillness. Tom’s reflections grew oppressive. He must force some talk. So he said in a whisper:

“Hucky, do you believe the dead people like it for us to be here?”

Huckleberry whispered:

“I wisht I knowed. It’s awful solemn like, ain’t it?”

“I bet it is.”

There was a considerable pause, while the boys canvassed this matter inwardly. Then Tom whispered:

“Say, Hucky—do you reckon Hoss Williams hears us talking?”

“O’ course he does. Least his sperrit does.”

Tom, after a pause:

“I wish I’d said Mister Williams. But I never meant any harm. Everybody calls him Hoss.”

“A body can’t be too partic’lar how they talk ’bout these-yer dead people, Tom.”

This was a damper, and conversation died again.

Presently Tom seized his comrade’s arm and said:

“Sh!”

“What is it, Tom?” And the two clung together with beating hearts.

“Sh! There ’tis again! Didn’t you hear it?”

“I—”

“There! Now you hear it.”

“Lord, Tom, they’re coming! They’re coming, sure. What’ll we do?”

“I dono. Think they’ll see us?”

“Oh, Tom, they can see in the dark, same as cats. I wisht I hadn’t come.”

“Oh, don’t be afeard. I don’t believe they’ll bother us. We ain’t doing any harm. If we keep perfectly still, maybe they won’t notice us at all.”

“I’ll try to, Tom, but, Lord, I’m all of a shiver.”

“Listen!”

The boys bent their heads together and scarcely breathed. A muffled sound of voices floated up from the far end of the graveyard.

“Look! See there!” whispered Tom. “What is it?”

“It’s devil-fire. Oh, Tom, this is awful.”

Some vague figures approached through the gloom, swinging an old-fashioned tin lantern that freckled the ground with innumerable little spangles of light. Presently Huckleberry whispered with a shudder:

“It’s the devils sure enough. Three of ’em! Lordy, Tom, we’re goners! Can you pray?”

“I’ll try, but don’t you be afeard. They ain’t going to hurt us. ‘Now I lay me down to sleep, I—’”

“Sh!”

“What is it, Huck?”

“They’re humans! One of ’em is, anyway. One of ’em’s old Muff Potter’s voice.”

“No—’tain’t so, is it?”

“I bet I know it. Don’t you stir nor budge. He ain’t sharp enough to notice us. Drunk, the same as usual, likely—blamed old rip!”

“All right, I’ll keep still. Now they’re stuck. Can’t find it. Here they come again. Now they’re hot. Cold again. Hot again. Red hot! They’re p’inted right, this time. Say, Huck, I know another o’ them voices; it’s Injun Joe.”

“That’s so—that murderin’ half-breed! I’d druther they was devils a dern sight. What kin they be up to?”

The whisper died wholly out, now, for the three men had reached the grave and stood within a few feet of the boys’ hiding-place.

“Here it is,” said the third voice; and the owner of it held the lantern up and revealed the face of young Doctor Robinson.

Potter and Injun Joe were carrying a handbarrow with a rope and a couple of shovels on it. They cast down their load and began to open the grave. The doctor put the lantern at the head of the grave and came and sat down with his back against one of the elm trees. He was so close the boys could have touched him.

“Hurry, men!” he said, in a low voice; “the moon might come out at any moment.”

They growled a response and went on digging. For some time there was no noise but the grating sound of the spades discharging their freight of mould and gravel. It was very monotonous. Finally a spade struck upon the coffin with a dull woody accent, and within another minute or two the men had hoisted it out on the ground. They pried off the lid with their shovels, got out the body and dumped it rudely on the ground. The moon drifted from behind the clouds and exposed the pallid face. The barrow was got ready and the corpse placed on it, covered with a blanket, and bound to its place with the rope. Potter took out a large spring-knife and cut off the dangling end of the rope and then said:

“Now the cussed thing’s ready, Sawbones, and you’ll just out with another five, or here she stays.”

“That’s the talk!” said Injun Joe.

“Look here, what does this mean?” said the doctor. “You required your pay in advance, and I’ve paid you.”

“Yes, and you done more than that,” said Injun Joe, approaching the doctor, who was now standing. “Five years ago you drove me away from your father’s kitchen one night, when I come to ask for something to eat, and you said I warn’t there for any good; and when I swore I’d get even with you if it took a hundred years, your father had me jailed for a vagrant. Did you think I’d forget? The Injun blood ain’t in me for nothing. And now I’ve got you, and you got to settle, you know!”

He was threatening the doctor, with his fist in his face, by this time. The doctor struck out suddenly and stretched the ruffian on the ground. Potter dropped his knife, and exclaimed:

“Here, now, don’t you hit my pard!” and the next moment he had grappled with the doctor and the two were struggling with might and main, trampling the grass and tearing the ground with their heels. Injun Joe sprang to his feet, his eyes flaming with passion, snatched up Potter’s knife, and went creeping, catlike and stooping, round and round about the combatants, seeking an opportunity. All at once the doctor flung himself free, seized the heavy headboard of Williams’ grave and felled Potter to the earth with it—and in the same instant the half-breed saw his chance and drove the knife to the hilt in the young man’s breast. He reeled and fell partly upon Potter, flooding him with his blood, and in the same moment the clouds blotted out the dreadful spectacle and the two frightened boys went speeding away in the dark.

Presently, when the moon emerged again, Injun Joe was standing over the two forms, contemplating them. The doctor murmured inarticulately, gave a long gasp or two and was still. The half-breed muttered:

“That score is settled—damn you.”

Then he robbed the body. After which he put the fatal knife in Potter’s open right hand, and sat down on the dismantled coffin. Three—four—five minutes passed, and then Potter began to stir and moan. His hand closed upon the knife; he raised it, glanced at it, and let it fall, with a shudder. Then he sat up, pushing the body from him, and gazed at it, and then around him, confusedly. His eyes met Joe’s.

“Lord, how is this, Joe?” he said.

“It’s a dirty business,” said Joe, without moving. “What did you do it for?”

“I! I never done it!”

“Look here! That kind of talk won’t wash.”

Potter trembled and grew white.

“I thought I’d got sober. I’d no business to drink to-night. But it’s in my head yet—worse’n when we started here. I’m all in a muddle; can’t recollect anything of it, hardly. Tell me, Joe—honest, now, old feller—did I do it? Joe, I never meant to—’pon my soul and honor, I never meant to, Joe. Tell me how it was, Joe. Oh, it’s awful—and him so young and promising.”

“Why, you two was scuffling, and he fetched you one with the headboard and you fell flat; and then up you come, all reeling and staggering like, and snatched the knife and jammed it into him, just as he fetched you another awful clip—and here you’ve laid, as dead as a wedge til now.”

“Oh, I didn’t know what I was a-doing. I wish I may die this minute if I did. It was all on account of the whiskey and the excitement, I reckon. I never used a weepon in my life before, Joe. I’ve fought, but never with weepons. They’ll all say that. Joe, don’t tell! Say you won’t tell, Joe—that’s a good feller. I always liked you, Joe, and stood up for you, too. Don’t you remember? You won’t tell, will you, Joe?” And the poor creature dropped on his knees before the stolid murderer, and clasped his appealing hands.

“No, you’ve always been fair and square with me, Muff Potter, and I won’t go back on you. There, now, that’s as fair as a man can say.”

“Oh, Joe, you’re an angel. I’ll bless you for this the longest day I live.” And Potter began to cry.

“Come, now, that’s enough of that. This ain’t any time for blubbering. You be off yonder way and I’ll go this. Move, now, and don’t leave any tracks behind you.”

Potter started on a trot that quickly increased to a run. The half-breed stood looking after him. He muttered:

“If he’s as much stunned with the lick and fuddled with the rum as he had the look of being, he won’t think of the knife till he’s gone so far he’ll be afraid to come back after it to such a place by himself—chicken-heart!”

Two or three minutes later the murdered man, the blanketed corpse, the lidless coffin, and the open grave were under no inspection but the moon’s. The stillness was complete again, too.$kitap$, 1019) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 9, $kitap$Chapter X$kitap$, $kitap$The two boys flew on and on, toward the village, speechless with horror. They glanced backward over their shoulders from time to time, apprehensively, as if they feared they might be followed. Every stump that started up in their path seemed a man and an enemy, and made them catch their breath; and as they sped by some outlying cottages that lay near the village, the barking of the aroused watch-dogs seemed to give wings to their feet.

“If we can only get to the old tannery before we break down!” whispered Tom, in short catches between breaths. “I can’t stand it much longer.”

Huckleberry’s hard pantings were his only reply, and the boys fixed their eyes on the goal of their hopes and bent to their work to win it. They gained steadily on it, and at last, breast to breast, they burst through the open door and fell grateful and exhausted in the sheltering shadows beyond. By and by their pulses slowed down, and Tom whispered:

“Huckleberry, what do you reckon’ll come of this?”

“If Doctor Robinson dies, I reckon hanging’ll come of it.”

“Do you though?”

“Why, I know it, Tom.”

Tom thought a while, then he said:

“Who’ll tell? We?”

“What are you talking about? S’pose something happened and Injun Joe didn’t hang? Why, he’d kill us some time or other, just as dead sure as we’re a laying here.”

“That’s just what I was thinking to myself, Huck.”

“If anybody tells, let Muff Potter do it, if he’s fool enough. He’s generally drunk enough.”

Tom said nothing—went on thinking. Presently he whispered:

“Huck, Muff Potter don’t know it. How can he tell?”

“What’s the reason he don’t know it?”

“Because he’d just got that whack when Injun Joe done it. D’you reckon he could see anything? D’you reckon he knowed anything?”

“By hokey, that’s so, Tom!”

“And besides, look-a-here—maybe that whack done for him!”

“No, ’taint likely, Tom. He had liquor in him; I could see that; and besides, he always has. Well, when pap’s full, you might take and belt him over the head with a church and you couldn’t phase him. He says so, his own self. So it’s the same with Muff Potter, of course. But if a man was dead sober, I reckon maybe that whack might fetch him; I dono.”

After another reflective silence, Tom said:

“Hucky, you sure you can keep mum?”

“Tom, we got to keep mum. You know that. That Injun devil wouldn’t make any more of drownding us than a couple of cats, if we was to squeak ’bout this and they didn’t hang him. Now, look-a-here, Tom, less take and swear to one another—that’s what we got to do—swear to keep mum.”

“I’m agreed. It’s the best thing. Would you just hold hands and swear that we—”

“Oh no, that wouldn’t do for this. That’s good enough for little rubbishy common things—specially with gals, cuz they go back on you anyway, and blab if they get in a huff—but there orter be writing ’bout a big thing like this. And blood.”

Tom’s whole being applauded this idea. It was deep, and dark, and awful; the hour, the circumstances, the surroundings, were in keeping with it. He picked up a clean pine shingle that lay in the moon-light, took a little fragment of “red keel” out of his pocket, got the moon on his work, and painfully scrawled these lines, emphasizing each slow down-stroke by clamping his tongue between his teeth, and letting up the pressure on the up-strokes.

“Huck Finn and Tom Sawyer swears they will keep mum about This and
They wish They may Drop down dead in Their Tracks if They ever Tell
and Rot.”

Huckleberry was filled with admiration of Tom’s facility in writing, and the sublimity of his language. He at once took a pin from his lapel and was going to prick his flesh, but Tom said:

“Hold on! Don’t do that. A pin’s brass. It might have verdigrease on it.”

“What’s verdigrease?”

“It’s p’ison. That’s what it is. You just swaller some of it once—you’ll see.”

So Tom unwound the thread from one of his needles, and each boy pricked the ball of his thumb and squeezed out a drop of blood. In time, after many squeezes, Tom managed to sign his initials, using the ball of his little finger for a pen. Then he showed Huckleberry how to make an H and an F, and the oath was complete. They buried the shingle close to the wall, with some dismal ceremonies and incantations, and the fetters that bound their tongues were considered to be locked and the key thrown away.

A figure crept stealthily through a break in the other end of the ruined building, now, but they did not notice it.

“Tom,” whispered Huckleberry, “does this keep us from ever telling—always?”

“Of course it does. It don’t make any difference what happens, we got to keep mum. We’d drop down dead—don’t you know that?”

“Yes, I reckon that’s so.”

They continued to whisper for some little time. Presently a dog set up a long, lugubrious howl just outside—within ten feet of them. The boys clasped each other suddenly, in an agony of fright.

“Which of us does he mean?” gasped Huckleberry.

“I dono—peep through the crack. Quick!”

“No, you, Tom!”

“I can’t—I can’t do it, Huck!”

“Please, Tom. There ’tis again!”

“Oh, lordy, I’m thankful!” whispered Tom. “I know his voice. It’s Bull Harbison.” *

[* If Mr. Harbison owned a slave named Bull, Tom would have spoken of him as “Harbison’s Bull,” but a son or a dog of that name was “Bull Harbison.”]

“Oh, that’s good—I tell you, Tom, I was most scared to death; I’d a bet anything it was a stray dog.”

The dog howled again. The boys’ hearts sank once more.

“Oh, my! that ain’t no Bull Harbison!” whispered Huckleberry. “Do, Tom!”

Tom, quaking with fear, yielded, and put his eye to the crack. His whisper was hardly audible when he said:

“Oh, Huck, it’s a stray dog!”

“Quick, Tom, quick! Who does he mean?”

“Huck, he must mean us both—we’re right together.”

“Oh, Tom, I reckon we’re goners. I reckon there ain’t no mistake ’bout where I’ll go to. I been so wicked.”

“Dad fetch it! This comes of playing hookey and doing everything a feller’s told not to do. I might a been good, like Sid, if I’d a tried—but no, I wouldn’t, of course. But if ever I get off this time, I lay I’ll just waller in Sunday-schools!” And Tom began to snuffle a little.

“You bad!” and Huckleberry began to snuffle too. “Consound it, Tom Sawyer, you’re just old pie, ’long-side o’ what I am. Oh, lordy, lordy, lordy, I wisht I only had half your chance.”

Tom choked off and whispered:

“Look, Hucky, look! He’s got his back to us!”

Hucky looked, with joy in his heart.

“Well, he has, by jingoes! Did he before?”

“Yes, he did. But I, like a fool, never thought. Oh, this is bully, you know. Now who can he mean?”

The howling stopped. Tom pricked up his ears.

“Sh! What’s that?” he whispered.

“Sounds like—like hogs grunting. No—it’s somebody snoring, Tom.”

“That is it! Where ’bouts is it, Huck?”

“I bleeve it’s down at ’tother end. Sounds so, anyway. Pap used to sleep there, sometimes, ’long with the hogs, but laws bless you, he just lifts things when he snores. Besides, I reckon he ain’t ever coming back to this town any more.”

The spirit of adventure rose in the boys’ souls once more.

“Hucky, do you das’t to go if I lead?”

“I don’t like to, much. Tom, s’pose it’s Injun Joe!”

Tom quailed. But presently the temptation rose up strong again and the boys agreed to try, with the understanding that they would take to their heels if the snoring stopped. So they went tiptoeing stealthily down, the one behind the other. When they had got to within five steps of the snorer, Tom stepped on a stick, and it broke with a sharp snap. The man moaned, writhed a little, and his face came into the moonlight. It was Muff Potter. The boys’ hearts had stood still, and their hopes too, when the man moved, but their fears passed away now. They tip-toed out, through the broken weather-boarding, and stopped at a little distance to exchange a parting word. That long, lugubrious howl rose on the night air again! They turned and saw the strange dog standing within a few feet of where Potter was lying, and facing Potter, with his nose pointing heavenward.

“Oh, geeminy, it’s him!” exclaimed both boys, in a breath.

“Say, Tom—they say a stray dog come howling around Johnny Miller’s house, ’bout midnight, as much as two weeks ago; and a whippoorwill come in and lit on the banisters and sung, the very same evening; and there ain’t anybody dead there yet.”

“Well, I know that. And suppose there ain’t. Didn’t Gracie Miller fall in the kitchen fire and burn herself terrible the very next Saturday?”

“Yes, but she ain’t dead. And what’s more, she’s getting better, too.”

“All right, you wait and see. She’s a goner, just as dead sure as Muff Potter’s a goner. That’s what the niggers say, and they know all about these kind of things, Huck.”

Then they separated, cogitating. When Tom crept in at his bedroom window the night was almost spent. He undressed with excessive caution, and fell asleep congratulating himself that nobody knew of his escapade. He was not aware that the gently-snoring Sid was awake, and had been so for an hour.

When Tom awoke, Sid was dressed and gone. There was a late look in the light, a late sense in the atmosphere. He was startled. Why had he not been called—persecuted till he was up, as usual? The thought filled him with bodings. Within five minutes he was dressed and down-stairs, feeling sore and drowsy. The family were still at table, but they had finished breakfast. There was no voice of rebuke; but there were averted eyes; there was a silence and an air of solemnity that struck a chill to the culprit’s heart. He sat down and tried to seem gay, but it was up-hill work; it roused no smile, no response, and he lapsed into silence and let his heart sink down to the depths.

After breakfast his aunt took him aside, and Tom almost brightened in the hope that he was going to be flogged; but it was not so. His aunt wept over him and asked him how he could go and break her old heart so; and finally told him to go on, and ruin himself and bring her gray hairs with sorrow to the grave, for it was no use for her to try any more. This was worse than a thousand whippings, and Tom’s heart was sorer now than his body. He cried, he pleaded for forgiveness, promised to reform over and over again, and then received his dismissal, feeling that he had won but an imperfect forgiveness and established but a feeble confidence.

He left the presence too miserable to even feel revengeful toward Sid; and so the latter’s prompt retreat through the back gate was unnecessary. He moped to school gloomy and sad, and took his flogging, along with Joe Harper, for playing hookey the day before, with the air of one whose heart was busy with heavier woes and wholly dead to trifles. Then he betook himself to his seat, rested his elbows on his desk and his jaws in his hands, and stared at the wall with the stony stare of suffering that has reached the limit and can no further go. His elbow was pressing against some hard substance. After a long time he slowly and sadly changed his position, and took up this object with a sigh. It was in a paper. He unrolled it. A long, lingering, colossal sigh followed, and his heart broke. It was his brass andiron knob!

This final feather broke the camel’s back.$kitap$, 976) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 10, $kitap$Chapter XI$kitap$, $kitap$Close upon the hour of noon the whole village was suddenly electrified with the ghastly news. No need of the as yet un-dreamed-of telegraph; the tale flew from man to man, from group to group, from house to house, with little less than telegraphic speed. Of course the schoolmaster gave holiday for that afternoon; the town would have thought strangely of him if he had not.

A gory knife had been found close to the murdered man, and it had been recognized by somebody as belonging to Muff Potter—so the story ran. And it was said that a belated citizen had come upon Potter washing himself in the “branch” about one or two o’clock in the morning, and that Potter had at once sneaked off—suspicious circumstances, especially the washing which was not a habit with Potter. It was also said that the town had been ransacked for this “murderer” (the public are not slow in the matter of sifting evidence and arriving at a verdict), but that he could not be found. Horsemen had departed down all the roads in every direction, and the Sheriff “was confident” that he would be captured before night.

All the town was drifting toward the graveyard. Tom’s heartbreak vanished and he joined the procession, not because he would not a thousand times rather go anywhere else, but because an awful, unaccountable fascination drew him on. Arrived at the dreadful place, he wormed his small body through the crowd and saw the dismal spectacle. It seemed to him an age since he was there before. Somebody pinched his arm. He turned, and his eyes met Huckleberry’s. Then both looked elsewhere at once, and wondered if anybody had noticed anything in their mutual glance. But everybody was talking, and intent upon the grisly spectacle before them.

“Poor fellow!” “Poor young fellow!” “This ought to be a lesson to grave robbers!” “Muff Potter’ll hang for this if they catch him!” This was the drift of remark; and the minister said, “It was a judgment; His hand is here.”

Now Tom shivered from head to heel; for his eye fell upon the stolid face of Injun Joe. At this moment the crowd began to sway and struggle, and voices shouted, “It’s him! it’s him! he’s coming himself!”

“Who? Who?” from twenty voices.

“Muff Potter!”

“Hallo, he’s stopped!—Look out, he’s turning! Don’t let him get away!”

People in the branches of the trees over Tom’s head said he wasn’t trying to get away—he only looked doubtful and perplexed.

“Infernal impudence!” said a bystander; “wanted to come and take a quiet look at his work, I reckon—didn’t expect any company.”

The crowd fell apart, now, and the Sheriff came through, ostentatiously leading Potter by the arm. The poor fellow’s face was haggard, and his eyes showed the fear that was upon him. When he stood before the murdered man, he shook as with a palsy, and he put his face in his hands and burst into tears.

“I didn’t do it, friends,” he sobbed; “’pon my word and honor I never done it.”

“Who’s accused you?” shouted a voice.

This shot seemed to carry home. Potter lifted his face and looked around him with a pathetic hopelessness in his eyes. He saw Injun Joe, and exclaimed:

“Oh, Injun Joe, you promised me you’d never—”

“Is that your knife?” and it was thrust before him by the Sheriff.

Potter would have fallen if they had not caught him and eased him to the ground. Then he said:

“Something told me ’t if I didn’t come back and get—” He shuddered; then waved his nerveless hand with a vanquished gesture and said, “Tell ’em, Joe, tell ’em—it ain’t any use any more.”

Then Huckleberry and Tom stood dumb and staring, and heard the stony-hearted liar reel off his serene statement, they expecting every moment that the clear sky would deliver God’s lightnings upon his head, and wondering to see how long the stroke was delayed. And when he had finished and still stood alive and whole, their wavering impulse to break their oath and save the poor betrayed prisoner’s life faded and vanished away, for plainly this miscreant had sold himself to Satan and it would be fatal to meddle with the property of such a power as that.

“Why didn’t you leave? What did you want to come here for?” somebody said.

“I couldn’t help it—I couldn’t help it,” Potter moaned. “I wanted to run away, but I couldn’t seem to come anywhere but here.” And he fell to sobbing again.

Injun Joe repeated his statement, just as calmly, a few minutes afterward on the inquest, under oath; and the boys, seeing that the lightnings were still withheld, were confirmed in their belief that Joe had sold himself to the devil. He was now become, to them, the most balefully interesting object they had ever looked upon, and they could not take their fascinated eyes from his face.

They inwardly resolved to watch him nights, when opportunity should offer, in the hope of getting a glimpse of his dread master.

Injun Joe helped to raise the body of the murdered man and put it in a wagon for removal; and it was whispered through the shuddering crowd that the wound bled a little! The boys thought that this happy circumstance would turn suspicion in the right direction; but they were disappointed, for more than one villager remarked:

“It was within three feet of Muff Potter when it done it.”

Tom’s fearful secret and gnawing conscience disturbed his sleep for as much as a week after this; and at breakfast one morning Sid said:

“Tom, you pitch around and talk in your sleep so much that you keep me awake half the time.”

Tom blanched and dropped his eyes.

“It’s a bad sign,” said Aunt Polly, gravely. “What you got on your mind, Tom?”

“Nothing. Nothing ’t I know of.” But the boy’s hand shook so that he spilled his coffee.

“And you do talk such stuff,” Sid said. “Last night you said, ‘It’s blood, it’s blood, that’s what it is!’ You said that over and over. And you said, ‘Don’t torment me so—I’ll tell!’ Tell what? What is it you’ll tell?”

Everything was swimming before Tom. There is no telling what might have happened, now, but luckily the concern passed out of Aunt Polly’s face and she came to Tom’s relief without knowing it. She said:

“Sho! It’s that dreadful murder. I dream about it most every night myself. Sometimes I dream it’s me that done it.”

Mary said she had been affected much the same way. Sid seemed satisfied. Tom got out of the presence as quick as he plausibly could, and after that he complained of toothache for a week, and tied up his jaws every night. He never knew that Sid lay nightly watching, and frequently slipped the bandage free and then leaned on his elbow listening a good while at a time, and afterward slipped the bandage back to its place again. Tom’s distress of mind wore off gradually and the toothache grew irksome and was discarded. If Sid really managed to make anything out of Tom’s disjointed mutterings, he kept it to himself.

It seemed to Tom that his schoolmates never would get done holding inquests on dead cats, and thus keeping his trouble present to his mind. Sid noticed that Tom never was coroner at one of these inquiries, though it had been his habit to take the lead in all new enterprises; he noticed, too, that Tom never acted as a witness—and that was strange; and Sid did not overlook the fact that Tom even showed a marked aversion to these inquests, and always avoided them when he could. Sid marvelled, but said nothing. However, even inquests went out of vogue at last, and ceased to torture Tom’s conscience.

Every day or two, during this time of sorrow, Tom watched his opportunity and went to the little grated jail-window and smuggled such small comforts through to the “murderer” as he could get hold of. The jail was a trifling little brick den that stood in a marsh at the edge of the village, and no guards were afforded for it; indeed, it was seldom occupied. These offerings greatly helped to ease Tom’s conscience.

The villagers had a strong desire to tar-and-feather Injun Joe and ride him on a rail, for body-snatching, but so formidable was his character that nobody could be found who was willing to take the lead in the matter, so it was dropped. He had been careful to begin both of his inquest-statements with the fight, without confessing the grave-robbery that preceded it; therefore it was deemed wisest not to try the case in the courts at present.$kitap$, 720) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 11, $kitap$Chapter XII$kitap$, $kitap$One of the reasons why Tom’s mind had drifted away from its secret troubles was, that it had found a new and weighty matter to interest itself about. Becky Thatcher had stopped coming to school. Tom had struggled with his pride a few days, and tried to “whistle her down the wind,” but failed. He began to find himself hanging around her father’s house, nights, and feeling very miserable. She was ill. What if she should die! There was distraction in the thought. He no longer took an interest in war, nor even in piracy. The charm of life was gone; there was nothing but dreariness left. He put his hoop away, and his bat; there was no joy in them any more. His aunt was concerned. She began to try all manner of remedies on him. She was one of those people who are infatuated with patent medicines and all new-fangled methods of producing health or mending it. She was an inveterate experimenter in these things. When something fresh in this line came out she was in a fever, right away, to try it; not on herself, for she was never ailing, but on anybody else that came handy. She was a subscriber for all the “Health” periodicals and phrenological frauds; and the solemn ignorance they were inflated with was breath to her nostrils. All the “rot” they contained about ventilation, and how to go to bed, and how to get up, and what to eat, and what to drink, and how much exercise to take, and what frame of mind to keep one’s self in, and what sort of clothing to wear, was all gospel to her, and she never observed that her health-journals of the current month customarily upset everything they had recommended the month before. She was as simple-hearted and honest as the day was long, and so she was an easy victim. She gathered together her quack periodicals and her quack medicines, and thus armed with death, went about on her pale horse, metaphorically speaking, with “hell following after.” But she never suspected that she was not an angel of healing and the balm of Gilead in disguise, to the suffering neighbors.

The water treatment was new, now, and Tom’s low condition was a windfall to her. She had him out at daylight every morning, stood him up in the wood-shed and drowned him with a deluge of cold water; then she scrubbed him down with a towel like a file, and so brought him to; then she rolled him up in a wet sheet and put him away under blankets till she sweated his soul clean and “the yellow stains of it came through his pores”—as Tom said.

Yet notwithstanding all this, the boy grew more and more melancholy and pale and dejected. She added hot baths, sitz baths, shower baths, and plunges. The boy remained as dismal as a hearse. She began to assist the water with a slim oatmeal diet and blister-plasters. She calculated his capacity as she would a jug’s, and filled him up every day with quack cure-alls.

Tom had become indifferent to persecution by this time. This phase filled the old lady’s heart with consternation. This indifference must be broken up at any cost. Now she heard of Pain-killer for the first time. She ordered a lot at once. She tasted it and was filled with gratitude. It was simply fire in a liquid form. She dropped the water treatment and everything else, and pinned her faith to Pain-killer. She gave Tom a teaspoonful and watched with the deepest anxiety for the result. Her troubles were instantly at rest, her soul at peace again; for the “indifference” was broken up. The boy could not have shown a wilder, heartier interest, if she had built a fire under him.

Tom felt that it was time to wake up; this sort of life might be romantic enough, in his blighted condition, but it was getting to have too little sentiment and too much distracting variety about it. So he thought over various plans for relief, and finally hit upon that of professing to be fond of Pain-killer. He asked for it so often that he became a nuisance, and his aunt ended by telling him to help himself and quit bothering her. If it had been Sid, she would have had no misgivings to alloy her delight; but since it was Tom, she watched the bottle clandestinely. She found that the medicine did really diminish, but it did not occur to her that the boy was mending the health of a crack in the sitting-room floor with it.

One day Tom was in the act of dosing the crack when his aunt’s yellow cat came along, purring, eyeing the teaspoon avariciously, and begging for a taste. Tom said:

“Don’t ask for it unless you want it, Peter.”

But Peter signified that he did want it.

“You better make sure.”

Peter was sure.

“Now you’ve asked for it, and I’ll give it to you, because there ain’t anything mean about me; but if you find you don’t like it, you mustn’t blame anybody but your own self.”

Peter was agreeable. So Tom pried his mouth open and poured down the Pain-killer. Peter sprang a couple of yards in the air, and then delivered a war-whoop and set off round and round the room, banging against furniture, upsetting flower-pots, and making general havoc. Next he rose on his hind feet and pranced around, in a frenzy of enjoyment, with his head over his shoulder and his voice proclaiming his unappeasable happiness. Then he went tearing around the house again spreading chaos and destruction in his path. Aunt Polly entered in time to see him throw a few double summersets, deliver a final mighty hurrah, and sail through the open window, carrying the rest of the flower-pots with him. The old lady stood petrified with astonishment, peering over her glasses; Tom lay on the floor expiring with laughter.

“Tom, what on earth ails that cat?”

“I don’t know, aunt,” gasped the boy.

“Why, I never see anything like it. What did make him act so?”

“Deed I don’t know, Aunt Polly; cats always act so when they’re having a good time.”

“They do, do they?” There was something in the tone that made Tom apprehensive.

“Yes’m. That is, I believe they do.”

“You do?”

“Yes’m.”

The old lady was bending down, Tom watching, with interest emphasized by anxiety. Too late he divined her “drift.” The handle of the telltale tea-spoon was visible under the bed-valance. Aunt Polly took it, held it up. Tom winced, and dropped his eyes. Aunt Polly raised him by the usual handle—his ear—and cracked his head soundly with her thimble.

“Now, sir, what did you want to treat that poor dumb beast so, for?”

“I done it out of pity for him—because he hadn’t any aunt.”

“Hadn’t any aunt!—you numskull. What has that got to do with it?”

“Heaps. Because if he’d had one she’d a burnt him out herself! She’d a roasted his bowels out of him ’thout any more feeling than if he was a human!”

Aunt Polly felt a sudden pang of remorse. This was putting the thing in a new light; what was cruelty to a cat might be cruelty to a boy, too. She began to soften; she felt sorry. Her eyes watered a little, and she put her hand on Tom’s head and said gently:

“I was meaning for the best, Tom. And, Tom, it did do you good.”

Tom looked up in her face with just a perceptible twinkle peeping through his gravity.

“I know you was meaning for the best, aunty, and so was I with Peter. It done him good, too. I never see him get around so since—”

“Oh, go ’long with you, Tom, before you aggravate me again. And you try and see if you can’t be a good boy, for once, and you needn’t take any more medicine.”

Tom reached school ahead of time. It was noticed that this strange thing had been occurring every day latterly. And now, as usual of late, he hung about the gate of the schoolyard instead of playing with his comrades. He was sick, he said, and he looked it. He tried to seem to be looking everywhere but whither he really was looking—down the road. Presently Jeff Thatcher hove in sight, and Tom’s face lighted; he gazed a moment, and then turned sorrowfully away. When Jeff arrived, Tom accosted him; and “led up” warily to opportunities for remark about Becky, but the giddy lad never could see the bait. Tom watched and watched, hoping whenever a frisking frock came in sight, and hating the owner of it as soon as he saw she was not the right one. At last frocks ceased to appear, and he dropped hopelessly into the dumps; he entered the empty schoolhouse and sat down to suffer. Then one more frock passed in at the gate, and Tom’s heart gave a great bound. The next instant he was out, and “going on” like an Indian; yelling, laughing, chasing boys, jumping over the fence at risk of life and limb, throwing handsprings, standing on his head—doing all the heroic things he could conceive of, and keeping a furtive eye out, all the while, to see if Becky Thatcher was noticing. But she seemed to be unconscious of it all; she never looked. Could it be possible that she was not aware that he was there? He carried his exploits to her immediate vicinity; came war-whooping around, snatched a boy’s cap, hurled it to the roof of the schoolhouse, broke through a group of boys, tumbling them in every direction, and fell sprawling, himself, under Becky’s nose, almost upsetting her—and she turned, with her nose in the air, and he heard her say: “Mf! some people think they’re mighty smart—always showing off!”

Tom’s cheeks burned. He gathered himself up and sneaked off, crushed and crestfallen.$kitap$, 802) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 12, $kitap$Chapter XIII$kitap$, $kitap$Tom’s mind was made up now. He was gloomy and desperate. He was a forsaken, friendless boy, he said; nobody loved him; when they found out what they had driven him to, perhaps they would be sorry; he had tried to do right and get along, but they would not let him; since nothing would do them but to be rid of him, let it be so; and let them blame him for the consequences—why shouldn’t they? What right had the friendless to complain? Yes, they had forced him to it at last: he would lead a life of crime. There was no choice.

By this time he was far down Meadow Lane, and the bell for school to “take up” tinkled faintly upon his ear. He sobbed, now, to think he should never, never hear that old familiar sound any more—it was very hard, but it was forced on him; since he was driven out into the cold world, he must submit—but he forgave them. Then the sobs came thick and fast.

Just at this point he met his soul’s sworn comrade, Joe Harper—hard-eyed, and with evidently a great and dismal purpose in his heart. Plainly here were “two souls with but a single thought.” Tom, wiping his eyes with his sleeve, began to blubber out something about a resolution to escape from hard usage and lack of sympathy at home by roaming abroad into the great world never to return; and ended by hoping that Joe would not forget him.

But it transpired that this was a request which Joe had just been going to make of Tom, and had come to hunt him up for that purpose. His mother had whipped him for drinking some cream which he had never tasted and knew nothing about; it was plain that she was tired of him and wished him to go; if she felt that way, there was nothing for him to do but succumb; he hoped she would be happy, and never regret having driven her poor boy out into the unfeeling world to suffer and die.

As the two boys walked sorrowing along, they made a new compact to stand by each other and be brothers and never separate till death relieved them of their troubles. Then they began to lay their plans. Joe was for being a hermit, and living on crusts in a remote cave, and dying, some time, of cold and want and grief; but after listening to Tom, he conceded that there were some conspicuous advantages about a life of crime, and so he consented to be a pirate.

Three miles below St. Petersburg, at a point where the Mississippi River was a trifle over a mile wide, there was a long, narrow, wooded island, with a shallow bar at the head of it, and this offered well as a rendezvous. It was not inhabited; it lay far over toward the further shore, abreast a dense and almost wholly unpeopled forest. So Jackson’s Island was chosen. Who were to be the subjects of their piracies was a matter that did not occur to them. Then they hunted up Huckleberry Finn, and he joined them promptly, for all careers were one to him; he was indifferent. They presently separated to meet at a lonely spot on the river-bank two miles above the village at the favorite hour—which was midnight. There was a small log raft there which they meant to capture. Each would bring hooks and lines, and such provision as he could steal in the most dark and mysterious way—as became outlaws. And before the afternoon was done, they had all managed to enjoy the sweet glory of spreading the fact that pretty soon the town would “hear something.” All who got this vague hint were cautioned to “be mum and wait.”

About midnight Tom arrived with a boiled ham and a few trifles, and stopped in a dense undergrowth on a small bluff overlooking the meeting-place. It was starlight, and very still. The mighty river lay like an ocean at rest. Tom listened a moment, but no sound disturbed the quiet. Then he gave a low, distinct whistle. It was answered from under the bluff. Tom whistled twice more; these signals were answered in the same way. Then a guarded voice said:

“Who goes there?”

“Tom Sawyer, the Black Avenger of the Spanish Main. Name your names.”

“Huck Finn the Red-Handed, and Joe Harper the Terror of the Seas.” Tom had furnished these titles, from his favorite literature.

“’Tis well. Give the countersign.”

Two hoarse whispers delivered the same awful word simultaneously to the brooding night:

“Blood!”

Then Tom tumbled his ham over the bluff and let himself down after it, tearing both skin and clothes to some extent in the effort. There was an easy, comfortable path along the shore under the bluff, but it lacked the advantages of difficulty and danger so valued by a pirate.

The Terror of the Seas had brought a side of bacon, and had about worn himself out with getting it there. Finn the Red-Handed had stolen a skillet and a quantity of half-cured leaf tobacco, and had also brought a few corn-cobs to make pipes with. But none of the pirates smoked or “chewed” but himself. The Black Avenger of the Spanish Main said it would never do to start without some fire. That was a wise thought; matches were hardly known there in that day. They saw a fire smouldering upon a great raft a hundred yards above, and they went stealthily thither and helped themselves to a chunk. They made an imposing adventure of it, saying, “Hist!” every now and then, and suddenly halting with finger on lip; moving with hands on imaginary dagger-hilts; and giving orders in dismal whispers that if “the foe” stirred, to “let him have it to the hilt,” because “dead men tell no tales.” They knew well enough that the raftsmen were all down at the village laying in stores or having a spree, but still that was no excuse for their conducting this thing in an unpiratical way.

They shoved off, presently, Tom in command, Huck at the after oar and Joe at the forward. Tom stood amidships, gloomy-browed, and with folded arms, and gave his orders in a low, stern whisper:

“Luff, and bring her to the wind!”

“Aye-aye, sir!”

“Steady, steady-y-y-y!”

“Steady it is, sir!”

“Let her go off a point!”

“Point it is, sir!”

As the boys steadily and monotonously drove the raft toward mid-stream it was no doubt understood that these orders were given only for “style,” and were not intended to mean anything in particular.

“What sail’s she carrying?”

“Courses, tops’ls, and flying-jib, sir.”

“Send the r’yals up! Lay out aloft, there, half a dozen of ye—foretopmaststuns’l! Lively, now!”

“Aye-aye, sir!”

“Shake out that maintogalans’l! Sheets and braces! now my hearties!”

“Aye-aye, sir!”

“Hellum-a-lee—hard a port! Stand by to meet her when she comes! Port, port! Now, men! With a will! Stead-y-y-y!”

“Steady it is, sir!”

The raft drew beyond the middle of the river; the boys pointed her head right, and then lay on their oars. The river was not high, so there was not more than a two or three mile current. Hardly a word was said during the next three-quarters of an hour. Now the raft was passing before the distant town. Two or three glimmering lights showed where it lay, peacefully sleeping, beyond the vague vast sweep of star-gemmed water, unconscious of the tremendous event that was happening. The Black Avenger stood still with folded arms, “looking his last” upon the scene of his former joys and his later sufferings, and wishing “she” could see him now, abroad on the wild sea, facing peril and death with dauntless heart, going to his doom with a grim smile on his lips. It was but a small strain on his imagination to remove Jackson’s Island beyond eye-shot of the village, and so he “looked his last” with a broken and satisfied heart. The other pirates were looking their last, too; and they all looked so long that they came near letting the current drift them out of the range of the island. But they discovered the danger in time, and made shift to avert it. About two o’clock in the morning the raft grounded on the bar two hundred yards above the head of the island, and they waded back and forth until they had landed their freight. Part of the little raft’s belongings consisted of an old sail, and this they spread over a nook in the bushes for a tent to shelter their provisions; but they themselves would sleep in the open air in good weather, as became outlaws.

They built a fire against the side of a great log twenty or thirty steps within the sombre depths of the forest, and then cooked some bacon in the frying-pan for supper, and used up half of the corn “pone” stock they had brought. It seemed glorious sport to be feasting in that wild, free way in the virgin forest of an unexplored and uninhabited island, far from the haunts of men, and they said they never would return to civilization. The climbing fire lit up their faces and threw its ruddy glare upon the pillared tree-trunks of their forest temple, and upon the varnished foliage and festooning vines.

When the last crisp slice of bacon was gone, and the last allowance of corn pone devoured, the boys stretched themselves out on the grass, filled with contentment. They could have found a cooler place, but they would not deny themselves such a romantic feature as the roasting campfire.

“Ain’t it gay?” said Joe.

“It’s nuts!” said Tom. “What would the boys say if they could see us?”

“Say? Well, they’d just die to be here—hey, Hucky!”

“I reckon so,” said Huckleberry; “anyways, I’m suited. I don’t want nothing better’n this. I don’t ever get enough to eat, gen’ally—and here they can’t come and pick at a feller and bullyrag him so.”

“It’s just the life for me,” said Tom. “You don’t have to get up, mornings, and you don’t have to go to school, and wash, and all that blame foolishness. You see a pirate don’t have to do anything, Joe, when he’s ashore, but a hermit he has to be praying considerable, and then he don’t have any fun, anyway, all by himself that way.”

“Oh yes, that’s so,” said Joe, “but I hadn’t thought much about it, you know. I’d a good deal rather be a pirate, now that I’ve tried it.”

“You see,” said Tom, “people don’t go much on hermits, nowadays, like they used to in old times, but a pirate’s always respected. And a hermit’s got to sleep on the hardest place he can find, and put sackcloth and ashes on his head, and stand out in the rain, and—”

“What does he put sackcloth and ashes on his head for?” inquired Huck.

“I dono. But they’ve got to do it. Hermits always do. You’d have to do that if you was a hermit.”

“Dern’d if I would,” said Huck.

“Well, what would you do?”

“I dono. But I wouldn’t do that.”

“Why, Huck, you’d have to. How’d you get around it?”

“Why, I just wouldn’t stand it. I’d run away.”

“Run away! Well, you would be a nice old slouch of a hermit. You’d be a disgrace.”

The Red-Handed made no response, being better employed. He had finished gouging out a cob, and now he fitted a weed stem to it, loaded it with tobacco, and was pressing a coal to the charge and blowing a cloud of fragrant smoke—he was in the full bloom of luxurious contentment. The other pirates envied him this majestic vice, and secretly resolved to acquire it shortly. Presently Huck said:

“What does pirates have to do?”

Tom said:

“Oh, they have just a bully time—take ships and burn them, and get the money and bury it in awful places in their island where there’s ghosts and things to watch it, and kill everybody in the ships—make ’em walk a plank.”

“And they carry the women to the island,” said Joe; “they don’t kill the women.”

“No,” assented Tom, “they don’t kill the women—they’re too noble. And the women’s always beautiful, too.”

“And don’t they wear the bulliest clothes! Oh no! All gold and silver and di’monds,” said Joe, with enthusiasm.

“Who?” said Huck.

“Why, the pirates.”

Huck scanned his own clothing forlornly.

“I reckon I ain’t dressed fitten for a pirate,” said he, with a regretful pathos in his voice; “but I ain’t got none but these.”

But the other boys told him the fine clothes would come fast enough, after they should have begun their adventures. They made him understand that his poor rags would do to begin with, though it was customary for wealthy pirates to start with a proper wardrobe.

Gradually their talk died out and drowsiness began to steal upon the eyelids of the little waifs. The pipe dropped from the fingers of the Red-Handed, and he slept the sleep of the conscience-free and the weary. The Terror of the Seas and the Black Avenger of the Spanish Main had more difficulty in getting to sleep. They said their prayers inwardly, and lying down, since there was nobody there with authority to make them kneel and recite aloud; in truth, they had a mind not to say them at all, but they were afraid to proceed to such lengths as that, lest they might call down a sudden and special thunderbolt from heaven. Then at once they reached and hovered upon the imminent verge of sleep—but an intruder came, now, that would not “down.” It was conscience. They began to feel a vague fear that they had been doing wrong to run away; and next they thought of the stolen meat, and then the real torture came. They tried to argue it away by reminding conscience that they had purloined sweetmeats and apples scores of times; but conscience was not to be appeased by such thin plausibilities; it seemed to them, in the end, that there was no getting around the stubborn fact that taking sweetmeats was only “hooking,” while taking bacon and hams and such valuables was plain simple stealing—and there was a command against that in the Bible. So they inwardly resolved that so long as they remained in the business, their piracies should not again be sullied with the crime of stealing. Then conscience granted a truce, and these curiously inconsistent pirates fell peacefully to sleep.$kitap$, 1179) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 13, $kitap$Chapter XIV$kitap$, $kitap$When Tom awoke in the morning, he wondered where he was. He sat up and rubbed his eyes and looked around. Then he comprehended. It was the cool gray dawn, and there was a delicious sense of repose and peace in the deep pervading calm and silence of the woods. Not a leaf stirred; not a sound obtruded upon great Nature’s meditation. Beaded dewdrops stood upon the leaves and grasses. A white layer of ashes covered the fire, and a thin blue breath of smoke rose straight into the air. Joe and Huck still slept.

Now, far away in the woods a bird called; another answered; presently the hammering of a woodpecker was heard. Gradually the cool dim gray of the morning whitened, and as gradually sounds multiplied and life manifested itself. The marvel of Nature shaking off sleep and going to work unfolded itself to the musing boy. A little green worm came crawling over a dewy leaf, lifting two-thirds of his body into the air from time to time and “sniffing around,” then proceeding again—for he was measuring, Tom said; and when the worm approached him, of its own accord, he sat as still as a stone, with his hopes rising and falling, by turns, as the creature still came toward him or seemed inclined to go elsewhere; and when at last it considered a painful moment with its curved body in the air and then came decisively down upon Tom’s leg and began a journey over him, his whole heart was glad—for that meant that he was going to have a new suit of clothes—without the shadow of a doubt a gaudy piratical uniform. Now a procession of ants appeared, from nowhere in particular, and went about their labors; one struggled manfully by with a dead spider five times as big as itself in its arms, and lugged it straight up a tree-trunk. A brown spotted lady-bug climbed the dizzy height of a grass blade, and Tom bent down close to it and said, “Lady-bug, lady-bug, fly away home, your house is on fire, your children’s alone,” and she took wing and went off to see about it—which did not surprise the boy, for he knew of old that this insect was credulous about conflagrations, and he had practised upon its simplicity more than once. A tumblebug came next, heaving sturdily at its ball, and Tom touched the creature, to see it shut its legs against its body and pretend to be dead. The birds were fairly rioting by this time. A catbird, the Northern mocker, lit in a tree over Tom’s head, and trilled out her imitations of her neighbors in a rapture of enjoyment; then a shrill jay swept down, a flash of blue flame, and stopped on a twig almost within the boy’s reach, cocked his head to one side and eyed the strangers with a consuming curiosity; a gray squirrel and a big fellow of the “fox” kind came skurrying along, sitting up at intervals to inspect and chatter at the boys, for the wild things had probably never seen a human being before and scarcely knew whether to be afraid or not. All Nature was wide awake and stirring, now; long lances of sunlight pierced down through the dense foliage far and near, and a few butterflies came fluttering upon the scene.

Tom stirred up the other pirates and they all clattered away with a shout, and in a minute or two were stripped and chasing after and tumbling over each other in the shallow limpid water of the white sandbar. They felt no longing for the little village sleeping in the distance beyond the majestic waste of water. A vagrant current or a slight rise in the river had carried off their raft, but this only gratified them, since its going was something like burning the bridge between them and civilization.

They came back to camp wonderfully refreshed, glad-hearted, and ravenous; and they soon had the camp-fire blazing up again. Huck found a spring of clear cold water close by, and the boys made cups of broad oak or hickory leaves, and felt that water, sweetened with such a wildwood charm as that, would be a good enough substitute for coffee. While Joe was slicing bacon for breakfast, Tom and Huck asked him to hold on a minute; they stepped to a promising nook in the river-bank and threw in their lines; almost immediately they had reward. Joe had not had time to get impatient before they were back again with some handsome bass, a couple of sun-perch and a small catfish—provisions enough for quite a family. They fried the fish with the bacon, and were astonished; for no fish had ever seemed so delicious before. They did not know that the quicker a fresh-water fish is on the fire after he is caught the better he is; and they reflected little upon what a sauce open-air sleeping, open-air exercise, bathing, and a large ingredient of hunger make, too.

They lay around in the shade, after breakfast, while Huck had a smoke, and then went off through the woods on an exploring expedition. They tramped gayly along, over decaying logs, through tangled underbrush, among solemn monarchs of the forest, hung from their crowns to the ground with a drooping regalia of grape-vines. Now and then they came upon snug nooks carpeted with grass and jeweled with flowers.

They found plenty of things to be delighted with, but nothing to be astonished at. They discovered that the island was about three miles long and a quarter of a mile wide, and that the shore it lay closest to was only separated from it by a narrow channel hardly two hundred yards wide. They took a swim about every hour, so it was close upon the middle of the afternoon when they got back to camp. They were too hungry to stop to fish, but they fared sumptuously upon cold ham, and then threw themselves down in the shade to talk. But the talk soon began to drag, and then died. The stillness, the solemnity that brooded in the woods, and the sense of loneliness, began to tell upon the spirits of the boys. They fell to thinking. A sort of undefined longing crept upon them. This took dim shape, presently—it was budding homesickness. Even Finn the Red-Handed was dreaming of his doorsteps and empty hogsheads. But they were all ashamed of their weakness, and none was brave enough to speak his thought.

For some time, now, the boys had been dully conscious of a peculiar sound in the distance, just as one sometimes is of the ticking of a clock which he takes no distinct note of. But now this mysterious sound became more pronounced, and forced a recognition. The boys started, glanced at each other, and then each assumed a listening attitude. There was a long silence, profound and unbroken; then a deep, sullen boom came floating down out of the distance.

“What is it!” exclaimed Joe, under his breath.

“I wonder,” said Tom in a whisper.

“’Tain’t thunder,” said Huckleberry, in an awed tone, “becuz thunder—”

“Hark!” said Tom. “Listen—don’t talk.”

They waited a time that seemed an age, and then the same muffled boom troubled the solemn hush.

“Let’s go and see.”

They sprang to their feet and hurried to the shore toward the town. They parted the bushes on the bank and peered out over the water. The little steam ferry-boat was about a mile below the village, drifting with the current. Her broad deck seemed crowded with people. There were a great many skiffs rowing about or floating with the stream in the neighborhood of the ferryboat, but the boys could not determine what the men in them were doing. Presently a great jet of white smoke burst from the ferryboat’s side, and as it expanded and rose in a lazy cloud, that same dull throb of sound was borne to the listeners again.

“I know now!” exclaimed Tom; “somebody’s drownded!”

“That’s it!” said Huck; “they done that last summer, when Bill Turner got drownded; they shoot a cannon over the water, and that makes him come up to the top. Yes, and they take loaves of bread and put quicksilver in ’em and set ’em afloat, and wherever there’s anybody that’s drownded, they’ll float right there and stop.”

“Yes, I’ve heard about that,” said Joe. “I wonder what makes the bread do that.”

“Oh, it ain’t the bread, so much,” said Tom; “I reckon it’s mostly what they say over it before they start it out.”

“But they don’t say anything over it,” said Huck. “I’ve seen ’em and they don’t.”

“Well, that’s funny,” said Tom. “But maybe they say it to themselves. Of course they do. Anybody might know that.”

The other boys agreed that there was reason in what Tom said, because an ignorant lump of bread, uninstructed by an incantation, could not be expected to act very intelligently when set upon an errand of such gravity.

“By jings, I wish I was over there, now,” said Joe.

“I do too,” said Huck. “I’d give heaps to know who it is.”

The boys still listened and watched. Presently a revealing thought flashed through Tom’s mind, and he exclaimed:

“Boys, I know who’s drownded—it’s us!”

They felt like heroes in an instant. Here was a gorgeous triumph; they were missed; they were mourned; hearts were breaking on their account; tears were being shed; accusing memories of unkindness to these poor lost lads were rising up, and unavailing regrets and remorse were being indulged; and best of all, the departed were the talk of the whole town, and the envy of all the boys, as far as this dazzling notoriety was concerned. This was fine. It was worth while to be a pirate, after all.

As twilight drew on, the ferryboat went back to her accustomed business and the skiffs disappeared. The pirates returned to camp. They were jubilant with vanity over their new grandeur and the illustrious trouble they were making. They caught fish, cooked supper and ate it, and then fell to guessing at what the village was thinking and saying about them; and the pictures they drew of the public distress on their account were gratifying to look upon—from their point of view. But when the shadows of night closed them in, they gradually ceased to talk, and sat gazing into the fire, with their minds evidently wandering elsewhere. The excitement was gone, now, and Tom and Joe could not keep back thoughts of certain persons at home who were not enjoying this fine frolic as much as they were. Misgivings came; they grew troubled and unhappy; a sigh or two escaped, unawares. By and by Joe timidly ventured upon a roundabout “feeler” as to how the others might look upon a return to civilization—not right now, but—

Tom withered him with derision! Huck, being uncommitted as yet, joined in with Tom, and the waverer quickly “explained,” and was glad to get out of the scrape with as little taint of chicken-hearted home-sickness clinging to his garments as he could. Mutiny was effectually laid to rest for the moment.

As the night deepened, Huck began to nod, and presently to snore. Joe followed next. Tom lay upon his elbow motionless, for some time, watching the two intently. At last he got up cautiously, on his knees, and went searching among the grass and the flickering reflections flung by the campfire. He picked up and inspected several large semi-cylinders of the thin white bark of a sycamore, and finally chose two which seemed to suit him. Then he knelt by the fire and painfully wrote something upon each of these with his “red keel”; one he rolled up and put in his jacket pocket, and the other he put in Joe’s hat and removed it to a little distance from the owner. And he also put into the hat certain schoolboy treasures of almost inestimable value—among them a lump of chalk, an India-rubber ball, three fishhooks, and one of that kind of marbles known as a “sure ’nough crystal.” Then he tiptoed his way cautiously among the trees till he felt that he was out of hearing, and straightway broke into a keen run in the direction of the sandbar.$kitap$, 1007) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 14, $kitap$Chapter XV$kitap$, $kitap$A few minutes later Tom was in the shoal water of the bar, wading toward the Illinois shore. Before the depth reached his middle he was halfway over; the current would permit no more wading, now, so he struck out confidently to swim the remaining hundred yards. He swam quartering upstream, but still was swept downward rather faster than he had expected. However, he reached the shore finally, and drifted along till he found a low place and drew himself out. He put his hand on his jacket pocket, found his piece of bark safe, and then struck through the woods, following the shore, with streaming garments. Shortly before ten o’clock he came out into an open place opposite the village, and saw the ferryboat lying in the shadow of the trees and the high bank. Everything was quiet under the blinking stars. He crept down the bank, watching with all his eyes, slipped into the water, swam three or four strokes and climbed into the skiff that did “yawl” duty at the boat’s stern. He laid himself down under the thwarts and waited, panting.

Presently the cracked bell tapped and a voice gave the order to “cast off.” A minute or two later the skiff’s head was standing high up, against the boat’s swell, and the voyage was begun. Tom felt happy in his success, for he knew it was the boat’s last trip for the night. At the end of a long twelve or fifteen minutes the wheels stopped, and Tom slipped overboard and swam ashore in the dusk, landing fifty yards downstream, out of danger of possible stragglers.

He flew along unfrequented alleys, and shortly found himself at his aunt’s back fence. He climbed over, approached the “ell,” and looked in at the sitting-room window, for a light was burning there. There sat Aunt Polly, Sid, Mary, and Joe Harper’s mother, grouped together, talking. They were by the bed, and the bed was between them and the door. Tom went to the door and began to softly lift the latch; then he pressed gently and the door yielded a crack; he continued pushing cautiously, and quaking every time it creaked, till he judged he might squeeze through on his knees; so he put his head through and began, warily.

“What makes the candle blow so?” said Aunt Polly. Tom hurried up. “Why, that door’s open, I believe. Why, of course it is. No end of strange things now. Go ’long and shut it, Sid.”

Tom disappeared under the bed just in time. He lay and “breathed” himself for a time, and then crept to where he could almost touch his aunt’s foot.

“But as I was saying,” said Aunt Polly, “he warn’t bad, so to say—only misch_ee_vous. Only just giddy, and harum-scarum, you know. He warn’t any more responsible than a colt. He never meant any harm, and he was the best-hearted boy that ever was”—and she began to cry.

“It was just so with my Joe—always full of his devilment, and up to every kind of mischief, but he was just as unselfish and kind as he could be—and laws bless me, to think I went and whipped him for taking that cream, never once recollecting that I throwed it out myself because it was sour, and I never to see him again in this world, never, never, never, poor abused boy!” And Mrs. Harper sobbed as if her heart would break.

“I hope Tom’s better off where he is,” said Sid, “but if he’d been better in some ways—”

“Sid!” Tom felt the glare of the old lady’s eye, though he could not see it. “Not a word against my Tom, now that he’s gone! God’ll take care of him—never you trouble _your_self, sir! Oh, Mrs. Harper, I don’t know how to give him up! I don’t know how to give him up! He was such a comfort to me, although he tormented my old heart out of me, ’most.”

“The Lord giveth and the Lord hath taken away—Blessed be the name of the Lord! But it’s so hard—Oh, it’s so hard! Only last Saturday my Joe busted a firecracker right under my nose and I knocked him sprawling. Little did I know then, how soon—Oh, if it was to do over again I’d hug him and bless him for it.”

“Yes, yes, yes, I know just how you feel, Mrs. Harper, I know just exactly how you feel. No longer ago than yesterday noon, my Tom took and filled the cat full of Pain-killer, and I did think the cretur would tear the house down. And God forgive me, I cracked Tom’s head with my thimble, poor boy, poor dead boy. But he’s out of all his troubles now. And the last words I ever heard him say was to reproach—”

But this memory was too much for the old lady, and she broke entirely down. Tom was snuffling, now, himself—and more in pity of himself than anybody else. He could hear Mary crying, and putting in a kindly word for him from time to time. He began to have a nobler opinion of himself than ever before. Still, he was sufficiently touched by his aunt’s grief to long to rush out from under the bed and overwhelm her with joy—and the theatrical gorgeousness of the thing appealed strongly to his nature, too, but he resisted and lay still.

He went on listening, and gathered by odds and ends that it was conjectured at first that the boys had got drowned while taking a swim; then the small raft had been missed; next, certain boys said the missing lads had promised that the village should “hear something” soon; the wise-heads had “put this and that together” and decided that the lads had gone off on that raft and would turn up at the next town below, presently; but toward noon the raft had been found, lodged against the Missouri shore some five or six miles below the village—and then hope perished; they must be drowned, else hunger would have driven them home by nightfall if not sooner. It was believed that the search for the bodies had been a fruitless effort merely because the drowning must have occurred in mid-channel, since the boys, being good swimmers, would otherwise have escaped to shore. This was Wednesday night. If the bodies continued missing until Sunday, all hope would be given over, and the funerals would be preached on that morning. Tom shuddered.

Mrs. Harper gave a sobbing goodnight and turned to go. Then with a mutual impulse the two bereaved women flung themselves into each other’s arms and had a good, consoling cry, and then parted. Aunt Polly was tender far beyond her wont, in her goodnight to Sid and Mary. Sid snuffled a bit and Mary went off crying with all her heart.

Aunt Polly knelt down and prayed for Tom so touchingly, so appealingly, and with such measureless love in her words and her old trembling voice, that he was weltering in tears again, long before she was through.

He had to keep still long after she went to bed, for she kept making broken-hearted ejaculations from time to time, tossing unrestfully, and turning over. But at last she was still, only moaning a little in her sleep. Now the boy stole out, rose gradually by the bedside, shaded the candle-light with his hand, and stood regarding her. His heart was full of pity for her. He took out his sycamore scroll and placed it by the candle. But something occurred to him, and he lingered considering. His face lighted with a happy solution of his thought; he put the bark hastily in his pocket. Then he bent over and kissed the faded lips, and straightway made his stealthy exit, latching the door behind him.

He threaded his way back to the ferry landing, found nobody at large there, and walked boldly on board the boat, for he knew she was tenantless except that there was a watchman, who always turned in and slept like a graven image. He untied the skiff at the stern, slipped into it, and was soon rowing cautiously upstream. When he had pulled a mile above the village, he started quartering across and bent himself stoutly to his work. He hit the landing on the other side neatly, for this was a familiar bit of work to him. He was moved to capture the skiff, arguing that it might be considered a ship and therefore legitimate prey for a pirate, but he knew a thorough search would be made for it and that might end in revelations. So he stepped ashore and entered the woods.

He sat down and took a long rest, torturing himself meanwhile to keep awake, and then started warily down the home-stretch. The night was far spent. It was broad daylight before he found himself fairly abreast the island bar. He rested again until the sun was well up and gilding the great river with its splendor, and then he plunged into the stream. A little later he paused, dripping, upon the threshold of the camp, and heard Joe say:

“No, Tom’s true-blue, Huck, and he’ll come back. He won’t desert. He knows that would be a disgrace to a pirate, and Tom’s too proud for that sort of thing. He’s up to something or other. Now I wonder what?”

“Well, the things is ours, anyway, ain’t they?”

“Pretty near, but not yet, Huck. The writing says they are if he ain’t back here to breakfast.”

“Which he is!” exclaimed Tom, with fine dramatic effect, stepping grandly into camp.

A sumptuous breakfast of bacon and fish was shortly provided, and as the boys set to work upon it, Tom recounted (and adorned) his adventures. They were a vain and boastful company of heroes when the tale was done. Then Tom hid himself away in a shady nook to sleep till noon, and the other pirates got ready to fish and explore.$kitap$, 795) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 15, $kitap$Chapter XVI$kitap$, $kitap$After dinner all the gang turned out to hunt for turtle eggs on the bar. They went about poking sticks into the sand, and when they found a soft place they went down on their knees and dug with their hands. Sometimes they would take fifty or sixty eggs out of one hole. They were perfectly round white things a trifle smaller than an English walnut. They had a famous fried-egg feast that night, and another on Friday morning.

After breakfast they went whooping and prancing out on the bar, and chased each other round and round, shedding clothes as they went, until they were naked, and then continued the frolic far away up the shoal water of the bar, against the stiff current, which latter tripped their legs from under them from time to time and greatly increased the fun. And now and then they stooped in a group and splashed water in each other’s faces with their palms, gradually approaching each other, with averted faces to avoid the strangling sprays, and finally gripping and struggling till the best man ducked his neighbor, and then they all went under in a tangle of white legs and arms and came up blowing, sputtering, laughing, and gasping for breath at one and the same time.

When they were well exhausted, they would run out and sprawl on the dry, hot sand, and lie there and cover themselves up with it, and by and by break for the water again and go through the original performance once more. Finally it occurred to them that their naked skin represented flesh-colored “tights” very fairly; so they drew a ring in the sand and had a circus—with three clowns in it, for none would yield this proudest post to his neighbor.

Next they got their marbles and played “knucks” and “ringtaw” and “keeps” till that amusement grew stale. Then Joe and Huck had another swim, but Tom would not venture, because he found that in kicking off his trousers he had kicked his string of rattlesnake rattles off his ankle, and he wondered how he had escaped cramp so long without the protection of this mysterious charm. He did not venture again until he had found it, and by that time the other boys were tired and ready to rest. They gradually wandered apart, dropped into the “dumps,” and fell to gazing longingly across the wide river to where the village lay drowsing in the sun. Tom found himself writing “BECKY” in the sand with his big toe; he scratched it out, and was angry with himself for his weakness. But he wrote it again, nevertheless; he could not help it. He erased it once more and then took himself out of temptation by driving the other boys together and joining them.

But Joe’s spirits had gone down almost beyond resurrection. He was so homesick that he could hardly endure the misery of it. The tears lay very near the surface. Huck was melancholy, too. Tom was downhearted, but tried hard not to show it. He had a secret which he was not ready to tell, yet, but if this mutinous depression was not broken up soon, he would have to bring it out. He said, with a great show of cheerfulness:

“I bet there’s been pirates on this island before, boys. We’ll explore it again. They’ve hid treasures here somewhere. How’d you feel to light on a rotten chest full of gold and silver—hey?”

But it roused only faint enthusiasm, which faded out, with no reply. Tom tried one or two other seductions; but they failed, too. It was discouraging work. Joe sat poking up the sand with a stick and looking very gloomy. Finally he said:

“Oh, boys, let’s give it up. I want to go home. It’s so lonesome.”

“Oh no, Joe, you’ll feel better by and by,” said Tom. “Just think of the fishing that’s here.”

“I don’t care for fishing. I want to go home.”

“But, Joe, there ain’t such another swimming-place anywhere.”

“Swimming’s no good. I don’t seem to care for it, somehow, when there ain’t anybody to say I sha’n’t go in. I mean to go home.”

“Oh, shucks! Baby! You want to see your mother, I reckon.”

“Yes, I do want to see my mother—and you would, too, if you had one. I ain’t any more baby than you are.” And Joe snuffled a little.

“Well, we’ll let the crybaby go home to his mother, won’t we, Huck? Poor thing—does it want to see its mother? And so it shall. You like it here, don’t you, Huck? We’ll stay, won’t we?”

Huck said, “Y-e-s”—without any heart in it.

“I’ll never speak to you again as long as I live,” said Joe, rising. “There now!” And he moved moodily away and began to dress himself.

“Who cares!” said Tom. “Nobody wants you to. Go ’long home and get laughed at. Oh, you’re a nice pirate. Huck and me ain’t crybabies. We’ll stay, won’t we, Huck? Let him go if he wants to. I reckon we can get along without him, per’aps.”

But Tom was uneasy, nevertheless, and was alarmed to see Joe go sullenly on with his dressing. And then it was discomforting to see Huck eying Joe’s preparations so wistfully, and keeping up such an ominous silence. Presently, without a parting word, Joe began to wade off toward the Illinois shore. Tom’s heart began to sink. He glanced at Huck. Huck could not bear the look, and dropped his eyes. Then he said:

“I want to go, too, Tom. It was getting so lonesome anyway, and now it’ll be worse. Let’s us go, too, Tom.”

“I won’t! You can all go, if you want to. I mean to stay.”

“Tom, I better go.”

“Well, go ’long—who’s hendering you.”

Huck began to pick up his scattered clothes. He said:

“Tom, I wisht you’d come, too. Now you think it over. We’ll wait for you when we get to shore.”

“Well, you’ll wait a blame long time, that’s all.”

Huck started sorrowfully away, and Tom stood looking after him, with a strong desire tugging at his heart to yield his pride and go along too. He hoped the boys would stop, but they still waded slowly on. It suddenly dawned on Tom that it was become very lonely and still. He made one final struggle with his pride, and then darted after his comrades, yelling:

“Wait! Wait! I want to tell you something!”

They presently stopped and turned around. When he got to where they were, he began unfolding his secret, and they listened moodily till at last they saw the “point” he was driving at, and then they set up a warwhoop of applause and said it was “splendid!” and said if he had told them at first, they wouldn’t have started away. He made a plausible excuse; but his real reason had been the fear that not even the secret would keep them with him any very great length of time, and so he had meant to hold it in reserve as a last seduction.

The lads came gayly back and went at their sports again with a will, chattering all the time about Tom’s stupendous plan and admiring the genius of it. After a dainty egg and fish dinner, Tom said he wanted to learn to smoke, now. Joe caught at the idea and said he would like to try, too. So Huck made pipes and filled them. These novices had never smoked anything before but cigars made of grapevine, and they “bit” the tongue, and were not considered manly anyway.

Now they stretched themselves out on their elbows and began to puff, charily, and with slender confidence. The smoke had an unpleasant taste, and they gagged a little, but Tom said:

“Why, it’s just as easy! If I’d a knowed this was all, I’d a learnt long ago.”

“So would I,” said Joe. “It’s just nothing.”

“Why, many a time I’ve looked at people smoking, and thought well I wish I could do that; but I never thought I could,” said Tom.

“That’s just the way with me, hain’t it, Huck? You’ve heard me talk just that way—haven’t you, Huck? I’ll leave it to Huck if I haven’t.”

“Yes—heaps of times,” said Huck.

“Well, I have too,” said Tom; “oh, hundreds of times. Once down by the slaughter-house. Don’t you remember, Huck? Bob Tanner was there, and Johnny Miller, and Jeff Thatcher, when I said it. Don’t you remember, Huck, ’bout me saying that?”

“Yes, that’s so,” said Huck. “That was the day after I lost a white alley. No, ’twas the day before.”

“There—I told you so,” said Tom. “Huck recollects it.”

“I bleeve I could smoke this pipe all day,” said Joe. “I don’t feel sick.”

“Neither do I,” said Tom. “I could smoke it all day. But I bet you Jeff Thatcher couldn’t.”

“Jeff Thatcher! Why, he’d keel over just with two draws. Just let him try it once. He’d see!”

“I bet he would. And Johnny Miller—I wish could see Johnny Miller tackle it once.”

“Oh, don’t I!” said Joe. “Why, I bet you Johnny Miller couldn’t any more do this than nothing. Just one little snifter would fetch him.”

“’Deed it would, Joe. Say—I wish the boys could see us now.”

“So do I.”

“Say—boys, don’t say anything about it, and some time when they’re around, I’ll come up to you and say, ‘Joe, got a pipe? I want a smoke.’ And you’ll say, kind of careless like, as if it warn’t anything, you’ll say, ‘Yes, I got my old pipe, and another one, but my tobacker ain’t very good.’ And I’ll say, ‘Oh, that’s all right, if it’s strong enough.’ And then you’ll out with the pipes, and we’ll light up just as ca’m, and then just see ’em look!”

“By jings, that’ll be gay, Tom! I wish it was now!”

“So do I! And when we tell ’em we learned when we was off pirating, won’t they wish they’d been along?”

“Oh, I reckon not! I’ll just bet they will!”

So the talk ran on. But presently it began to flag a trifle, and grow disjointed. The silences widened; the expectoration marvellously increased. Every pore inside the boys’ cheeks became a spouting fountain; they could scarcely bail out the cellars under their tongues fast enough to prevent an inundation; little overflowings down their throats occurred in spite of all they could do, and sudden retchings followed every time. Both boys were looking very pale and miserable, now. Joe’s pipe dropped from his nerveless fingers. Tom’s followed. Both fountains were going furiously and both pumps bailing with might and main. Joe said feebly:

“I’ve lost my knife. I reckon I better go and find it.”

Tom said, with quivering lips and halting utterance:

“I’ll help you. You go over that way and I’ll hunt around by the spring. No, you needn’t come, Huck—we can find it.”

So Huck sat down again, and waited an hour. Then he found it lonesome, and went to find his comrades. They were wide apart in the woods, both very pale, both fast asleep. But something informed him that if they had had any trouble they had got rid of it.

They were not talkative at supper that night. They had a humble look, and when Huck prepared his pipe after the meal and was going to prepare theirs, they said no, they were not feeling very well—something they ate at dinner had disagreed with them.

About midnight Joe awoke, and called the boys. There was a brooding oppressiveness in the air that seemed to bode something. The boys huddled themselves together and sought the friendly companionship of the fire, though the dull dead heat of the breathless atmosphere was stifling. They sat still, intent and waiting. The solemn hush continued. Beyond the light of the fire everything was swallowed up in the blackness of darkness. Presently there came a quivering glow that vaguely revealed the foliage for a moment and then vanished. By and by another came, a little stronger. Then another. Then a faint moan came sighing through the branches of the forest and the boys felt a fleeting breath upon their cheeks, and shuddered with the fancy that the Spirit of the Night had gone by. There was a pause. Now a weird flash turned night into day and showed every little grassblade, separate and distinct, that grew about their feet. And it showed three white, startled faces, too. A deep peal of thunder went rolling and tumbling down the heavens and lost itself in sullen rumblings in the distance. A sweep of chilly air passed by, rustling all the leaves and snowing the flaky ashes broadcast about the fire. Another fierce glare lit up the forest and an instant crash followed that seemed to rend the treetops right over the boys’ heads. They clung together in terror, in the thick gloom that followed. A few big raindrops fell pattering upon the leaves.

“Quick! boys, go for the tent!” exclaimed Tom.

They sprang away, stumbling over roots and among vines in the dark, no two plunging in the same direction. A furious blast roared through the trees, making everything sing as it went. One blinding flash after another came, and peal on peal of deafening thunder. And now a drenching rain poured down and the rising hurricane drove it in sheets along the ground. The boys cried out to each other, but the roaring wind and the booming thunderblasts drowned their voices utterly. However, one by one they straggled in at last and took shelter under the tent, cold, scared, and streaming with water; but to have company in misery seemed something to be grateful for. They could not talk, the old sail flapped so furiously, even if the other noises would have allowed them. The tempest rose higher and higher, and presently the sail tore loose from its fastenings and went winging away on the blast. The boys seized each others’ hands and fled, with many tumblings and bruises, to the shelter of a great oak that stood upon the riverbank. Now the battle was at its highest. Under the ceaseless conflagration of lightning that flamed in the skies, everything below stood out in cleancut and shadowless distinctness: the bending trees, the billowy river, white with foam, the driving spray of spumeflakes, the dim outlines of the high bluffs on the other side, glimpsed through the drifting cloudrack and the slanting veil of rain. Every little while some giant tree yielded the fight and fell crashing through the younger growth; and the unflagging thunderpeals came now in ear-splitting explosive bursts, keen and sharp, and unspeakably appalling. The storm culminated in one matchless effort that seemed likely to tear the island to pieces, burn it up, drown it to the treetops, blow it away, and deafen every creature in it, all at one and the same moment. It was a wild night for homeless young heads to be out in.

But at last the battle was done, and the forces retired with weaker and weaker threatenings and grumblings, and peace resumed her sway. The boys went back to camp, a good deal awed; but they found there was still something to be thankful for, because the great sycamore, the shelter of their beds, was a ruin, now, blasted by the lightnings, and they were not under it when the catastrophe happened.

Everything in camp was drenched, the campfire as well; for they were but heedless lads, like their generation, and had made no provision against rain. Here was matter for dismay, for they were soaked through and chilled. They were eloquent in their distress; but they presently discovered that the fire had eaten so far up under the great log it had been built against (where it curved upward and separated itself from the ground), that a handbreadth or so of it had escaped wetting; so they patiently wrought until, with shreds and bark gathered from the under sides of sheltered logs, they coaxed the fire to burn again. Then they piled on great dead boughs till they had a roaring furnace, and were gladhearted once more. They dried their boiled ham and had a feast, and after that they sat by the fire and expanded and glorified their midnight adventure until morning, for there was not a dry spot to sleep on, anywhere around.

As the sun began to steal in upon the boys, drowsiness came over them, and they went out on the sandbar and lay down to sleep. They got scorched out by and by, and drearily set about getting breakfast. After the meal they felt rusty, and stiff-jointed, and a little homesick once more. Tom saw the signs, and fell to cheering up the pirates as well as he could. But they cared nothing for marbles, or circus, or swimming, or anything. He reminded them of the imposing secret, and raised a ray of cheer. While it lasted, he got them interested in a new device. This was to knock off being pirates, for a while, and be Indians for a change. They were attracted by this idea; so it was not long before they were stripped, and striped from head to heel with black mud, like so many zebras—all of them chiefs, of course—and then they went tearing through the woods to attack an English settlement.

By and by they separated into three hostile tribes, and darted upon each other from ambush with dreadful warwhoops, and killed and scalped each other by thousands. It was a gory day. Consequently it was an extremely satisfactory one.

They assembled in camp toward suppertime, hungry and happy; but now a difficulty arose—hostile Indians could not break the bread of hospitality together without first making peace, and this was a simple impossibility without smoking a pipe of peace. There was no other process that ever they had heard of. Two of the savages almost wished they had remained pirates. However, there was no other way; so with such show of cheerfulness as they could muster they called for the pipe and took their whiff as it passed, in due form.

And behold, they were glad they had gone into savagery, for they had gained something; they found that they could now smoke a little without having to go and hunt for a lost knife; they did not get sick enough to be seriously uncomfortable. They were not likely to fool away this high promise for lack of effort. No, they practised cautiously, after supper, with right fair success, and so they spent a jubilant evening. They were prouder and happier in their new acquirement than they would have been in the scalping and skinning of the Six Nations. We will leave them to smoke and chatter and brag, since we have no further use for them at present.$kitap$, 1529) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 16, $kitap$Chapter XVII$kitap$, $kitap$But there was no hilarity in the little town that same tranquil Saturday afternoon. The Harpers, and Aunt Polly’s family, were being put into mourning, with great grief and many tears. An unusual quiet possessed the village, although it was ordinarily quiet enough, in all conscience. The villagers conducted their concerns with an absent air, and talked little; but they sighed often. The Saturday holiday seemed a burden to the children. They had no heart in their sports, and gradually gave them up.

In the afternoon Becky Thatcher found herself moping about the deserted schoolhouse yard, and feeling very melancholy. But she found nothing there to comfort her. She soliloquized:

“Oh, if I only had a brass andiron-knob again! But I haven’t got anything now to remember him by.” And she choked back a little sob.

Presently she stopped, and said to herself:

“It was right here. Oh, if it was to do over again, I wouldn’t say that—I wouldn’t say it for the whole world. But he’s gone now; I’ll never, never, never see him any more.”

This thought broke her down, and she wandered away, with tears rolling down her cheeks. Then quite a group of boys and girls—playmates of Tom’s and Joe’s—came by, and stood looking over the paling fence and talking in reverent tones of how Tom did so-and-so the last time they saw him, and how Joe said this and that small trifle (pregnant with awful prophecy, as they could easily see now!)—and each speaker pointed out the exact spot where the lost lads stood at the time, and then added something like “and I was a-standing just so—just as I am now, and as if you was him—I was as close as that—and he smiled, just this way—and then something seemed to go all over me, like—awful, you know—and I never thought what it meant, of course, but I can see now!”

Then there was a dispute about who saw the dead boys last in life, and many claimed that dismal distinction, and offered evidences, more or less tampered with by the witness; and when it was ultimately decided who did see the departed last, and exchanged the last words with them, the lucky parties took upon themselves a sort of sacred importance, and were gaped at and envied by all the rest. One poor chap, who had no other grandeur to offer, said with tolerably manifest pride in the remembrance:

“Well, Tom Sawyer he licked me once.”

But that bid for glory was a failure. Most of the boys could say that, and so that cheapened the distinction too much. The group loitered away, still recalling memories of the lost heroes, in awed voices.

When the Sunday-school hour was finished, the next morning, the bell began to toll, instead of ringing in the usual way. It was a very still Sabbath, and the mournful sound seemed in keeping with the musing hush that lay upon nature. The villagers began to gather, loitering a moment in the vestibule to converse in whispers about the sad event. But there was no whispering in the house; only the funereal rustling of dresses as the women gathered to their seats disturbed the silence there. None could remember when the little church had been so full before. There was finally a waiting pause, an expectant dumbness, and then Aunt Polly entered, followed by Sid and Mary, and they by the Harper family, all in deep black, and the whole congregation, the old minister as well, rose reverently and stood until the mourners were seated in the front pew. There was another communing silence, broken at intervals by muffled sobs, and then the minister spread his hands abroad and prayed. A moving hymn was sung, and the text followed: “I am the Resurrection and the Life.”

As the service proceeded, the clergyman drew such pictures of the graces, the winning ways, and the rare promise of the lost lads that every soul there, thinking he recognized these pictures, felt a pang in remembering that he had persistently blinded himself to them always before, and had as persistently seen only faults and flaws in the poor boys. The minister related many a touching incident in the lives of the departed, too, which illustrated their sweet, generous natures, and the people could easily see, now, how noble and beautiful those episodes were, and remembered with grief that at the time they occurred they had seemed rank rascalities, well deserving of the cowhide. The congregation became more and more moved, as the pathetic tale went on, till at last the whole company broke down and joined the weeping mourners in a chorus of anguished sobs, the preacher himself giving way to his feelings, and crying in the pulpit.

There was a rustle in the gallery, which nobody noticed; a moment later the church door creaked; the minister raised his streaming eyes above his handkerchief, and stood transfixed! First one and then another pair of eyes followed the minister’s, and then almost with one impulse the congregation rose and stared while the three dead boys came marching up the aisle, Tom in the lead, Joe next, and Huck, a ruin of drooping rags, sneaking sheepishly in the rear! They had been hid in the unused gallery listening to their own funeral sermon!

Aunt Polly, Mary, and the Harpers threw themselves upon their restored ones, smothered them with kisses and poured out thanksgivings, while poor Huck stood abashed and uncomfortable, not knowing exactly what to do or where to hide from so many unwelcoming eyes. He wavered, and started to slink away, but Tom seized him and said:

“Aunt Polly, it ain’t fair. Somebody’s got to be glad to see Huck.”

“And so they shall. I’m glad to see him, poor motherless thing!” And the loving attentions Aunt Polly lavished upon him were the one thing capable of making him more uncomfortable than he was before.

Suddenly the minister shouted at the top of his voice: “Praise God from whom all blessings flow—sing!—and put your hearts in it!”

And they did. Old Hundred swelled up with a triumphant burst, and while it shook the rafters Tom Sawyer the Pirate looked around upon the envying juveniles about him and confessed in his heart that this was the proudest moment of his life.

As the “sold” congregation trooped out they said they would almost be willing to be made ridiculous again to hear Old Hundred sung like that once more.

Tom got more cuffs and kisses that day—according to Aunt Polly’s varying moods—than he had earned before in a year; and he hardly knew which expressed the most gratefulness to God and affection for himself.$kitap$, 559) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 17, $kitap$Chapter XVIII$kitap$, $kitap$That was Tom’s great secret—the scheme to return home with his brother pirates and attend their own funerals. They had paddled over to the Missouri shore on a log, at dusk on Saturday, landing five or six miles below the village; they had slept in the woods at the edge of the town till nearly daylight, and had then crept through back lanes and alleys and finished their sleep in the gallery of the church among a chaos of invalided benches.

At breakfast, Monday morning, Aunt Polly and Mary were very loving to Tom, and very attentive to his wants. There was an unusual amount of talk. In the course of it Aunt Polly said:

“Well, I don’t say it wasn’t a fine joke, Tom, to keep everybody suffering ’most a week so you boys had a good time, but it is a pity you could be so hard-hearted as to let me suffer so. If you could come over on a log to go to your funeral, you could have come over and give me a hint some way that you warn’t dead, but only run off.”

“Yes, you could have done that, Tom,” said Mary; “and I believe you would if you had thought of it.”

“Would you, Tom?” said Aunt Polly, her face lighting wistfully. “Say, now, would you, if you’d thought of it?”

“I—well, I don’t know. ’Twould ’a’ spoiled everything.”

“Tom, I hoped you loved me that much,” said Aunt Polly, with a grieved tone that discomforted the boy. “It would have been something if you’d cared enough to think of it, even if you didn’t do it.”

“Now, auntie, that ain’t any harm,” pleaded Mary; “it’s only Tom’s giddy way—he is always in such a rush that he never thinks of anything.”

“More’s the pity. Sid would have thought. And Sid would have come and done it, too. Tom, you’ll look back, some day, when it’s too late, and wish you’d cared a little more for me when it would have cost you so little.”

“Now, auntie, you know I do care for you,” said Tom.

“I’d know it better if you acted more like it.”

“I wish now I’d thought,” said Tom, with a repentant tone; “but I dreamt about you, anyway. That’s something, ain’t it?”

“It ain’t much—a cat does that much—but it’s better than nothing. What did you dream?”

“Why, Wednesday night I dreamt that you was sitting over there by the bed, and Sid was sitting by the woodbox, and Mary next to him.”

“Well, so we did. So we always do. I’m glad your dreams could take even that much trouble about us.”

“And I dreamt that Joe Harper’s mother was here.”

“Why, she was here! Did you dream any more?”

“Oh, lots. But it’s so dim, now.”

“Well, try to recollect—can’t you?”

“Somehow it seems to me that the wind—the wind blowed the—the—”

“Try harder, Tom! The wind did blow something. Come!”

Tom pressed his fingers on his forehead an anxious minute, and then said:

“I’ve got it now! I’ve got it now! It blowed the candle!”

“Mercy on us! Go on, Tom—go on!”

“And it seems to me that you said, ‘Why, I believe that that door—’”

“Go on, Tom!”

“Just let me study a moment—just a moment. Oh, yes—you said you believed the door was open.”

“As I’m sitting here, I did! Didn’t I, Mary! Go on!”

“And then—and then—well I won’t be certain, but it seems like as if you made Sid go and—and—”

“Well? Well? What did I make him do, Tom? What did I make him do?”

“You made him—you—Oh, you made him shut it.”

“Well, for the land’s sake! I never heard the beat of that in all my days! Don’t tell me there ain’t anything in dreams, any more. Sereny Harper shall know of this before I’m an hour older. I’d like to see her get around this with her rubbage ’bout superstition. Go on, Tom!”

“Oh, it’s all getting just as bright as day, now. Next you said I warn’t bad, only mischeevous and harum-scarum, and not any more responsible than—than—I think it was a colt, or something.”

“And so it was! Well, goodness gracious! Go on, Tom!”

“And then you began to cry.”

“So I did. So I did. Not the first time, neither. And then—”

“Then Mrs. Harper she began to cry, and said Joe was just the same, and she wished she hadn’t whipped him for taking cream when she’d throwed it out her own self—”

“Tom! The sperrit was upon you! You was a prophesying—that’s what you was doing! Land alive, go on, Tom!”

“Then Sid he said—he said—”

“I don’t think I said anything,” said Sid.

“Yes you did, Sid,” said Mary.

“Shut your heads and let Tom go on! What did he say, Tom?”

“He said—I think he said he hoped I was better off where I was gone to, but if I’d been better sometimes—”

“There, d’you hear that! It was his very words!”

“And you shut him up sharp.”

“I lay I did! There must ’a’ been an angel there. There was an angel there, somewheres!”

“And Mrs. Harper told about Joe scaring her with a firecracker, and you told about Peter and the Pain-killer—”

“Just as true as I live!”

“And then there was a whole lot of talk ’bout dragging the river for us, and ’bout having the funeral Sunday, and then you and old Miss Harper hugged and cried, and she went.”

“It happened just so! It happened just so, as sure as I’m a-sitting in these very tracks. Tom, you couldn’t told it more like if you’d ’a’ seen it! And then what? Go on, Tom!”

“Then I thought you prayed for me—and I could see you and hear every word you said. And you went to bed, and I was so sorry that I took and wrote on a piece of sycamore bark, ‘We ain’t dead—we are only off being pirates,’ and put it on the table by the candle; and then you looked so good, laying there asleep, that I thought I went and leaned over and kissed you on the lips.”

“Did you, Tom, did you! I just forgive you everything for that!” And she seized the boy in a crushing embrace that made him feel like the guiltiest of villains.

“It was very kind, even though it was only a—dream,” Sid soliloquized just audibly.

“Shut up, Sid! A body does just the same in a dream as he’d do if he was awake. Here’s a big Milum apple I’ve been saving for you, Tom, if you was ever found again—now go ’long to school. I’m thankful to the good God and Father of us all I’ve got you back, that’s long-suffering and merciful to them that believe on Him and keep His word, though goodness knows I’m unworthy of it, but if only the worthy ones got His blessings and had His hand to help them over the rough places, there’s few enough would smile here or ever enter into His rest when the long night comes. Go ’long Sid, Mary, Tom—take yourselves off—you’ve hendered me long enough.”

The children left for school, and the old lady to call on Mrs. Harper and vanquish her realism with Tom’s marvellous dream. Sid had better judgment than to utter the thought that was in his mind as he left the house. It was this: “Pretty thin—as long a dream as that, without any mistakes in it!”

What a hero Tom was become, now! He did not go skipping and prancing, but moved with a dignified swagger as became a pirate who felt that the public eye was on him. And indeed it was; he tried not to seem to see the looks or hear the remarks as he passed along, but they were food and drink to him. Smaller boys than himself flocked at his heels, as proud to be seen with him, and tolerated by him, as if he had been the drummer at the head of a procession or the elephant leading a menagerie into town. Boys of his own size pretended not to know he had been away at all; but they were consuming with envy, nevertheless. They would have given anything to have that swarthy sun-tanned skin of his, and his glittering notoriety; and Tom would not have parted with either for a circus.

At school the children made so much of him and of Joe, and delivered such eloquent admiration from their eyes, that the two heroes were not long in becoming insufferably “stuck-up.” They began to tell their adventures to hungry listeners—but they only began; it was not a thing likely to have an end, with imaginations like theirs to furnish material. And finally, when they got out their pipes and went serenely puffing around, the very summit of glory was reached.

Tom decided that he could be independent of Becky Thatcher now. Glory was sufficient. He would live for glory. Now that he was distinguished, maybe she would be wanting to “make up.” Well, let her—she should see that he could be as indifferent as some other people. Presently she arrived. Tom pretended not to see her. He moved away and joined a group of boys and girls and began to talk. Soon he observed that she was tripping gayly back and forth with flushed face and dancing eyes, pretending to be busy chasing schoolmates, and screaming with laughter when she made a capture; but he noticed that she always made her captures in his vicinity, and that she seemed to cast a conscious eye in his direction at such times, too. It gratified all the vicious vanity that was in him; and so, instead of winning him, it only “set him up” the more and made him the more diligent to avoid betraying that he knew she was about. Presently she gave over skylarking, and moved irresolutely about, sighing once or twice and glancing furtively and wistfully toward Tom. Then she observed that now Tom was talking more particularly to Amy Lawrence than to any one else. She felt a sharp pang and grew disturbed and uneasy at once. She tried to go away, but her feet were treacherous, and carried her to the group instead. She said to a girl almost at Tom’s elbow—with sham vivacity:

“Why, Mary Austin! you bad girl, why didn’t you come to Sunday-school?”

“I did come—didn’t you see me?”

“Why, no! Did you? Where did you sit?”

“I was in Miss Peters’ class, where I always go. I saw you.”

“Did you? Why, it’s funny I didn’t see you. I wanted to tell you about the picnic.”

“Oh, that’s jolly. Who’s going to give it?”

“My ma’s going to let me have one.”

“Oh, goody; I hope she’ll let me come.”

“Well, she will. The picnic’s for me. She’ll let anybody come that I want, and I want you.”

“That’s ever so nice. When is it going to be?”

“By and by. Maybe about vacation.”

“Oh, won’t it be fun! You going to have all the girls and boys?”

“Yes, every one that’s friends to me—or wants to be”; and she glanced ever so furtively at Tom, but he talked right along to Amy Lawrence about the terrible storm on the island, and how the lightning tore the great sycamore tree “all to flinders” while he was “standing within three feet of it.”

“Oh, may I come?” said Grace Miller.

“Yes.”

“And me?” said Sally Rogers.

“Yes.”

“And me, too?” said Susy Harper. “And Joe?”

“Yes.”

And so on, with clapping of joyful hands till all the group had begged for invitations but Tom and Amy. Then Tom turned coolly away, still talking, and took Amy with him. Becky’s lips trembled and the tears came to her eyes; she hid these signs with a forced gayety and went on chattering, but the life had gone out of the picnic, now, and out of everything else; she got away as soon as she could and hid herself and had what her sex call “a good cry.” Then she sat moody, with wounded pride, till the bell rang. She roused up, now, with a vindictive cast in her eye, and gave her plaited tails a shake and said she knew what she’d do.

At recess Tom continued his flirtation with Amy with jubilant self-satisfaction. And he kept drifting about to find Becky and lacerate her with the performance. At last he spied her, but there was a sudden falling of his mercury. She was sitting cosily on a little bench behind the schoolhouse looking at a picture-book with Alfred Temple—and so absorbed were they, and their heads so close together over the book, that they did not seem to be conscious of anything in the world besides. Jealousy ran red-hot through Tom’s veins. He began to hate himself for throwing away the chance Becky had offered for a reconciliation. He called himself a fool, and all the hard names he could think of. He wanted to cry with vexation. Amy chatted happily along, as they walked, for her heart was singing, but Tom’s tongue had lost its function. He did not hear what Amy was saying, and whenever she paused expectantly he could only stammer an awkward assent, which was as often misplaced as otherwise. He kept drifting to the rear of the schoolhouse, again and again, to sear his eyeballs with the hateful spectacle there. He could not help it. And it maddened him to see, as he thought he saw, that Becky Thatcher never once suspected that he was even in the land of the living. But she did see, nevertheless; and she knew she was winning her fight, too, and was glad to see him suffer as she had suffered.

Amy’s happy prattle became intolerable. Tom hinted at things he had to attend to; things that must be done; and time was fleeting. But in vain—the girl chirped on. Tom thought, “Oh, hang her, ain’t I ever going to get rid of her?” At last he must be attending to those things—and she said artlessly that she would be “around” when school let out. And he hastened away, hating her for it.

“Any other boy!” Tom thought, grating his teeth. “Any boy in the whole town but that Saint Louis smarty that thinks he dresses so fine and is aristocracy! Oh, all right, I licked you the first day you ever saw this town, mister, and I’ll lick you again! You just wait till I catch you out! I’ll just take and—”

And he went through the motions of thrashing an imaginary boy—pummelling the air, and kicking and gouging. “Oh, you do, do you? You holler ’nough, do you? Now, then, let that learn you!” And so the imaginary flogging was finished to his satisfaction.

Tom fled home at noon. His conscience could not endure any more of Amy’s grateful happiness, and his jealousy could bear no more of the other distress. Becky resumed her picture inspections with Alfred, but as the minutes dragged along and no Tom came to suffer, her triumph began to cloud and she lost interest; gravity and absentmindedness followed, and then melancholy; two or three times she pricked up her ear at a footstep, but it was a false hope; no Tom came. At last she grew entirely miserable and wished she hadn’t carried it so far. When poor Alfred, seeing that he was losing her, he did not know how, kept exclaiming: “Oh, here’s a jolly one! look at this!” she lost patience at last, and said, “Oh, don’t bother me! I don’t care for them!” and burst into tears, and got up and walked away.

Alfred dropped alongside and was going to try to comfort her, but she said:

“Go away and leave me alone, can’t you! I hate you!”

So the boy halted, wondering what he could have done—for she had said she would look at pictures all through the nooning—and she walked on, crying. Then Alfred went musing into the deserted schoolhouse. He was humiliated and angry. He easily guessed his way to the truth—the girl had simply made a convenience of him to vent her spite upon Tom Sawyer. He was far from hating Tom the less when this thought occurred to him. He wished there was some way to get that boy into trouble without much risk to himself. Tom’s spelling-book fell under his eye. Here was his opportunity. He gratefully opened to the lesson for the afternoon and poured ink upon the page.

Becky, glancing in at a window behind him at the moment, saw the act, and moved on, without discovering herself. She started homeward, now, intending to find Tom and tell him; Tom would be thankful and their troubles would be healed. Before she was half way home, however, she had changed her mind. The thought of Tom’s treatment of her when she was talking about her picnic came scorching back and filled her with shame. She resolved to let him get whipped on the damaged spelling-book’s account, and to hate him forever, into the bargain.$kitap$, 1346) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 18, $kitap$Chapter XIX$kitap$, $kitap$Tom arrived at home in a dreary mood, and the first thing his aunt said to him showed him that he had brought his sorrows to an unpromising market:

“Tom, I’ve a notion to skin you alive!”

“Auntie, what have I done?”

“Well, you’ve done enough. Here I go over to Sereny Harper, like an old softy, expecting I’m going to make her believe all that rubbage about that dream, when lo and behold you she’d found out from Joe that you was over here and heard all the talk we had that night. Tom, I don’t know what is to become of a boy that will act like that. It makes me feel so bad to think you could let me go to Sereny Harper and make such a fool of myself and never say a word.”

This was a new aspect of the thing. His smartness of the morning had seemed to Tom a good joke before, and very ingenious. It merely looked mean and shabby now. He hung his head and could not think of anything to say for a moment. Then he said:

“Auntie, I wish I hadn’t done it—but I didn’t think.”

“Oh, child, you never think. You never think of anything but your own selfishness. You could think to come all the way over here from Jackson’s Island in the night to laugh at our troubles, and you could think to fool me with a lie about a dream; but you couldn’t ever think to pity us and save us from sorrow.”

“Auntie, I know now it was mean, but I didn’t mean to be mean. I didn’t, honest. And besides, I didn’t come over here to laugh at you that night.”

“What did you come for, then?”

“It was to tell you not to be uneasy about us, because we hadn’t got drownded.”

“Tom, Tom, I would be the thankfullest soul in this world if I could believe you ever had as good a thought as that, but you know you never did—and I know it, Tom.”

“Indeed and ’deed I did, auntie—I wish I may never stir if I didn’t.”

“Oh, Tom, don’t lie—don’t do it. It only makes things a hundred times worse.”

“It ain’t a lie, auntie; it’s the truth. I wanted to keep you from grieving—that was all that made me come.”

“I’d give the whole world to believe that—it would cover up a power of sins, Tom. I’d ’most be glad you’d run off and acted so bad. But it ain’t reasonable; because, why didn’t you tell me, child?”

“Why, you see, when you got to talking about the funeral, I just got all full of the idea of our coming and hiding in the church, and I couldn’t somehow bear to spoil it. So I just put the bark back in my pocket and kept mum.”

“What bark?”

“The bark I had wrote on to tell you we’d gone pirating. I wish, now, you’d waked up when I kissed you—I do, honest.”

The hard lines in his aunt’s face relaxed and a sudden tenderness dawned in her eyes.

“Did you kiss me, Tom?”

“Why, yes, I did.”

“Are you sure you did, Tom?”

“Why, yes, I did, auntie—certain sure.”

“What did you kiss me for, Tom?”

“Because I loved you so, and you laid there moaning and I was so sorry.”

The words sounded like truth. The old lady could not hide a tremor in her voice when she said:

“Kiss me again, Tom!—and be off with you to school, now, and don’t bother me any more.”

The moment he was gone, she ran to a closet and got out the ruin of a jacket which Tom had gone pirating in. Then she stopped, with it in her hand, and said to herself:

“No, I don’t dare. Poor boy, I reckon he’s lied about it—but it’s a blessed, blessed lie, there’s such a comfort come from it. I hope the Lord—I know the Lord will forgive him, because it was such good-heartedness in him to tell it. But I don’t want to find out it’s a lie. I won’t look.”

She put the jacket away, and stood by musing a minute. Twice she put out her hand to take the garment again, and twice she refrained. Once more she ventured, and this time she fortified herself with the thought: “It’s a good lie—it’s a good lie—I won’t let it grieve me.” So she sought the jacket pocket. A moment later she was reading Tom’s piece of bark through flowing tears and saying: “I could forgive the boy, now, if he’d committed a million sins!”$kitap$, 344) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 19, $kitap$Chapter XX$kitap$, $kitap$There was something about Aunt Polly’s manner, when she kissed Tom, that swept away his low spirits and made him lighthearted and happy again. He started to school and had the luck of coming upon Becky Thatcher at the head of Meadow Lane. His mood always determined his manner. Without a moment’s hesitation he ran to her and said:

“I acted mighty mean today, Becky, and I’m so sorry. I won’t ever, ever do that way again, as long as ever I live—please make up, won’t you?”

The girl stopped and looked him scornfully in the face:

“I’ll thank you to keep yourself to yourself, Mr. Thomas Sawyer. I’ll never speak to you again.”

She tossed her head and passed on. Tom was so stunned that he had not even presence of mind enough to say “Who cares, Miss Smarty?” until the right time to say it had gone by. So he said nothing. But he was in a fine rage, nevertheless. He moped into the schoolyard wishing she were a boy, and imagining how he would trounce her if she were. He presently encountered her and delivered a stinging remark as he passed. She hurled one in return, and the angry breach was complete. It seemed to Becky, in her hot resentment, that she could hardly wait for school to “take in,” she was so impatient to see Tom flogged for the injured spelling-book. If she had had any lingering notion of exposing Alfred Temple, Tom’s offensive fling had driven it entirely away.

Poor girl, she did not know how fast she was nearing trouble herself. The master, Mr. Dobbins, had reached middle age with an unsatisfied ambition. The darling of his desires was, to be a doctor, but poverty had decreed that he should be nothing higher than a village schoolmaster. Every day he took a mysterious book out of his desk and absorbed himself in it at times when no classes were reciting. He kept that book under lock and key. There was not an urchin in school but was perishing to have a glimpse of it, but the chance never came. Every boy and girl had a theory about the nature of that book; but no two theories were alike, and there was no way of getting at the facts in the case. Now, as Becky was passing by the desk, which stood near the door, she noticed that the key was in the lock! It was a precious moment. She glanced around; found herself alone, and the next instant she had the book in her hands. The titlepage—Professor Somebody’s Anatomy—carried no information to her mind; so she began to turn the leaves. She came at once upon a handsomely engraved and colored frontispiece—a human figure, stark naked. At that moment a shadow fell on the page and Tom Sawyer stepped in at the door and caught a glimpse of the picture. Becky snatched at the book to close it, and had the hard luck to tear the pictured page half down the middle. She thrust the volume into the desk, turned the key, and burst out crying with shame and vexation.

“Tom Sawyer, you are just as mean as you can be, to sneak up on a person and look at what they’re looking at.”

“How could I know you was looking at anything?”

“You ought to be ashamed of yourself, Tom Sawyer; you know you’re going to tell on me, and oh, what shall I do, what shall I do! I’ll be whipped, and I never was whipped in school.”

Then she stamped her little foot and said:

“Be so mean if you want to! I know something that’s going to happen. You just wait and you’ll see! Hateful, hateful, hateful!”—and she flung out of the house with a new explosion of crying.

Tom stood still, rather flustered by this onslaught. Presently he said to himself:

“What a curious kind of a fool a girl is! Never been licked in school! Shucks! What’s a licking! That’s just like a girl—they’re so thin-skinned and chicken-hearted. Well, of course I ain’t going to tell old Dobbins on this little fool, because there’s other ways of getting even on her, that ain’t so mean; but what of it? Old Dobbins will ask who it was tore his book. Nobody’ll answer. Then he’ll do just the way he always does—ask first one and then t’other, and when he comes to the right girl he’ll know it, without any telling. Girls’ faces always tell on them. They ain’t got any backbone. She’ll get licked. Well, it’s a kind of a tight place for Becky Thatcher, because there ain’t any way out of it.” Tom conned the thing a moment longer, and then added: “All right, though; she’d like to see me in just such a fix—let her sweat it out!”

Tom joined the mob of skylarking scholars outside. In a few moments the master arrived and school “took in.” Tom did not feel a strong interest in his studies. Every time he stole a glance at the girls’ side of the room Becky’s face troubled him. Considering all things, he did not want to pity her, and yet it was all he could do to help it. He could get up no exultation that was really worthy the name. Presently the spelling-book discovery was made, and Tom’s mind was entirely full of his own matters for a while after that. Becky roused up from her lethargy of distress and showed good interest in the proceedings. She did not expect that Tom could get out of his trouble by denying that he spilt the ink on the book himself; and she was right. The denial only seemed to make the thing worse for Tom. Becky supposed she would be glad of that, and she tried to believe she was glad of it, but she found she was not certain. When the worst came to the worst, she had an impulse to get up and tell on Alfred Temple, but she made an effort and forced herself to keep still—because, said she to herself, “he’ll tell about me tearing the picture sure. I wouldn’t say a word, not to save his life!”

Tom took his whipping and went back to his seat not at all broken-hearted, for he thought it was possible that he had unknowingly upset the ink on the spelling-book himself, in some skylarking bout—he had denied it for form’s sake and because it was custom, and had stuck to the denial from principle.

A whole hour drifted by, the master sat nodding in his throne, the air was drowsy with the hum of study. By and by, Mr. Dobbins straightened himself up, yawned, then unlocked his desk, and reached for his book, but seemed undecided whether to take it out or leave it. Most of the pupils glanced up languidly, but there were two among them that watched his movements with intent eyes. Mr. Dobbins fingered his book absently for a while, then took it out and settled himself in his chair to read! Tom shot a glance at Becky. He had seen a hunted and helpless rabbit look as she did, with a gun levelled at its head. Instantly he forgot his quarrel with her. Quick—something must be done! done in a flash, too! But the very imminence of the emergency paralyzed his invention. Good!—he had an inspiration! He would run and snatch the book, spring through the door and fly. But his resolution shook for one little instant, and the chance was lost—the master opened the volume. If Tom only had the wasted opportunity back again! Too late. There was no help for Becky now, he said. The next moment the master faced the school. Every eye sank under his gaze. There was that in it which smote even the innocent with fear. There was silence while one might count ten—the master was gathering his wrath. Then he spoke: “Who tore this book?”

There was not a sound. One could have heard a pin drop. The stillness continued; the master searched face after face for signs of guilt.

“Benjamin Rogers, did you tear this book?”

A denial. Another pause.

“Joseph Harper, did you?”

Another denial. Tom’s uneasiness grew more and more intense under the slow torture of these proceedings. The master scanned the ranks of boys—considered a while, then turned to the girls:

“Amy Lawrence?”

A shake of the head.

“Gracie Miller?”

The same sign.

“Susan Harper, did you do this?”

Another negative. The next girl was Becky Thatcher. Tom was trembling from head to foot with excitement and a sense of the hopelessness of the situation.

“Rebecca Thatcher” [Tom glanced at her face—it was white with terror]—“did you tear—no, look me in the face” [her hands rose in appeal]—“did you tear this book?”

A thought shot like lightning through Tom’s brain. He sprang to his feet and shouted—“I done it!”

The school stared in perplexity at this incredible folly. Tom stood a moment, to gather his dismembered faculties; and when he stepped forward to go to his punishment the surprise, the gratitude, the adoration that shone upon him out of poor Becky’s eyes seemed pay enough for a hundred floggings. Inspired by the splendor of his own act, he took without an outcry the most merciless flaying that even Mr. Dobbins had ever administered; and also received with indifference the added cruelty of a command to remain two hours after school should be dismissed—for he knew who would wait for him outside till his captivity was done, and not count the tedious time as loss, either.

Tom went to bed that night planning vengeance against Alfred Temple; for with shame and repentance Becky had told him all, not forgetting her own treachery; but even the longing for vengeance had to give way, soon, to pleasanter musings, and he fell asleep at last with Becky’s latest words lingering dreamily in his ear—

“Tom, how could you be so noble!”$kitap$, 798) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 20, $kitap$Chapter XXI$kitap$, $kitap$Vacation was approaching. The schoolmaster, always severe, grew severer and more exacting than ever, for he wanted the school to make a good showing on “Examination” day. His rod and his ferule were seldom idle now—at least among the smaller pupils. Only the biggest boys, and young ladies of eighteen and twenty, escaped lashing. Mr. Dobbins’ lashings were very vigorous ones, too; for although he carried, under his wig, a perfectly bald and shiny head, he had only reached middle age, and there was no sign of feebleness in his muscle. As the great day approached, all the tyranny that was in him came to the surface; he seemed to take a vindictive pleasure in punishing the least shortcomings. The consequence was, that the smaller boys spent their days in terror and suffering and their nights in plotting revenge. They threw away no opportunity to do the master a mischief. But he kept ahead all the time. The retribution that followed every vengeful success was so sweeping and majestic that the boys always retired from the field badly worsted. At last they conspired together and hit upon a plan that promised a dazzling victory. They swore in the signpainter’s boy, told him the scheme, and asked his help. He had his own reasons for being delighted, for the master boarded in his father’s family and had given the boy ample cause to hate him. The master’s wife would go on a visit to the country in a few days, and there would be nothing to interfere with the plan; the master always prepared himself for great occasions by getting pretty well fuddled, and the signpainter’s boy said that when the dominie had reached the proper condition on Examination Evening he would “manage the thing” while he napped in his chair; then he would have him awakened at the right time and hurried away to school.

In the fulness of time the interesting occasion arrived. At eight in the evening the schoolhouse was brilliantly lighted, and adorned with wreaths and festoons of foliage and flowers. The master sat throned in his great chair upon a raised platform, with his blackboard behind him. He was looking tolerably mellow. Three rows of benches on each side and six rows in front of him were occupied by the dignitaries of the town and by the parents of the pupils. To his left, back of the rows of citizens, was a spacious temporary platform upon which were seated the scholars who were to take part in the exercises of the evening; rows of small boys, washed and dressed to an intolerable state of discomfort; rows of gawky big boys; snowbanks of girls and young ladies clad in lawn and muslin and conspicuously conscious of their bare arms, their grandmothers’ ancient trinkets, their bits of pink and blue ribbon and the flowers in their hair. All the rest of the house was filled with non-participating scholars.

The exercises began. A very little boy stood up and sheepishly recited, “You’d scarce expect one of my age to speak in public on the stage,” etc.—accompanying himself with the painfully exact and spasmodic gestures which a machine might have used—supposing the machine to be a trifle out of order. But he got through safely, though cruelly scared, and got a fine round of applause when he made his manufactured bow and retired.

A little shamefaced girl lisped, “Mary had a little lamb,” etc., performed a compassion-inspiring curtsy, got her meed of applause, and sat down flushed and happy.

Tom Sawyer stepped forward with conceited confidence and soared into the unquenchable and indestructible “Give me liberty or give me death” speech, with fine fury and frantic gesticulation, and broke down in the middle of it. A ghastly stage-fright seized him, his legs quaked under him and he was like to choke. True, he had the manifest sympathy of the house but he had the house’s silence, too, which was even worse than its sympathy. The master frowned, and this completed the disaster. Tom struggled awhile and then retired, utterly defeated. There was a weak attempt at applause, but it died early.

“The Boy Stood on the Burning Deck” followed; also “The Assyrian Came Down,” and other declamatory gems. Then there were reading exercises, and a spelling fight. The meagre Latin class recited with honor. The prime feature of the evening was in order, now—original “compositions” by the young ladies. Each in her turn stepped forward to the edge of the platform, cleared her throat, held up her manuscript (tied with dainty ribbon), and proceeded to read, with labored attention to “expression” and punctuation. The themes were the same that had been illuminated upon similar occasions by their mothers before them, their grandmothers, and doubtless all their ancestors in the female line clear back to the Crusades. “Friendship” was one; “Memories of Other Days”; “Religion in History”; “Dream Land”; “The Advantages of Culture”; “Forms of Political Government Compared and Contrasted”; “Melancholy”; “Filial Love”; “Heart Longings,” etc., etc.

A prevalent feature in these compositions was a nursed and petted melancholy; another was a wasteful and opulent gush of “fine language”; another was a tendency to lug in by the ears particularly prized words and phrases until they were worn entirely out; and a peculiarity that conspicuously marked and marred them was the inveterate and intolerable sermon that wagged its crippled tail at the end of each and every one of them. No matter what the subject might be, a brainracking effort was made to squirm it into some aspect or other that the moral and religious mind could contemplate with edification. The glaring insincerity of these sermons was not sufficient to compass the banishment of the fashion from the schools, and it is not sufficient today; it never will be sufficient while the world stands, perhaps. There is no school in all our land where the young ladies do not feel obliged to close their compositions with a sermon; and you will find that the sermon of the most frivolous and the least religious girl in the school is always the longest and the most relentlessly pious. But enough of this. Homely truth is unpalatable.

Let us return to the “Examination.” The first composition that was read was one entitled “Is this, then, Life?” Perhaps the reader can endure an extract from it:

“In the common walks of life, with what delightful emotions does the youthful mind look forward to some anticipated scene of festivity! Imagination is busy sketching rose-tinted pictures of joy. In fancy, the voluptuous votary of fashion sees herself amid the festive throng, ‘the observed of all observers.’ Her graceful form, arrayed in snowy robes, is whirling through the mazes of the joyous dance; her eye is brightest, her step is lightest in the gay assembly.

“In such delicious fancies time quickly glides by, and the welcome hour arrives for her entrance into the Elysian world, of which she has had such bright dreams. How fairy-like does everything appear to her enchanted vision! Each new scene is more charming than the last. But after a while she finds that beneath this goodly exterior, all is vanity, the flattery which once charmed her soul, now grates harshly upon her ear; the ballroom has lost its charms; and with wasted health and imbittered heart, she turns away with the conviction that earthly pleasures cannot satisfy the longings of the soul!”

And so forth and so on. There was a buzz of gratification from time to time during the reading, accompanied by whispered ejaculations of “How sweet!” “How eloquent!” “So true!” etc., and after the thing had closed with a peculiarly afflicting sermon the applause was enthusiastic.

Then arose a slim, melancholy girl, whose face had the “interesting” paleness that comes of pills and indigestion, and read a “poem.” Two stanzas of it will do:

“A MISSOURI MAIDEN’S FAREWELL TO ALABAMA

“Alabama, goodbye! I love thee well! But yet for a while do I leave thee now! Sad, yes, sad thoughts of thee my heart doth swell, And burning recollections throng my brow! For I have wandered through thy flowery woods; Have roamed and read near Tallapoosa’s stream; Have listened to Tallassee’s warring floods, And wooed on Coosa’s side Aurora’s beam.

“Yet shame I not to bear an o’erfull heart, Nor blush to turn behind my tearful eyes; ’Tis from no stranger land I now must part, ’Tis to no strangers left I yield these sighs. Welcome and home were mine within this State, Whose vales I leave—whose spires fade fast from me And cold must be mine eyes, and heart, and tête, When, dear Alabama! they turn cold on thee!”

There were very few there who knew what “tête” meant, but the poem was very satisfactory, nevertheless.

Next appeared a dark-complexioned, black-eyed, black-haired young lady, who paused an impressive moment, assumed a tragic expression, and began to read in a measured, solemn tone:

A VISION

Dark and tempestuous was night. Around the throne on high not a single star quivered; but the deep intonations of the heavy thunder constantly vibrated upon the ear; whilst the terrific lightning revelled in angry mood through the cloudy chambers of heaven, seeming to scorn the power exerted over its terror by the illustrious Franklin! Even the boisterous winds unanimously came forth from their mystic homes, and blustered about as if to enhance by their aid the wildness of the scene.

At such a time, so dark, so dreary, for human sympathy my very spirit sighed; but instead thereof,

‘My dearest friend, my counsellor, my comforter and guide—
My joy in grief, my second bliss in joy,’ came to my side.

She moved like one of those bright beings pictured in the sunny walks of fancy’s Eden by the romantic and young, a queen of beauty unadorned save by her own transcendent loveliness. So soft was her step, it failed to make even a sound, and but for the magical thrill imparted by her genial touch, as other unobtrusive beauties, she would have glided away unperceived—unsought. A strange sadness rested upon her features, like icy tears upon the robe of December, as she pointed to the contending elements without, and bade me contemplate the two beings presented.

This nightmare occupied some ten pages of manuscript and wound up with a sermon so destructive of all hope to non-Presbyterians that it took the first prize. This composition was considered to be the very finest effort of the evening. The mayor of the village, in delivering the prize to the author of it, made a warm speech in which he said that it was by far the most “eloquent” thing he had ever listened to, and that Daniel Webster himself might well be proud of it.

It may be remarked, in passing, that the number of compositions in which the word “beauteous” was over-fondled, and human experience referred to as “life’s page,” was up to the usual average.

Now the master, mellow almost to the verge of geniality, put his chair aside, turned his back to the audience, and began to draw a map of America on the blackboard, to exercise the geography class upon. But he made a sad business of it with his unsteady hand, and a smothered titter rippled over the house. He knew what the matter was, and set himself to right it. He sponged out lines and remade them; but he only distorted them more than ever, and the tittering was more pronounced. He threw his entire attention upon his work, now, as if determined not to be put down by the mirth. He felt that all eyes were fastened upon him; he imagined he was succeeding, and yet the tittering continued; it even manifestly increased. And well it might. There was a garret above, pierced with a scuttle over his head; and down through this scuttle came a cat, suspended around the haunches by a string; she had a rag tied about her head and jaws to keep her from mewing; as she slowly descended she curved upward and clawed at the string, she swung downward and clawed at the intangible air. The tittering rose higher and higher—the cat was within six inches of the absorbed teacher’s head—down, down, a little lower, and she grabbed his wig with her desperate claws, clung to it, and was snatched up into the garret in an instant with her trophy still in her possession! And how the light did blaze abroad from the master’s bald pate—for the signpainter’s boy had gilded it!

That broke up the meeting. The boys were avenged. Vacation had come.

[*] NOTE:—The pretended “compositions” quoted in this chapter are taken without alteration from a volume entitled “Prose and Poetry, by a Western Lady”—but they are exactly and precisely after the schoolgirl pattern, and hence are much happier than any mere imitations could be.$kitap$, 1096) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 21, $kitap$Chapter XXII$kitap$, $kitap$Tom joined the new order of Cadets of Temperance, being attracted by the showy character of their “regalia.” He promised to abstain from smoking, chewing, and profanity as long as he remained a member. Now he found out a new thing—namely, that to promise not to do a thing is the surest way in the world to make a body want to go and do that very thing. Tom soon found himself tormented with a desire to drink and swear; the desire grew to be so intense that nothing but the hope of a chance to display himself in his red sash kept him from withdrawing from the order. Fourth of July was coming; but he soon gave that up—gave it up before he had worn his shackles over forty-eight hours—and fixed his hopes upon old Judge Frazer, justice of the peace, who was apparently on his deathbed and would have a big public funeral, since he was so high an official. During three days Tom was deeply concerned about the Judge’s condition and hungry for news of it. Sometimes his hopes ran high—so high that he would venture to get out his regalia and practise before the looking-glass. But the Judge had a most discouraging way of fluctuating. At last he was pronounced upon the mend—and then convalescent. Tom was disgusted; and felt a sense of injury, too. He handed in his resignation at once—and that night the Judge suffered a relapse and died. Tom resolved that he would never trust a man like that again.

The funeral was a fine thing. The Cadets paraded in a style calculated to kill the late member with envy. Tom was a free boy again, however—there was something in that. He could drink and swear, now—but found to his surprise that he did not want to. The simple fact that he could, took the desire away, and the charm of it.

Tom presently wondered to find that his coveted vacation was beginning to hang a little heavily on his hands.

He attempted a diary—but nothing happened during three days, and so he abandoned it.

The first of all the negro minstrel shows came to town, and made a sensation. Tom and Joe Harper got up a band of performers and were happy for two days.

Even the Glorious Fourth was in some sense a failure, for it rained hard, there was no procession in consequence, and the greatest man in the world (as Tom supposed), Mr. Benton, an actual United States Senator, proved an overwhelming disappointment—for he was not twenty-five feet high, nor even anywhere in the neighborhood of it.

A circus came. The boys played circus for three days afterward in tents made of rag carpeting—admission, three pins for boys, two for girls—and then circusing was abandoned.

A phrenologist and a mesmerizer came—and went again and left the village duller and drearier than ever.

There were some boys-and-girls’ parties, but they were so few and so delightful that they only made the aching voids between ache the harder.

Becky Thatcher was gone to her Constantinople home to stay with her parents during vacation—so there was no bright side to life anywhere.

The dreadful secret of the murder was a chronic misery. It was a very cancer for permanency and pain.

Then came the measles.

During two long weeks Tom lay a prisoner, dead to the world and its happenings. He was very ill, he was interested in nothing. When he got upon his feet at last and moved feebly downtown, a melancholy change had come over everything and every creature. There had been a “revival,” and everybody had “got religion,” not only the adults, but even the boys and girls. Tom went about, hoping against hope for the sight of one blessed sinful face, but disappointment crossed him everywhere. He found Joe Harper studying a Testament, and turned sadly away from the depressing spectacle. He sought Ben Rogers, and found him visiting the poor with a basket of tracts. He hunted up Jim Hollis, who called his attention to the precious blessing of his late measles as a warning. Every boy he encountered added another ton to his depression; and when, in desperation, he flew for refuge at last to the bosom of Huckleberry Finn and was received with a Scriptural quotation, his heart broke and he crept home and to bed realizing that he alone of all the town was lost, forever and forever.

And that night there came on a terrific storm, with driving rain, awful claps of thunder and blinding sheets of lightning. He covered his head with the bedclothes and waited in a horror of suspense for his doom; for he had not the shadow of a doubt that all this hubbub was about him. He believed he had taxed the forbearance of the powers above to the extremity of endurance and that this was the result. It might have seemed to him a waste of pomp and ammunition to kill a bug with a battery of artillery, but there seemed nothing incongruous about the getting up such an expensive thunderstorm as this to knock the turf from under an insect like himself.

By and by the tempest spent itself and died without accomplishing its object. The boy’s first impulse was to be grateful, and reform. His second was to wait—for there might not be any more storms.

The next day the doctors were back; Tom had relapsed. The three weeks he spent on his back this time seemed an entire age. When he got abroad at last he was hardly grateful that he had been spared, remembering how lonely was his estate, how companionless and forlorn he was. He drifted listlessly down the street and found Jim Hollis acting as judge in a juvenile court that was trying a cat for murder, in the presence of her victim, a bird. He found Joe Harper and Huck Finn up an alley eating a stolen melon. Poor lads! they—like Tom—had suffered a relapse.$kitap$, 487) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 22, $kitap$Chapter XXIII$kitap$, $kitap$At last the sleepy atmosphere was stirred—and vigorously: the murder trial came on in the court. It became the absorbing topic of village talk immediately. Tom could not get away from it. Every reference to the murder sent a shudder to his heart, for his troubled conscience and fears almost persuaded him that these remarks were put forth in his hearing as “feelers”; he did not see how he could be suspected of knowing anything about the murder, but still he could not be comfortable in the midst of this gossip. It kept him in a cold shiver all the time. He took Huck to a lonely place to have a talk with him. It would be some relief to unseal his tongue for a little while; to divide his burden of distress with another sufferer. Moreover, he wanted to assure himself that Huck had remained discreet.

“Huck, have you ever told anybody about—that?”

“’Bout what?”

“You know what.”

“Oh—’course I haven’t.”

“Never a word?”

“Never a solitary word, so help me. What makes you ask?”

“Well, I was afeard.”

“Why, Tom Sawyer, we wouldn’t be alive two days if that got found out. You know that.”

Tom felt more comfortable. After a pause:

“Huck, they couldn’t anybody get you to tell, could they?”

“Get me to tell? Why, if I wanted that halfbreed devil to drownd me they could get me to tell. They ain’t no different way.”

“Well, that’s all right, then. I reckon we’re safe as long as we keep mum. But let’s swear again, anyway. It’s more surer.”

“I’m agreed.”

So they swore again with dread solemnities.

“What is the talk around, Huck? I’ve heard a power of it.”

“Talk? Well, it’s just Muff Potter, Muff Potter, Muff Potter all the time. It keeps me in a sweat, constant, so’s I want to hide som’ers.”

“That’s just the same way they go on round me. I reckon he’s a goner. Don’t you feel sorry for him, sometimes?”

“Most always—most always. He ain’t no account; but then he hain’t ever done anything to hurt anybody. Just fishes a little, to get money to get drunk on—and loafs around considerable; but lord, we all do that—leastways most of us—preachers and such like. But he’s kind of good—he give me half a fish, once, when there warn’t enough for two; and lots of times he’s kind of stood by me when I was out of luck.”

“Well, he’s mended kites for me, Huck, and knitted hooks on to my line. I wish we could get him out of there.”

“My! we couldn’t get him out, Tom. And besides, ’twouldn’t do any good; they’d ketch him again.”

“Yes—so they would. But I hate to hear ’em abuse him so like the dickens when he never done—that.”

“I do too, Tom. Lord, I hear ’em say he’s the bloodiest looking villain in this country, and they wonder he wasn’t ever hung before.”

“Yes, they talk like that, all the time. I’ve heard ’em say that if he was to get free they’d lynch him.”

“And they’d do it, too.”

The boys had a long talk, but it brought them little comfort. As the twilight drew on, they found themselves hanging about the neighborhood of the little isolated jail, perhaps with an undefined hope that something would happen that might clear away their difficulties. But nothing happened; there seemed to be no angels or fairies interested in this luckless captive.

The boys did as they had often done before—went to the cell grating and gave Potter some tobacco and matches. He was on the ground floor and there were no guards.

His gratitude for their gifts had always smote their consciences before—it cut deeper than ever, this time. They felt cowardly and treacherous to the last degree when Potter said:

“You’ve been mighty good to me, boys—better’n anybody else in this town. And I don’t forget it, I don’t. Often I says to myself, says I, ‘I used to mend all the boys’ kites and things, and show ’em where the good fishin’ places was, and befriend ’em what I could, and now they’ve all forgot old Muff when he’s in trouble; but Tom don’t, and Huck don’t—they don’t forget him,’ says I, ‘and I don’t forget them.’ Well, boys, I done an awful thing—drunk and crazy at the time—that’s the only way I account for it—and now I got to swing for it, and it’s right. Right, and best, too, I reckon—hope so, anyway. Well, we won’t talk about that. I don’t want to make you feel bad; you’ve befriended me. But what I want to say, is, don’t you ever get drunk—then you won’t ever get here. Stand a litter furder west—so—that’s it; it’s a prime comfort to see faces that’s friendly when a body’s in such a muck of trouble, and there don’t none come here but yourn. Good friendly faces—good friendly faces. Git up on one another’s backs and let me touch ’em. That’s it. Shake hands—yourn’ll come through the bars, but mine’s too big. Little hands, and weak—but they’ve helped Muff Potter a power, and they’d help him more if they could.”

Tom went home miserable, and his dreams that night were full of horrors. The next day and the day after, he hung about the courtroom, drawn by an almost irresistible impulse to go in, but forcing himself to stay out. Huck was having the same experience. They studiously avoided each other. Each wandered away, from time to time, but the same dismal fascination always brought them back presently. Tom kept his ears open when idlers sauntered out of the courtroom, but invariably heard distressing news—the toils were closing more and more relentlessly around poor Potter. At the end of the second day the village talk was to the effect that Injun Joe’s evidence stood firm and unshaken, and that there was not the slightest question as to what the jury’s verdict would be.

Tom was out late, that night, and came to bed through the window. He was in a tremendous state of excitement. It was hours before he got to sleep. All the village flocked to the courthouse the next morning, for this was to be the great day. Both sexes were about equally represented in the packed audience. After a long wait the jury filed in and took their places; shortly afterward, Potter, pale and haggard, timid and hopeless, was brought in, with chains upon him, and seated where all the curious eyes could stare at him; no less conspicuous was Injun Joe, stolid as ever. There was another pause, and then the judge arrived and the sheriff proclaimed the opening of the court. The usual whisperings among the lawyers and gathering together of papers followed. These details and accompanying delays worked up an atmosphere of preparation that was as impressive as it was fascinating.

Now a witness was called who testified that he found Muff Potter washing in the brook, at an early hour of the morning that the murder was discovered, and that he immediately sneaked away. After some further questioning, counsel for the prosecution said:

“Take the witness.”

The prisoner raised his eyes for a moment, but dropped them again when his own counsel said:

“I have no questions to ask him.”

The next witness proved the finding of the knife near the corpse. Counsel for the prosecution said:

“Take the witness.”

“I have no questions to ask him,” Potter’s lawyer replied.

A third witness swore he had often seen the knife in Potter’s possession.

“Take the witness.”

Counsel for Potter declined to question him. The faces of the audience began to betray annoyance. Did this attorney mean to throw away his client’s life without an effort?

Several witnesses deposed concerning Potter’s guilty behavior when brought to the scene of the murder. They were allowed to leave the stand without being cross-questioned.

Every detail of the damaging circumstances that occurred in the graveyard upon that morning which all present remembered so well was brought out by credible witnesses, but none of them were cross-examined by Potter’s lawyer. The perplexity and dissatisfaction of the house expressed itself in murmurs and provoked a reproof from the bench. Counsel for the prosecution now said:

“By the oaths of citizens whose simple word is above suspicion, we have fastened this awful crime, beyond all possibility of question, upon the unhappy prisoner at the bar. We rest our case here.”

A groan escaped from poor Potter, and he put his face in his hands and rocked his body softly to and fro, while a painful silence reigned in the courtroom. Many men were moved, and many women’s compassion testified itself in tears. Counsel for the defence rose and said:

“Your honor, in our remarks at the opening of this trial, we foreshadowed our purpose to prove that our client did this fearful deed while under the influence of a blind and irresponsible delirium produced by drink. We have changed our mind. We shall not offer that plea.” [Then to the clerk:] “Call Thomas Sawyer!”

A puzzled amazement awoke in every face in the house, not even excepting Potter’s. Every eye fastened itself with wondering interest upon Tom as he rose and took his place upon the stand. The boy looked wild enough, for he was badly scared. The oath was administered.

“Thomas Sawyer, where were you on the seventeenth of June, about the hour of midnight?”

Tom glanced at Injun Joe’s iron face and his tongue failed him. The audience listened breathless, but the words refused to come. After a few moments, however, the boy got a little of his strength back, and managed to put enough of it into his voice to make part of the house hear:

“In the graveyard!”

“A little bit louder, please. Don’t be afraid. You were—”

“In the graveyard.”

A contemptuous smile flitted across Injun Joe’s face.

“Were you anywhere near Horse Williams’ grave?”

“Yes, sir.”

“Speak up—just a trifle louder. How near were you?”

“Near as I am to you.”

“Were you hidden, or not?”

“I was hid.”

“Where?”

“Behind the elms that’s on the edge of the grave.”

Injun Joe gave a barely perceptible start.

“Any one with you?”

“Yes, sir. I went there with—”

“Wait—wait a moment. Never mind mentioning your companion’s name. We will produce him at the proper time. Did you carry anything there with you.”

Tom hesitated and looked confused.

“Speak out, my boy—don’t be diffident. The truth is always respectable. What did you take there?”

“Only a—a—dead cat.”

There was a ripple of mirth, which the court checked.

“We will produce the skeleton of that cat. Now, my boy, tell us everything that occurred—tell it in your own way—don’t skip anything, and don’t be afraid.”

Tom began—hesitatingly at first, but as he warmed to his subject his words flowed more and more easily; in a little while every sound ceased but his own voice; every eye fixed itself upon him; with parted lips and bated breath the audience hung upon his words, taking no note of time, rapt in the ghastly fascinations of the tale. The strain upon pent emotion reached its climax when the boy said:

“—and as the doctor fetched the board around and Muff Potter fell, Injun Joe jumped with the knife and—”

Crash! Quick as lightning the halfbreed sprang for a window, tore his way through all opposers, and was gone!$kitap$, 946) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 23, $kitap$Chapter XXIV$kitap$, $kitap$Tom was a glittering hero once more—the pet of the old, the envy of the young. His name even went into immortal print, for the village paper magnified him. There were some that believed he would be President, yet, if he escaped hanging.

As usual, the fickle, unreasoning world took Muff Potter to its bosom and fondled him as lavishly as it had abused him before. But that sort of conduct is to the world’s credit; therefore it is not well to find fault with it.

Tom’s days were days of splendor and exultation to him, but his nights were seasons of horror. Injun Joe infested all his dreams, and always with doom in his eye. Hardly any temptation could persuade the boy to stir abroad after nightfall. Poor Huck was in the same state of wretchedness and terror, for Tom had told the whole story to the lawyer the night before the great day of the trial, and Huck was sore afraid that his share in the business might leak out, yet, notwithstanding Injun Joe’s flight had saved him the suffering of testifying in court. The poor fellow had got the attorney to promise secrecy, but what of that? Since Tom’s harassed conscience had managed to drive him to the lawyer’s house by night and wring a dread tale from lips that had been sealed with the dismalest and most formidable of oaths, Huck’s confidence in the human race was wellnigh obliterated.

Daily Muff Potter’s gratitude made Tom glad he had spoken; but nightly he wished he had sealed up his tongue.

Half the time Tom was afraid Injun Joe would never be captured; the other half he was afraid he would be. He felt sure he never could draw a safe breath again until that man was dead and he had seen the corpse.

Rewards had been offered, the country had been scoured, but no Injun Joe was found. One of those omniscient and awe-inspiring marvels, a detective, came up from St. Louis, moused around, shook his head, looked wise, and made that sort of astounding success which members of that craft usually achieve. That is to say, he “found a clew.” But you can’t hang a “clew” for murder, and so after that detective had got through and gone home, Tom felt just as insecure as he was before.

The slow days drifted on, and each left behind it a slightly lightened weight of apprehension.$kitap$, 195) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 24, $kitap$Chapter XXV$kitap$, $kitap$There comes a time in every rightly-constructed boy’s life when he has a raging desire to go somewhere and dig for hidden treasure. This desire suddenly came upon Tom one day. He sallied out to find Joe Harper, but failed of success. Next he sought Ben Rogers; he had gone fishing. Presently he stumbled upon Huck Finn the Red-Handed. Huck would answer. Tom took him to a private place and opened the matter to him confidentially. Huck was willing. Huck was always willing to take a hand in any enterprise that offered entertainment and required no capital, for he had a troublesome superabundance of that sort of time which is not money. “Where’ll we dig?” said Huck.

“Oh, most anywhere.”

“Why, is it hid all around?”

“No, indeed it ain’t. It’s hid in mighty particular places, Huck—sometimes on islands, sometimes in rotten chests under the end of a limb of an old dead tree, just where the shadow falls at midnight; but mostly under the floor in ha’nted houses.”

“Who hides it?”

“Why, robbers, of course—who’d you reckon? Sunday-school sup’rintendents?”

“I don’t know. If ’twas mine I wouldn’t hide it; I’d spend it and have a good time.”

“So would I. But robbers don’t do that way. They always hide it and leave it there.”

“Don’t they come after it any more?”

“No, they think they will, but they generally forget the marks, or else they die. Anyway, it lays there a long time and gets rusty; and by and by somebody finds an old yellow paper that tells how to find the marks—a paper that’s got to be ciphered over about a week because it’s mostly signs and hy’roglyphics.”

“Hyro—which?”

“Hy’roglyphics—pictures and things, you know, that don’t seem to mean anything.”

“Have you got one of them papers, Tom?”

“No.”

“Well then, how you going to find the marks?”

“I don’t want any marks. They always bury it under a ha’nted house or on an island, or under a dead tree that’s got one limb sticking out. Well, we’ve tried Jackson’s Island a little, and we can try it again some time; and there’s the old ha’nted house up the Still-House branch, and there’s lots of dead-limb trees—dead loads of ’em.”

“Is it under all of them?”

“How you talk! No!”

“Then how you going to know which one to go for?”

“Go for all of ’em!”

“Why, Tom, it’ll take all summer.”

“Well, what of that? Suppose you find a brass pot with a hundred dollars in it, all rusty and gray, or rotten chest full of di’monds. How’s that?”

Huck’s eyes glowed.

“That’s bully. Plenty bully enough for me. Just you gimme the hundred dollars and I don’t want no di’monds.”

“All right. But I bet you I ain’t going to throw off on di’monds. Some of ’em’s worth twenty dollars apiece—there ain’t any, hardly, but’s worth six bits or a dollar.”

“No! Is that so?”

“Cert’nly—anybody’ll tell you so. Hain’t you ever seen one, Huck?”

“Not as I remember.”

“Oh, kings have slathers of them.”

“Well, I don’ know no kings, Tom.”

“I reckon you don’t. But if you was to go to Europe you’d see a raft of ’em hopping around.”

“Do they hop?”

“Hop?—your granny! No!”

“Well, what did you say they did, for?”

“Shucks, I only meant you’d see ’em—not hopping, of course—what do they want to hop for?—but I mean you’d just see ’em—scattered around, you know, in a kind of a general way. Like that old humpbacked Richard.”

“Richard? What’s his other name?”

“He didn’t have any other name. Kings don’t have any but a given name.”

“No?”

“But they don’t.”

“Well, if they like it, Tom, all right; but I don’t want to be a king and have only just a given name, like a nigger. But say—where you going to dig first?”

“Well, I don’t know. S’pose we tackle that old dead-limb tree on the hill t’other side of Still-House branch?”

“I’m agreed.”

So they got a crippled pick and a shovel, and set out on their three-mile tramp. They arrived hot and panting, and threw themselves down in the shade of a neighboring elm to rest and have a smoke.

“I like this,” said Tom.

“So do I.”

“Say, Huck, if we find a treasure here, what you going to do with your share?”

“Well, I’ll have pie and a glass of soda every day, and I’ll go to every circus that comes along. I bet I’ll have a gay time.”

“Well, ain’t you going to save any of it?”

“Save it? What for?”

“Why, so as to have something to live on, by and by.”

“Oh, that ain’t any use. Pap would come back to thish-yer town some day and get his claws on it if I didn’t hurry up, and I tell you he’d clean it out pretty quick. What you going to do with yourn, Tom?”

“I’m going to buy a new drum, and a sure’nough sword, and a red necktie and a bull pup, and get married.”

“Married!”

“That’s it.”

“Tom, you—why, you ain’t in your right mind.”

“Wait—you’ll see.”

“Well, that’s the foolishest thing you could do. Look at pap and my mother. Fight! Why, they used to fight all the time. I remember, mighty well.”

“That ain’t anything. The girl I’m going to marry won’t fight.”

“Tom, I reckon they’re all alike. They’ll all comb a body. Now you better think ’bout this awhile. I tell you you better. What’s the name of the gal?”

“It ain’t a gal at all—it’s a girl.”

“It’s all the same, I reckon; some says gal, some says girl—both’s right, like enough. Anyway, what’s her name, Tom?”

“I’ll tell you some time—not now.”

“All right—that’ll do. Only if you get married I’ll be more lonesomer than ever.”

“No you won’t. You’ll come and live with me. Now stir out of this and we’ll go to digging.”

They worked and sweated for half an hour. No result. They toiled another halfhour. Still no result. Huck said:

“Do they always bury it as deep as this?”

“Sometimes—not always. Not generally. I reckon we haven’t got the right place.”

So they chose a new spot and began again. The labor dragged a little, but still they made progress. They pegged away in silence for some time. Finally Huck leaned on his shovel, swabbed the beaded drops from his brow with his sleeve, and said:

“Where you going to dig next, after we get this one?”

“I reckon maybe we’ll tackle the old tree that’s over yonder on Cardiff Hill back of the widow’s.”

“I reckon that’ll be a good one. But won’t the widow take it away from us, Tom? It’s on her land.”

“She take it away! Maybe she’d like to try it once. Whoever finds one of these hid treasures, it belongs to him. It don’t make any difference whose land it’s on.”

That was satisfactory. The work went on. By and by Huck said:

“Blame it, we must be in the wrong place again. What do you think?”

“It is mighty curious, Huck. I don’t understand it. Sometimes witches interfere. I reckon maybe that’s what’s the trouble now.”

“Shucks! Witches ain’t got no power in the daytime.”

“Well, that’s so. I didn’t think of that. Oh, I know what the matter is! What a blamed lot of fools we are! You got to find out where the shadow of the limb falls at midnight, and that’s where you dig!”

“Then consound it, we’ve fooled away all this work for nothing. Now hang it all, we got to come back in the night. It’s an awful long way. Can you get out?”

“I bet I will. We’ve got to do it tonight, too, because if somebody sees these holes they’ll know in a minute what’s here and they’ll go for it.”

“Well, I’ll come around and maow tonight.”

“All right. Let’s hide the tools in the bushes.”

The boys were there that night, about the appointed time. They sat in the shadow waiting. It was a lonely place, and an hour made solemn by old traditions. Spirits whispered in the rustling leaves, ghosts lurked in the murky nooks, the deep baying of a hound floated up out of the distance, an owl answered with his sepulchral note. The boys were subdued by these solemnities, and talked little. By and by they judged that twelve had come; they marked where the shadow fell, and began to dig. Their hopes commenced to rise. Their interest grew stronger, and their industry kept pace with it. The hole deepened and still deepened, but every time their hearts jumped to hear the pick strike upon something, they only suffered a new disappointment. It was only a stone or a chunk. At last Tom said:

“It ain’t any use, Huck, we’re wrong again.”

“Well, but we can’t be wrong. We spotted the shadder to a dot.”

“I know it, but then there’s another thing.”

“What’s that?”

“Why, we only guessed at the time. Like enough it was too late or too early.”

Huck dropped his shovel.

“That’s it,” said he. “That’s the very trouble. We got to give this one up. We can’t ever tell the right time, and besides this kind of thing’s too awful, here this time of night with witches and ghosts a-fluttering around so. I feel as if something’s behind me all the time; and I’m afeard to turn around, becuz maybe there’s others in front a-waiting for a chance. I been creeping all over, ever since I got here.”

“Well, I’ve been pretty much so, too, Huck. They most always put in a dead man when they bury a treasure under a tree, to look out for it.”

“Lordy!”

“Yes, they do. I’ve always heard that.”

“Tom, I don’t like to fool around much where there’s dead people. A body’s bound to get into trouble with ’em, sure.”

“I don’t like to stir ’em up, either. S’pose this one here was to stick his skull out and say something!”

“Don’t Tom! It’s awful.”

“Well, it just is. Huck, I don’t feel comfortable a bit.”

“Say, Tom, let’s give this place up, and try somewheres else.”

“All right, I reckon we better.”

“What’ll it be?”

Tom considered awhile; and then said:

“The ha’nted house. That’s it!”

“Blame it, I don’t like ha’nted houses, Tom. Why, they’re a dern sight worse’n dead people. Dead people might talk, maybe, but they don’t come sliding around in a shroud, when you ain’t noticing, and peep over your shoulder all of a sudden and grit their teeth, the way a ghost does. I couldn’t stand such a thing as that, Tom—nobody could.”

“Yes, but, Huck, ghosts don’t travel around only at night. They won’t hender us from digging there in the daytime.”

“Well, that’s so. But you know mighty well people don’t go about that ha’nted house in the day nor the night.”

“Well, that’s mostly because they don’t like to go where a man’s been murdered, anyway—but nothing’s ever been seen around that house except in the night—just some blue lights slipping by the windows—no regular ghosts.”

“Well, where you see one of them blue lights flickering around, Tom, you can bet there’s a ghost mighty close behind it. It stands to reason. Becuz you know that they don’t anybody but ghosts use ’em.”

“Yes, that’s so. But anyway they don’t come around in the daytime, so what’s the use of our being afeard?”

“Well, all right. We’ll tackle the ha’nted house if you say so—but I reckon it’s taking chances.”

They had started down the hill by this time. There in the middle of the moonlit valley below them stood the “ha’nted” house, utterly isolated, its fences gone long ago, rank weeds smothering the very doorsteps, the chimney crumbled to ruin, the window-sashes vacant, a corner of the roof caved in. The boys gazed awhile, half expecting to see a blue light flit past a window; then talking in a low tone, as befitted the time and the circumstances, they struck far off to the right, to give the haunted house a wide berth, and took their way homeward through the woods that adorned the rearward side of Cardiff Hill.$kitap$, 977) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 25, $kitap$Chapter XXVI$kitap$, $kitap$About noon the next day the boys arrived at the dead tree; they had come for their tools. Tom was impatient to go to the haunted house; Huck was measurably so, also—but suddenly said:

“Lookyhere, Tom, do you know what day it is?”

Tom mentally ran over the days of the week, and then quickly lifted his eyes with a startled look in them—

“My! I never once thought of it, Huck!”

“Well, I didn’t neither, but all at once it popped onto me that it was Friday.”

“Blame it, a body can’t be too careful, Huck. We might ’a’ got into an awful scrape, tackling such a thing on a Friday.”

“Might! Better say we would! There’s some lucky days, maybe, but Friday ain’t.”

“Any fool knows that. I don’t reckon you was the first that found it out, Huck.”

“Well, I never said I was, did I? And Friday ain’t all, neither. I had a rotten bad dream last night—dreampt about rats.”

“No! Sure sign of trouble. Did they fight?”

“No.”

“Well, that’s good, Huck. When they don’t fight it’s only a sign that there’s trouble around, you know. All we got to do is to look mighty sharp and keep out of it. We’ll drop this thing for today, and play. Do you know Robin Hood, Huck?”

“No. Who’s Robin Hood?”

“Why, he was one of the greatest men that was ever in England—and the best. He was a robber.”

“Cracky, I wisht I was. Who did he rob?”

“Only sheriffs and bishops and rich people and kings, and such like. But he never bothered the poor. He loved ’em. He always divided up with ’em perfectly square.”

“Well, he must ’a’ been a brick.”

“I bet you he was, Huck. Oh, he was the noblest man that ever was. They ain’t any such men now, I can tell you. He could lick any man in England, with one hand tied behind him; and he could take his yew bow and plug a ten-cent piece every time, a mile and a half.”

“What’s a yew bow?”

“I don’t know. It’s some kind of a bow, of course. And if he hit that dime only on the edge he would set down and cry—and curse. But we’ll play Robin Hood—it’s nobby fun. I’ll learn you.”

“I’m agreed.”

So they played Robin Hood all the afternoon, now and then casting a yearning eye down upon the haunted house and passing a remark about the morrow’s prospects and possibilities there. As the sun began to sink into the west they took their way homeward athwart the long shadows of the trees and soon were buried from sight in the forests of Cardiff Hill.

On Saturday, shortly after noon, the boys were at the dead tree again. They had a smoke and a chat in the shade, and then dug a little in their last hole, not with great hope, but merely because Tom said there were so many cases where people had given up a treasure after getting down within six inches of it, and then somebody else had come along and turned it up with a single thrust of a shovel. The thing failed this time, however, so the boys shouldered their tools and went away feeling that they had not trifled with fortune, but had fulfilled all the requirements that belong to the business of treasure-hunting.

When they reached the haunted house there was something so weird and grisly about the dead silence that reigned there under the baking sun, and something so depressing about the loneliness and desolation of the place, that they were afraid, for a moment, to venture in. Then they crept to the door and took a trembling peep. They saw a weedgrown, floorless room, unplastered, an ancient fireplace, vacant windows, a ruinous staircase; and here, there, and everywhere hung ragged and abandoned cobwebs. They presently entered, softly, with quickened pulses, talking in whispers, ears alert to catch the slightest sound, and muscles tense and ready for instant retreat.

In a little while familiarity modified their fears and they gave the place a critical and interested examination, rather admiring their own boldness, and wondering at it, too. Next they wanted to look upstairs. This was something like cutting off retreat, but they got to daring each other, and of course there could be but one result—they threw their tools into a corner and made the ascent. Up there were the same signs of decay. In one corner they found a closet that promised mystery, but the promise was a fraud—there was nothing in it. Their courage was up now and well in hand. They were about to go down and begin work when—

“Sh!” said Tom.

“What is it?” whispered Huck, blanching with fright.

“Sh!... There!... Hear it?”

“Yes!... Oh, my! Let’s run!”

“Keep still! Don’t you budge! They’re coming right toward the door.”

The boys stretched themselves upon the floor with their eyes to knotholes in the planking, and lay waiting, in a misery of fear.

“They’ve stopped.... No—coming.... Here they are. Don’t whisper another word, Huck. My goodness, I wish I was out of this!”

Two men entered. Each boy said to himself: “There’s the old deaf and dumb Spaniard that’s been about town once or twice lately—never saw t’other man before.”

“T’other” was a ragged, unkempt creature, with nothing very pleasant in his face. The Spaniard was wrapped in a serape; he had bushy white whiskers; long white hair flowed from under his sombrero, and he wore green goggles. When they came in, “t’other” was talking in a low voice; they sat down on the ground, facing the door, with their backs to the wall, and the speaker continued his remarks. His manner became less guarded and his words more distinct as he proceeded:

“No,” said he, “I’ve thought it all over, and I don’t like it. It’s dangerous.”

“Dangerous!” grunted the “deaf and dumb” Spaniard—to the vast surprise of the boys. “Milksop!”

This voice made the boys gasp and quake. It was Injun Joe’s! There was silence for some time. Then Joe said:

“What’s any more dangerous than that job up yonder—but nothing’s come of it.”

“That’s different. Away up the river so, and not another house about. ’Twon’t ever be known that we tried, anyway, long as we didn’t succeed.”

“Well, what’s more dangerous than coming here in the daytime!—anybody would suspicion us that saw us.”

“I know that. But there warn’t any other place as handy after that fool of a job. I want to quit this shanty. I wanted to yesterday, only it warn’t any use trying to stir out of here, with those infernal boys playing over there on the hill right in full view.”

“Those infernal boys” quaked again under the inspiration of this remark, and thought how lucky it was that they had remembered it was Friday and concluded to wait a day. They wished in their hearts they had waited a year.

The two men got out some food and made a luncheon. After a long and thoughtful silence, Injun Joe said:

“Look here, lad—you go back up the river where you belong. Wait there till you hear from me. I’ll take the chances on dropping into this town just once more, for a look. We’ll do that ‘dangerous’ job after I’ve spied around a little and think things look well for it. Then for Texas! We’ll leg it together!”

This was satisfactory. Both men presently fell to yawning, and Injun Joe said:

“I’m dead for sleep! It’s your turn to watch.”

He curled down in the weeds and soon began to snore. His comrade stirred him once or twice and he became quiet. Presently the watcher began to nod; his head drooped lower and lower, both men began to snore now.

The boys drew a long, grateful breath. Tom whispered:

“Now’s our chance—come!”

Huck said:

“I can’t—I’d die if they was to wake.”

Tom urged—Huck held back. At last Tom rose slowly and softly, and started alone. But the first step he made wrung such a hideous creak from the crazy floor that he sank down almost dead with fright. He never made a second attempt. The boys lay there counting the dragging moments till it seemed to them that time must be done and eternity growing gray; and then they were grateful to note that at last the sun was setting.

Now one snore ceased. Injun Joe sat up, stared around—smiled grimly upon his comrade, whose head was drooping upon his knees—stirred him up with his foot and said:

“Here! You’re a watchman, ain’t you! All right, though—nothing’s happened.”

“My! have I been asleep?”

“Oh, partly, partly. Nearly time for us to be moving, pard. What’ll we do with what little swag we’ve got left?”

“I don’t know—leave it here as we’ve always done, I reckon. No use to take it away till we start south. Six hundred and fifty in silver’s something to carry.”

“Well—all right—it won’t matter to come here once more.”

“No—but I’d say come in the night as we used to do—it’s better.”

“Yes: but look here; it may be a good while before I get the right chance at that job; accidents might happen; ’tain’t in such a very good place; we’ll just regularly bury it—and bury it deep.”

“Good idea,” said the comrade, who walked across the room, knelt down, raised one of the rearward hearth-stones and took out a bag that jingled pleasantly. He subtracted from it twenty or thirty dollars for himself and as much for Injun Joe, and passed the bag to the latter, who was on his knees in the corner, now, digging with his bowie-knife.

The boys forgot all their fears, all their miseries in an instant. With gloating eyes they watched every movement. Luck!—the splendor of it was beyond all imagination! Six hundred dollars was money enough to make half a dozen boys rich! Here was treasure-hunting under the happiest auspices—there would not be any bothersome uncertainty as to where to dig. They nudged each other every moment—eloquent nudges and easily understood, for they simply meant—“Oh, but ain’t you glad now we’re here!”

Joe’s knife struck upon something.

“Hello!” said he.

“What is it?” said his comrade.

“Half-rotten plank—no, it’s a box, I believe. Here—bear a hand and we’ll see what it’s here for. Never mind, I’ve broke a hole.”

He reached his hand in and drew it out—

“Man, it’s money!”

The two men examined the handful of coins. They were gold. The boys above were as excited as themselves, and as delighted.

Joe’s comrade said:

“We’ll make quick work of this. There’s an old rusty pick over amongst the weeds in the corner the other side of the fireplace—I saw it a minute ago.”

He ran and brought the boys’ pick and shovel. Injun Joe took the pick, looked it over critically, shook his head, muttered something to himself, and then began to use it. The box was soon unearthed. It was not very large; it was iron bound and had been very strong before the slow years had injured it. The men contemplated the treasure awhile in blissful silence.

“Pard, there’s thousands of dollars here,” said Injun Joe.

“’Twas always said that Murrel’s gang used to be around here one summer,” the stranger observed.

“I know it,” said Injun Joe; “and this looks like it, I should say.”

“Now you won’t need to do that job.”

The halfbreed frowned. Said he:

“You don’t know me. Least you don’t know all about that thing. ’Tain’t robbery altogether—it’s revenge!” and a wicked light flamed in his eyes. “I’ll need your help in it. When it’s finished—then Texas. Go home to your Nance and your kids, and stand by till you hear from me.”

“Well—if you say so; what’ll we do with this—bury it again?”

“Yes. [Ravishing delight overhead.] No! by the great Sachem, no! [Profound distress overhead.] I’d nearly forgot. That pick had fresh earth on it! [The boys were sick with terror in a moment.] What business has a pick and a shovel here? What business with fresh earth on them? Who brought them here—and where are they gone? Have you heard anybody?—seen anybody? What! bury it again and leave them to come and see the ground disturbed? Not exactly—not exactly. We’ll take it to my den.”

“Why, of course! Might have thought of that before. You mean Number One?”

“No—Number Two—under the cross. The other place is bad—too common.”

“All right. It’s nearly dark enough to start.”

Injun Joe got up and went about from window to window cautiously peeping out. Presently he said:

“Who could have brought those tools here? Do you reckon they can be upstairs?”

The boys’ breath forsook them. Injun Joe put his hand on his knife, halted a moment, undecided, and then turned toward the stairway. The boys thought of the closet, but their strength was gone. The steps came creaking up the stairs—the intolerable distress of the situation woke the stricken resolution of the lads—they were about to spring for the closet, when there was a crash of rotten timbers and Injun Joe landed on the ground amid the debris of the ruined stairway. He gathered himself up cursing, and his comrade said:

“Now what’s the use of all that? If it’s anybody, and they’re up there, let them stay there—who cares? If they want to jump down, now, and get into trouble, who objects? It will be dark in fifteen minutes—and then let them follow us if they want to. I’m willing. In my opinion, whoever hove those things in here caught a sight of us and took us for ghosts or devils or something. I’ll bet they’re running yet.”

Joe grumbled awhile; then he agreed with his friend that what daylight was left ought to be economized in getting things ready for leaving. Shortly afterward they slipped out of the house in the deepening twilight, and moved toward the river with their precious box.

Tom and Huck rose up, weak but vastly relieved, and stared after them through the chinks between the logs of the house. Follow? Not they. They were content to reach ground again without broken necks, and take the townward track over the hill. They did not talk much. They were too much absorbed in hating themselves—hating the ill luck that made them take the spade and the pick there. But for that, Injun Joe never would have suspected. He would have hidden the silver with the gold to wait there till his “revenge” was satisfied, and then he would have had the misfortune to find that money turn up missing. Bitter, bitter luck that the tools were ever brought there!

They resolved to keep a lookout for that Spaniard when he should come to town spying out for chances to do his revengeful job, and follow him to “Number Two,” wherever that might be. Then a ghastly thought occurred to Tom.

“Revenge? What if he means us, Huck!”

“Oh, don’t!” said Huck, nearly fainting.

They talked it all over, and as they entered town they agreed to believe that he might possibly mean somebody else—at least that he might at least mean nobody but Tom, since only Tom had testified.

Very, very small comfort it was to Tom to be alone in danger! Company would be a palpable improvement, he thought.$kitap$, 1255) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 26, $kitap$Chapter XXVII$kitap$, $kitap$The adventure of the day mightily tormented Tom’s dreams that night. Four times he had his hands on that rich treasure and four times it wasted to nothingness in his fingers as sleep forsook him and wakefulness brought back the hard reality of his misfortune. As he lay in the early morning recalling the incidents of his great adventure, he noticed that they seemed curiously subdued and far away—somewhat as if they had happened in another world, or in a time long gone by. Then it occurred to him that the great adventure itself must be a dream! There was one very strong argument in favor of this idea—namely, that the quantity of coin he had seen was too vast to be real. He had never seen as much as fifty dollars in one mass before, and he was like all boys of his age and station in life, in that he imagined that all references to “hundreds” and “thousands” were mere fanciful forms of speech, and that no such sums really existed in the world. He never had supposed for a moment that so large a sum as a hundred dollars was to be found in actual money in any one’s possession. If his notions of hidden treasure had been analyzed, they would have been found to consist of a handful of real dimes and a bushel of vague, splendid, ungraspable dollars.

But the incidents of his adventure grew sensibly sharper and clearer under the attrition of thinking them over, and so he presently found himself leaning to the impression that the thing might not have been a dream, after all. This uncertainty must be swept away. He would snatch a hurried breakfast and go and find Huck.

Huck was sitting on the gunwale of a flatboat, listlessly dangling his feet in the water and looking very melancholy. Tom concluded to let Huck lead up to the subject. If he did not do it, then the adventure would be proved to have been only a dream.

“Hello, Huck!”

“Hello, yourself.”

Silence, for a minute.

“Tom, if we’d ’a’ left the blame tools at the dead tree, we’d ’a’ got the money. Oh, ain’t it awful!”

“’Tain’t a dream, then, ’tain’t a dream! Somehow I most wish it was. Dog’d if I don’t, Huck.”

“What ain’t a dream?”

“Oh, that thing yesterday. I been half thinking it was.”

“Dream! If them stairs hadn’t broke down you’d ’a’ seen how much dream it was! I’ve had dreams enough all night—with that patch-eyed Spanish devil going for me all through ’em—rot him!”

“No, not rot him. Find him! Track the money!”

“Tom, we’ll never find him. A feller don’t have only one chance for such a pile—and that one’s lost. I’d feel mighty shaky if I was to see him, anyway.”

“Well, so’d I; but I’d like to see him, anyway—and track him out—to his Number Two.”

“Number Two—yes, that’s it. I been thinking ’bout that. But I can’t make nothing out of it. What do you reckon it is?”

“I dono. It’s too deep. Say, Huck—maybe it’s the number of a house!”

“Goody!... No, Tom, that ain’t it. If it is, it ain’t in this one-horse town. They ain’t no numbers here.”

“Well, that’s so. Lemme think a minute. Here—it’s the number of a room—in a tavern, you know!”

“Oh, that’s the trick! They ain’t only two taverns. We can find out quick.”

“You stay here, Huck, till I come.”

Tom was off at once. He did not care to have Huck’s company in public places. He was gone half an hour. He found that in the best tavern, No. 2 had long been occupied by a young lawyer, and was still so occupied. In the less ostentatious house, No. 2 was a mystery. The tavern-keeper’s young son said it was kept locked all the time, and he never saw anybody go into it or come out of it except at night; he did not know any particular reason for this state of things; had had some little curiosity, but it was rather feeble; had made the most of the mystery by entertaining himself with the idea that that room was “ha’nted”; had noticed that there was a light in there the night before.

“That’s what I’ve found out, Huck. I reckon that’s the very No. 2 we’re after.”

“I reckon it is, Tom. Now what you going to do?”

“Lemme think.”

Tom thought a long time. Then he said:

“I’ll tell you. The back door of that No. 2 is the door that comes out into that little close alley between the tavern and the old rattle trap of a brick store. Now you get hold of all the doorkeys you can find, and I’ll nip all of auntie’s, and the first dark night we’ll go there and try ’em. And mind you, keep a lookout for Injun Joe, because he said he was going to drop into town and spy around once more for a chance to get his revenge. If you see him, you just follow him; and if he don’t go to that No. 2, that ain’t the place.”

“Lordy, I don’t want to foller him by myself!”

“Why, it’ll be night, sure. He mightn’t ever see you—and if he did, maybe he’d never think anything.”

“Well, if it’s pretty dark I reckon I’ll track him. I dono—I dono. I’ll try.”

“You bet I’ll follow him, if it’s dark, Huck. Why, he might ’a’ found out he couldn’t get his revenge, and be going right after that money.”

“It’s so, Tom, it’s so. I’ll foller him; I will, by jingoes!”

“Now you’re talking! Don’t you ever weaken, Huck, and I won’t.”$kitap$, 441) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 27, $kitap$Chapter XXVIII$kitap$, $kitap$That night Tom and Huck were ready for their adventure. They hung about the neighborhood of the tavern until after nine, one watching the alley at a distance and the other the tavern door. Nobody entered the alley or left it; nobody resembling the Spaniard entered or left the tavern door. The night promised to be a fair one; so Tom went home with the understanding that if a considerable degree of darkness came on, Huck was to come and “maow,” whereupon he would slip out and try the keys. But the night remained clear, and Huck closed his watch and retired to bed in an empty sugar hogshead about twelve.

Tuesday the boys had the same ill luck. Also Wednesday. But Thursday night promised better. Tom slipped out in good season with his aunt’s old tin lantern, and a large towel to blindfold it with. He hid the lantern in Huck’s sugar hogshead and the watch began. An hour before midnight the tavern closed up and its lights (the only ones thereabouts) were put out. No Spaniard had been seen. Nobody had entered or left the alley. Everything was auspicious. The blackness of darkness reigned, the perfect stillness was interrupted only by occasional mutterings of distant thunder.

Tom got his lantern, lit it in the hogshead, wrapped it closely in the towel, and the two adventurers crept in the gloom toward the tavern. Huck stood sentry and Tom felt his way into the alley. Then there was a season of waiting anxiety that weighed upon Huck’s spirits like a mountain. He began to wish he could see a flash from the lantern—it would frighten him, but it would at least tell him that Tom was alive yet. It seemed hours since Tom had disappeared. Surely he must have fainted; maybe he was dead; maybe his heart had burst under terror and excitement. In his uneasiness Huck found himself drawing closer and closer to the alley; fearing all sorts of dreadful things, and momentarily expecting some catastrophe to happen that would take away his breath. There was not much to take away, for he seemed only able to inhale it by thimblefuls, and his heart would soon wear itself out, the way it was beating. Suddenly there was a flash of light and Tom came tearing by him: “Run!” said he; “run, for your life!”

He needn’t have repeated it; once was enough; Huck was making thirty or forty miles an hour before the repetition was uttered. The boys never stopped till they reached the shed of a deserted slaughter-house at the lower end of the village. Just as they got within its shelter the storm burst and the rain poured down. As soon as Tom got his breath he said:

“Huck, it was awful! I tried two of the keys, just as soft as I could; but they seemed to make such a power of racket that I couldn’t hardly get my breath I was so scared. They wouldn’t turn in the lock, either. Well, without noticing what I was doing, I took hold of the knob, and open comes the door! It warn’t locked! I hopped in, and shook off the towel, and, Great Caesar’s Ghost!”

“What!—what’d you see, Tom?”

“Huck, I most stepped onto Injun Joe’s hand!”

“No!”

“Yes! He was lying there, sound asleep on the floor, with his old patch on his eye and his arms spread out.”

“Lordy, what did you do? Did he wake up?”

“No, never budged. Drunk, I reckon. I just grabbed that towel and started!”

“I’d never ’a’ thought of the towel, I bet!”

“Well, I would. My aunt would make me mighty sick if I lost it.”

“Say, Tom, did you see that box?”

“Huck, I didn’t wait to look around. I didn’t see the box, I didn’t see the cross. I didn’t see anything but a bottle and a tin cup on the floor by Injun Joe; yes, I saw two barrels and lots more bottles in the room. Don’t you see, now, what’s the matter with that ha’nted room?”

“How?”

“Why, it’s ha’nted with whiskey! Maybe all the Temperance Taverns have got a ha’nted room, hey, Huck?”

“Well, I reckon maybe that’s so. Who’d ’a’ thought such a thing? But say, Tom, now’s a mighty good time to get that box, if Injun Joe’s drunk.”

“It is, that! You try it!”

Huck shuddered.

“Well, no—I reckon not.”

“And I reckon not, Huck. Only one bottle alongside of Injun Joe ain’t enough. If there’d been three, he’d be drunk enough and I’d do it.”

There was a long pause for reflection, and then Tom said:

“Lookyhere, Huck, less not try that thing any more till we know Injun Joe’s not in there. It’s too scary. Now, if we watch every night, we’ll be dead sure to see him go out, some time or other, and then we’ll snatch that box quicker’n lightning.”

“Well, I’m agreed. I’ll watch the whole night long, and I’ll do it every night, too, if you’ll do the other part of the job.”

“All right, I will. All you got to do is to trot up Hooper Street a block and maow—and if I’m asleep, you throw some gravel at the window and that’ll fetch me.”

“Agreed, and good as wheat!”

“Now, Huck, the storm’s over, and I’ll go home. It’ll begin to be daylight in a couple of hours. You go back and watch that long, will you?”

“I said I would, Tom, and I will. I’ll ha’nt that tavern every night for a year! I’ll sleep all day and I’ll stand watch all night.”

“That’s all right. Now, where you going to sleep?”

“In Ben Rogers’ hayloft. He lets me, and so does his pap’s nigger man, Uncle Jake. I tote water for Uncle Jake whenever he wants me to, and any time I ask him he gives me a little something to eat if he can spare it. That’s a mighty good nigger, Tom. He likes me, becuz I don’t ever act as if I was above him. Sometime I’ve set right down and eat with him. But you needn’t tell that. A body’s got to do things when he’s awful hungry he wouldn’t want to do as a steady thing.”

“Well, if I don’t want you in the daytime, I’ll let you sleep. I won’t come bothering around. Any time you see something’s up, in the night, just skip right around and maow.”$kitap$, 502) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 28, $kitap$Chapter XXIX$kitap$, $kitap$The first thing Tom heard on Friday morning was a glad piece of news—Judge Thatcher’s family had come back to town the night before. Both Injun Joe and the treasure sunk into secondary importance for a moment, and Becky took the chief place in the boy’s interest. He saw her and they had an exhausting good time playing “hispy” and “gully-keeper” with a crowd of their schoolmates. The day was completed and crowned in a peculiarly satisfactory way: Becky teased her mother to appoint the next day for the long-promised and long-delayed picnic, and she consented. The child’s delight was boundless; and Tom’s not more moderate. The invitations were sent out before sunset, and straightway the young folks of the village were thrown into a fever of preparation and pleasurable anticipation. Tom’s excitement enabled him to keep awake until a pretty late hour, and he had good hopes of hearing Huck’s “maow,” and of having his treasure to astonish Becky and the picnickers with, next day; but he was disappointed. No signal came that night.

Morning came, eventually, and by ten or eleven o’clock a giddy and rollicking company were gathered at Judge Thatcher’s, and everything was ready for a start. It was not the custom for elderly people to mar the picnics with their presence. The children were considered safe enough under the wings of a few young ladies of eighteen and a few young gentlemen of twenty-three or thereabouts. The old steam ferry-boat was chartered for the occasion; presently the gay throng filed up the main street laden with provision-baskets. Sid was sick and had to miss the fun; Mary remained at home to entertain him. The last thing Mrs. Thatcher said to Becky, was:

“You’ll not get back till late. Perhaps you’d better stay all night with some of the girls that live near the ferry-landing, child.”

“Then I’ll stay with Susy Harper, mamma.”

“Very well. And mind and behave yourself and don’t be any trouble.”

Presently, as they tripped along, Tom said to Becky:

“Say—I’ll tell you what we’ll do. ’Stead of going to Joe Harper’s we’ll climb right up the hill and stop at the Widow Douglas’. She’ll have ice-cream! She has it most every day—dead loads of it. And she’ll be awful glad to have us.”

“Oh, that will be fun!”

Then Becky reflected a moment and said:

“But what will mamma say?”

“How’ll she ever know?”

The girl turned the idea over in her mind, and said reluctantly:

“I reckon it’s wrong—but—”

“But shucks! Your mother won’t know, and so what’s the harm? All she wants is that you’ll be safe; and I bet you she’d ’a’ said go there if she’d ’a’ thought of it. I know she would!”

The Widow Douglas’ splendid hospitality was a tempting bait. It and Tom’s persuasions presently carried the day. So it was decided to say nothing to anybody about the night’s programme. Presently it occurred to Tom that maybe Huck might come this very night and give the signal. The thought took a deal of the spirit out of his anticipations. Still he could not bear to give up the fun at Widow Douglas’. And why should he give it up, he reasoned—the signal did not come the night before, so why should it be any more likely to come tonight? The sure fun of the evening outweighed the uncertain treasure; and, boy-like, he determined to yield to the stronger inclination and not allow himself to think of the box of money another time that day.

Three miles below town the ferryboat stopped at the mouth of a woody hollow and tied up. The crowd swarmed ashore and soon the forest distances and craggy heights echoed far and near with shoutings and laughter. All the different ways of getting hot and tired were gone through with, and by-and-by the rovers straggled back to camp fortified with responsible appetites, and then the destruction of the good things began. After the feast there was a refreshing season of rest and chat in the shade of spreading oaks. By-and-by somebody shouted:

“Who’s ready for the cave?”

Everybody was. Bundles of candles were procured, and straightway there was a general scamper up the hill. The mouth of the cave was up the hillside—an opening shaped like a letter A. Its massive oaken door stood unbarred. Within was a small chamber, chilly as an icehouse, and walled by Nature with solid limestone that was dewy with a cold sweat. It was romantic and mysterious to stand here in the deep gloom and look out upon the green valley shining in the sun. But the impressiveness of the situation quickly wore off, and the romping began again. The moment a candle was lighted there was a general rush upon the owner of it; a struggle and a gallant defence followed, but the candle was soon knocked down or blown out, and then there was a glad clamor of laughter and a new chase. But all things have an end. By-and-by the procession went filing down the steep descent of the main avenue, the flickering rank of lights dimly revealing the lofty walls of rock almost to their point of junction sixty feet overhead. This main avenue was not more than eight or ten feet wide. Every few steps other lofty and still narrower crevices branched from it on either hand—for McDougal’s cave was but a vast labyrinth of crooked aisles that ran into each other and out again and led nowhere. It was said that one might wander days and nights together through its intricate tangle of rifts and chasms, and never find the end of the cave; and that he might go down, and down, and still down, into the earth, and it was just the same—labyrinth under labyrinth, and no end to any of them. No man “knew” the cave. That was an impossible thing. Most of the young men knew a portion of it, and it was not customary to venture much beyond this known portion. Tom Sawyer knew as much of the cave as any one.

The procession moved along the main avenue some three-quarters of a mile, and then groups and couples began to slip aside into branch avenues, fly along the dismal corridors, and take each other by surprise at points where the corridors joined again. Parties were able to elude each other for the space of half an hour without going beyond the “known” ground.

By-and-by, one group after another came straggling back to the mouth of the cave, panting, hilarious, smeared from head to foot with tallow drippings, daubed with clay, and entirely delighted with the success of the day. Then they were astonished to find that they had been taking no note of time and that night was about at hand. The clanging bell had been calling for half an hour. However, this sort of close to the day’s adventures was romantic and therefore satisfactory. When the ferryboat with her wild freight pushed into the stream, nobody cared sixpence for the wasted time but the captain of the craft.

Huck was already upon his watch when the ferryboat’s lights went glinting past the wharf. He heard no noise on board, for the young people were as subdued and still as people usually are who are nearly tired to death. He wondered what boat it was, and why she did not stop at the wharf—and then he dropped her out of his mind and put his attention upon his business. The night was growing cloudy and dark. Ten o’clock came, and the noise of vehicles ceased, scattered lights began to wink out, all straggling foot-passengers disappeared, the village betook itself to its slumbers and left the small watcher alone with the silence and the ghosts. Eleven o’clock came, and the tavern lights were put out; darkness everywhere, now. Huck waited what seemed a weary long time, but nothing happened. His faith was weakening. Was there any use? Was there really any use? Why not give it up and turn in?

A noise fell upon his ear. He was all attention in an instant. The alley door closed softly. He sprang to the corner of the brick store. The next moment two men brushed by him, and one seemed to have something under his arm. It must be that box! So they were going to remove the treasure. Why call Tom now? It would be absurd—the men would get away with the box and never be found again. No, he would stick to their wake and follow them; he would trust to the darkness for security from discovery. So communing with himself, Huck stepped out and glided along behind the men, cat-like, with bare feet, allowing them to keep just far enough ahead not to be invisible.

They moved up the river street three blocks, then turned to the left up a crossstreet. They went straight ahead, then, until they came to the path that led up Cardiff Hill; this they took. They passed by the old Welshman’s house, halfway up the hill, without hesitating, and still climbed upward. Good, thought Huck, they will bury it in the old quarry. But they never stopped at the quarry. They passed on, up the summit. They plunged into the narrow path between the tall sumach bushes, and were at once hidden in the gloom. Huck closed up and shortened his distance, now, for they would never be able to see him. He trotted along awhile; then slackened his pace, fearing he was gaining too fast; moved on a piece, then stopped altogether; listened; no sound; none, save that he seemed to hear the beating of his own heart. The hooting of an owl came over the hill—ominous sound! But no footsteps. Heavens, was everything lost! He was about to spring with winged feet, when a man cleared his throat not four feet from him! Huck’s heart shot into his throat, but he swallowed it again; and then he stood there shaking as if a dozen agues had taken charge of him at once, and so weak that he thought he must surely fall to the ground. He knew where he was. He knew he was within five steps of the stile leading into Widow Douglas’ grounds. Very well, he thought, let them bury it there; it won’t be hard to find.

Now there was a voice—a very low voice—Injun Joe’s:

“Damn her, maybe she’s got company—there’s lights, late as it is.”

“I can’t see any.”

This was that stranger’s voice—the stranger of the haunted house. A deadly chill went to Huck’s heart—this, then, was the “revenge” job! His thought was, to fly. Then he remembered that the Widow Douglas had been kind to him more than once, and maybe these men were going to murder her. He wished he dared venture to warn her; but he knew he didn’t dare—they might come and catch him. He thought all this and more in the moment that elapsed between the stranger’s remark and Injun Joe’s next—which was—

“Because the bush is in your way. Now—this way—now you see, don’t you?”

“Yes. Well, there is company there, I reckon. Better give it up.”

“Give it up, and I just leaving this country forever! Give it up and maybe never have another chance. I tell you again, as I’ve told you before, I don’t care for her swag—you may have it. But her husband was rough on me—many times he was rough on me—and mainly he was the justice of the peace that jugged me for a vagrant. And that ain’t all. It ain’t a millionth part of it! He had me horsewhipped!—horsewhipped in front of the jail, like a nigger!—with all the town looking on! Horsewhipped!—do you understand? He took advantage of me and died. But I’ll take it out of her.”

“Oh, don’t kill her! Don’t do that!”

“Kill? Who said anything about killing? I would kill him if he was here; but not her. When you want to get revenge on a woman you don’t kill her—bosh! you go for her looks. You slit her nostrils—you notch her ears like a sow!”

“By God, that’s—”

“Keep your opinion to yourself! It will be safest for you. I’ll tie her to the bed. If she bleeds to death, is that my fault? I’ll not cry, if she does. My friend, you’ll help me in this thing—for my sake—that’s why you’re here—I mightn’t be able alone. If you flinch, I’ll kill you. Do you understand that? And if I have to kill you, I’ll kill her—and then I reckon nobody’ll ever know much about who done this business.”

“Well, if it’s got to be done, let’s get at it. The quicker the better—I’m all in a shiver.”

“Do it now? And company there? Look here—I’ll get suspicious of you, first thing you know. No—we’ll wait till the lights are out—there’s no hurry.”

Huck felt that a silence was going to ensue—a thing still more awful than any amount of murderous talk; so he held his breath and stepped gingerly back; planted his foot carefully and firmly, after balancing, one-legged, in a precarious way and almost toppling over, first on one side and then on the other. He took another step back, with the same elaboration and the same risks; then another and another, and—a twig snapped under his foot! His breath stopped and he listened. There was no sound—the stillness was perfect. His gratitude was measureless. Now he turned in his tracks, between the walls of sumach bushes—turned himself as carefully as if he were a ship—and then stepped quickly but cautiously along. When he emerged at the quarry he felt secure, and so he picked up his nimble heels and flew. Down, down he sped, till he reached the Welshman’s. He banged at the door, and presently the heads of the old man and his two stalwart sons were thrust from windows.

“What’s the row there? Who’s banging? What do you want?”

“Let me in—quick! I’ll tell everything.”

“Why, who are you?”

“Huckleberry Finn—quick, let me in!”

“Huckleberry Finn, indeed! It ain’t a name to open many doors, I judge! But let him in, lads, and let’s see what’s the trouble.”

“Please don’t ever tell I told you,” were Huck’s first words when he got in. “Please don’t—I’d be killed, sure—but the widow’s been good friends to me sometimes, and I want to tell—I will tell if you’ll promise you won’t ever say it was me.”

“By George, he has got something to tell, or he wouldn’t act so!” exclaimed the old man; “out with it and nobody here’ll ever tell, lad.”

Three minutes later the old man and his sons, well armed, were up the hill, and just entering the sumach path on tiptoe, their weapons in their hands. Huck accompanied them no further. He hid behind a great bowlder and fell to listening. There was a lagging, anxious silence, and then all of a sudden there was an explosion of firearms and a cry.

Huck waited for no particulars. He sprang away and sped down the hill as fast as his legs could carry him.$kitap$, 1227) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 29, $kitap$Chapter XXX$kitap$, $kitap$As the earliest suspicion of dawn appeared on Sunday morning, Huck came groping up the hill and rapped gently at the old Welshman’s door. The inmates were asleep, but it was a sleep that was set on a hair-trigger, on account of the exciting episode of the night. A call came from a window:

“Who’s there!”

Huck’s scared voice answered in a low tone:

“Please let me in! It’s only Huck Finn!”

“It’s a name that can open this door night or day, lad!—and welcome!”

These were strange words to the vagabond boy’s ears, and the pleasantest he had ever heard. He could not recollect that the closing word had ever been applied in his case before. The door was quickly unlocked, and he entered. Huck was given a seat and the old man and his brace of tall sons speedily dressed themselves.

“Now, my boy, I hope you’re good and hungry, because breakfast will be ready as soon as the sun’s up, and we’ll have a piping hot one, too—make yourself easy about that! I and the boys hoped you’d turn up and stop here last night.”

“I was awful scared,” said Huck, “and I run. I took out when the pistols went off, and I didn’t stop for three mile. I’ve come now becuz I wanted to know about it, you know; and I come before daylight becuz I didn’t want to run across them devils, even if they was dead.”

“Well, poor chap, you do look as if you’d had a hard night of it—but there’s a bed here for you when you’ve had your breakfast. No, they ain’t dead, lad—we are sorry enough for that. You see we knew right where to put our hands on them, by your description; so we crept along on tiptoe till we got within fifteen feet of them—dark as a cellar that sumach path was—and just then I found I was going to sneeze. It was the meanest kind of luck! I tried to keep it back, but no use—’twas bound to come, and it did come! I was in the lead with my pistol raised, and when the sneeze started those scoundrels a-rustling to get out of the path, I sung out, ‘Fire boys!’ and blazed away at the place where the rustling was. So did the boys. But they were off in a jiffy, those villains, and we after them, down through the woods. I judge we never touched them. They fired a shot apiece as they started, but their bullets whizzed by and didn’t do us any harm. As soon as we lost the sound of their feet we quit chasing, and went down and stirred up the constables. They got a posse together, and went off to guard the river bank, and as soon as it is light the sheriff and a gang are going to beat up the woods. My boys will be with them presently. I wish we had some sort of description of those rascals—’twould help a good deal. But you couldn’t see what they were like, in the dark, lad, I suppose?”

“Oh yes; I saw them downtown and follered them.”

“Splendid! Describe them—describe them, my boy!”

“One’s the old deaf and dumb Spaniard that’s ben around here once or twice, and t’other’s a mean-looking, ragged—”

“That’s enough, lad, we know the men! Happened on them in the woods back of the widow’s one day, and they slunk away. Off with you, boys, and tell the sheriff—get your breakfast tomorrow morning!”

The Welshman’s sons departed at once. As they were leaving the room Huck sprang up and exclaimed:

“Oh, please don’t tell _any_body it was me that blowed on them! Oh, please!”

“All right if you say it, Huck, but you ought to have the credit of what you did.”

“Oh no, no! Please don’t tell!”

When the young men were gone, the old Welshman said:

“They won’t tell—and I won’t. But why don’t you want it known?”

Huck would not explain, further than to say that he already knew too much about one of those men and would not have the man know that he knew anything against him for the whole world—he would be killed for knowing it, sure.

The old man promised secrecy once more, and said:

“How did you come to follow these fellows, lad? Were they looking suspicious?”

Huck was silent while he framed a duly cautious reply. Then he said:

“Well, you see, I’m a kind of a hard lot,—least everybody says so, and I don’t see nothing agin it—and sometimes I can’t sleep much, on account of thinking about it and sort of trying to strike out a new way of doing. That was the way of it last night. I couldn’t sleep, and so I come along upstreet ’bout midnight, a-turning it all over, and when I got to that old shackly brick store by the Temperance Tavern, I backed up agin the wall to have another think. Well, just then along comes these two chaps slipping along close by me, with something under their arm, and I reckoned they’d stole it. One was a-smoking, and t’other one wanted a light; so they stopped right before me and the cigars lit up their faces and I see that the big one was the deaf and dumb Spaniard, by his white whiskers and the patch on his eye, and t’other one was a rusty, ragged-looking devil.”

“Could you see the rags by the light of the cigars?”

This staggered Huck for a moment. Then he said:

“Well, I don’t know—but somehow it seems as if I did.”

“Then they went on, and you—”

“Follered ’em—yes. That was it. I wanted to see what was up—they sneaked along so. I dogged ’em to the widder’s stile, and stood in the dark and heard the ragged one beg for the widder, and the Spaniard swear he’d spile her looks just as I told you and your two—”

“What! The deaf and dumb man said all that!”

Huck had made another terrible mistake! He was trying his best to keep the old man from getting the faintest hint of who the Spaniard might be, and yet his tongue seemed determined to get him into trouble in spite of all he could do. He made several efforts to creep out of his scrape, but the old man’s eye was upon him and he made blunder after blunder. Presently the Welshman said:

“My boy, don’t be afraid of me. I wouldn’t hurt a hair of your head for all the world. No—I’d protect you—I’d protect you. This Spaniard is not deaf and dumb; you’ve let that slip without intending it; you can’t cover that up now. You know something about that Spaniard that you want to keep dark. Now trust me—tell me what it is, and trust me—I won’t betray you.”

Huck looked into the old man’s honest eyes a moment, then bent over and whispered in his ear:

“’Tain’t a Spaniard—it’s Injun Joe!”

The Welshman almost jumped out of his chair. In a moment he said:

“It’s all plain enough, now. When you talked about notching ears and slitting noses I judged that that was your own embellishment, because white men don’t take that sort of revenge. But an Injun! That’s a different matter altogether.”

During breakfast the talk went on, and in the course of it the old man said that the last thing which he and his sons had done, before going to bed, was to get a lantern and examine the stile and its vicinity for marks of blood. They found none, but captured a bulky bundle of—

“Of what?”

If the words had been lightning they could not have leaped with a more stunning suddenness from Huck’s blanched lips. His eyes were staring wide, now, and his breath suspended—waiting for the answer. The Welshman started—stared in return—three seconds—five seconds—ten—then replied:

“Of burglar’s tools. Why, what’s the matter with you?”

Huck sank back, panting gently, but deeply, unutterably grateful. The Welshman eyed him gravely, curiously—and presently said:

“Yes, burglar’s tools. That appears to relieve you a good deal. But what did give you that turn? What were you expecting we’d found?”

Huck was in a close place—the inquiring eye was upon him—he would have given anything for material for a plausible answer—nothing suggested itself—the inquiring eye was boring deeper and deeper—a senseless reply offered—there was no time to weigh it, so at a venture he uttered it—feebly:

“Sunday-school books, maybe.”

Poor Huck was too distressed to smile, but the old man laughed loud and joyously, shook up the details of his anatomy from head to foot, and ended by saying that such a laugh was money in a man’s pocket, because it cut down the doctor’s bill like everything. Then he added:

“Poor old chap, you’re white and jaded—you ain’t well a bit—no wonder you’re a little flighty and off your balance. But you’ll come out of it. Rest and sleep will fetch you out all right, I hope.”

Huck was irritated to think he had been such a goose and betrayed such a suspicious excitement, for he had dropped the idea that the parcel brought from the tavern was the treasure, as soon as he had heard the talk at the widow’s stile. He had only thought it was not the treasure, however—he had not known that it wasn’t—and so the suggestion of a captured bundle was too much for his self-possession. But on the whole he felt glad the little episode had happened, for now he knew beyond all question that that bundle was not the bundle, and so his mind was at rest and exceedingly comfortable. In fact, everything seemed to be drifting just in the right direction, now; the treasure must be still in No. 2, the men would be captured and jailed that day, and he and Tom could seize the gold that night without any trouble or any fear of interruption.

Just as breakfast was completed there was a knock at the door. Huck jumped for a hiding-place, for he had no mind to be connected even remotely with the late event. The Welshman admitted several ladies and gentlemen, among them the Widow Douglas, and noticed that groups of citizens were climbing up the hill—to stare at the stile. So the news had spread. The Welshman had to tell the story of the night to the visitors. The widow’s gratitude for her preservation was outspoken.

“Don’t say a word about it, madam. There’s another that you’re more beholden to than you are to me and my boys, maybe, but he don’t allow me to tell his name. We wouldn’t have been there but for him.”

Of course this excited a curiosity so vast that it almost belittled the main matter—but the Welshman allowed it to eat into the vitals of his visitors, and through them be transmitted to the whole town, for he refused to part with his secret. When all else had been learned, the widow said:

“I went to sleep reading in bed and slept straight through all that noise. Why didn’t you come and wake me?”

“We judged it warn’t worth while. Those fellows warn’t likely to come again—they hadn’t any tools left to work with, and what was the use of waking you up and scaring you to death? My three negro men stood guard at your house all the rest of the night. They’ve just come back.”

More visitors came, and the story had to be told and retold for a couple of hours more.

There was no Sabbath-school during day-school vacation, but everybody was early at church. The stirring event was well canvassed. News came that not a sign of the two villains had been yet discovered. When the sermon was finished, Judge Thatcher’s wife dropped alongside of Mrs. Harper as she moved down the aisle with the crowd and said:

“Is my Becky going to sleep all day? I just expected she would be tired to death.”

“Your Becky?”

“Yes,” with a startled look—“didn’t she stay with you last night?”

“Why, no.”

Mrs. Thatcher turned pale, and sank into a pew, just as Aunt Polly, talking briskly with a friend, passed by. Aunt Polly said:

“Goodmorning, Mrs. Thatcher. Goodmorning, Mrs. Harper. I’ve got a boy that’s turned up missing. I reckon my Tom stayed at your house last night—one of you. And now he’s afraid to come to church. I’ve got to settle with him.”

Mrs. Thatcher shook her head feebly and turned paler than ever.

“He didn’t stay with us,” said Mrs. Harper, beginning to look uneasy. A marked anxiety came into Aunt Polly’s face.

“Joe Harper, have you seen my Tom this morning?”

“No’m.”

“When did you see him last?”

Joe tried to remember, but was not sure he could say. The people had stopped moving out of church. Whispers passed along, and a boding uneasiness took possession of every countenance. Children were anxiously questioned, and young teachers. They all said they had not noticed whether Tom and Becky were on board the ferryboat on the homeward trip; it was dark; no one thought of inquiring if any one was missing. One young man finally blurted out his fear that they were still in the cave! Mrs. Thatcher swooned away. Aunt Polly fell to crying and wringing her hands.

The alarm swept from lip to lip, from group to group, from street to street, and within five minutes the bells were wildly clanging and the whole town was up! The Cardiff Hill episode sank into instant insignificance, the burglars were forgotten, horses were saddled, skiffs were manned, the ferryboat ordered out, and before the horror was half an hour old, two hundred men were pouring down highroad and river toward the cave.

All the long afternoon the village seemed empty and dead. Many women visited Aunt Polly and Mrs. Thatcher and tried to comfort them. They cried with them, too, and that was still better than words. All the tedious night the town waited for news; but when the morning dawned at last, all the word that came was, “Send more candles—and send food.” Mrs. Thatcher was almost crazed; and Aunt Polly, also. Judge Thatcher sent messages of hope and encouragement from the cave, but they conveyed no real cheer.

The old Welshman came home toward daylight, spattered with candle-grease, smeared with clay, and almost worn out. He found Huck still in the bed that had been provided for him, and delirious with fever. The physicians were all at the cave, so the Widow Douglas came and took charge of the patient. She said she would do her best by him, because, whether he was good, bad, or indifferent, he was the Lord’s, and nothing that was the Lord’s was a thing to be neglected. The Welshman said Huck had good spots in him, and the widow said:

“You can depend on it. That’s the Lord’s mark. He don’t leave it off. He never does. Puts it somewhere on every creature that comes from his hands.”

Early in the forenoon parties of jaded men began to straggle into the village, but the strongest of the citizens continued searching. All the news that could be gained was that remotenesses of the cavern were being ransacked that had never been visited before; that every corner and crevice was going to be thoroughly searched; that wherever one wandered through the maze of passages, lights were to be seen flitting hither and thither in the distance, and shoutings and pistol-shots sent their hollow reverberations to the ear down the sombre aisles. In one place, far from the section usually traversed by tourists, the names “BECKY & TOM” had been found traced upon the rocky wall with candle-smoke, and near at hand a grease-soiled bit of ribbon. Mrs. Thatcher recognized the ribbon and cried over it. She said it was the last relic she should ever have of her child; and that no other memorial of her could ever be so precious, because this one parted latest from the living body before the awful death came. Some said that now and then, in the cave, a far-away speck of light would glimmer, and then a glorious shout would burst forth and a score of men go trooping down the echoing aisle—and then a sickening disappointment always followed; the children were not there; it was only a searcher’s light.

Three dreadful days and nights dragged their tedious hours along, and the village sank into a hopeless stupor. No one had heart for anything. The accidental discovery, just made, that the proprietor of the Temperance Tavern kept liquor on his premises, scarcely fluttered the public pulse, tremendous as the fact was. In a lucid interval, Huck feebly led up to the subject of taverns, and finally asked—dimly dreading the worst—if anything had been discovered at the Temperance Tavern since he had been ill.

“Yes,” said the widow.

Huck started up in bed, wild-eyed:

“What? What was it?”

“Liquor!—and the place has been shut up. Lie down, child—what a turn you did give me!”

“Only tell me just one thing—only just one—please! Was it Tom Sawyer that found it?”

The widow burst into tears. “Hush, hush, child, hush! I’ve told you before, you must not talk. You are very, very sick!”

Then nothing but liquor had been found; there would have been a great powwow if it had been the gold. So the treasure was gone forever—gone forever! But what could she be crying about? Curious that she should cry.

These thoughts worked their dim way through Huck’s mind, and under the weariness they gave him he fell asleep. The widow said to herself:

“There—he’s asleep, poor wreck. Tom Sawyer find it! Pity but somebody could find Tom Sawyer! Ah, there ain’t many left, now, that’s got hope enough, or strength enough, either, to go on searching.”$kitap$, 1441) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 30, $kitap$Chapter XXXI$kitap$, $kitap$Now to return to Tom and Becky’s share in the picnic. They tripped along the murky aisles with the rest of the company, visiting the familiar wonders of the cave—wonders dubbed with rather over-descriptive names, such as “The Drawing-Room,” “The Cathedral,” “Aladdin’s Palace,” and so on. Presently the hide-and-seek frolicking began, and Tom and Becky engaged in it with zeal until the exertion began to grow a trifle wearisome; then they wandered down a sinuous avenue holding their candles aloft and reading the tangled webwork of names, dates, postoffice addresses, and mottoes with which the rocky walls had been frescoed (in candle-smoke). Still drifting along and talking, they scarcely noticed that they were now in a part of the cave whose walls were not frescoed. They smoked their own names under an overhanging shelf and moved on. Presently they came to a place where a little stream of water, trickling over a ledge and carrying a limestone sediment with it, had, in the slow-dragging ages, formed a laced and ruffled Niagara in gleaming and imperishable stone. Tom squeezed his small body behind it in order to illuminate it for Becky’s gratification. He found that it curtained a sort of steep natural stairway which was enclosed between narrow walls, and at once the ambition to be a discoverer seized him.

Becky responded to his call, and they made a smoke-mark for future guidance, and started upon their quest. They wound this way and that, far down into the secret depths of the cave, made another mark, and branched off in search of novelties to tell the upper world about. In one place they found a spacious cavern, from whose ceiling depended a multitude of shining stalactites of the length and circumference of a man’s leg; they walked all about it, wondering and admiring, and presently left it by one of the numerous passages that opened into it. This shortly brought them to a bewitching spring, whose basin was incrusted with a frostwork of glittering crystals; it was in the midst of a cavern whose walls were supported by many fantastic pillars which had been formed by the joining of great stalactites and stalagmites together, the result of the ceaseless water-drip of centuries. Under the roof vast knots of bats had packed themselves together, thousands in a bunch; the lights disturbed the creatures and they came flocking down by hundreds, squeaking and darting furiously at the candles. Tom knew their ways and the danger of this sort of conduct. He seized Becky’s hand and hurried her into the first corridor that offered; and none too soon, for a bat struck Becky’s light out with its wing while she was passing out of the cavern. The bats chased the children a good distance; but the fugitives plunged into every new passage that offered, and at last got rid of the perilous things. Tom found a subterranean lake, shortly, which stretched its dim length away until its shape was lost in the shadows. He wanted to explore its borders, but concluded that it would be best to sit down and rest awhile, first. Now, for the first time, the deep stillness of the place laid a clammy hand upon the spirits of the children. Becky said:

“Why, I didn’t notice, but it seems ever so long since I heard any of the others.”

“Come to think, Becky, we are away down below them—and I don’t know how far away north, or south, or east, or whichever it is. We couldn’t hear them here.”

Becky grew apprehensive.

“I wonder how long we’ve been down here, Tom? We better start back.”

“Yes, I reckon we better. P’raps we better.”

“Can you find the way, Tom? It’s all a mixed-up crookedness to me.”

“I reckon I could find it—but then the bats. If they put our candles out it will be an awful fix. Let’s try some other way, so as not to go through there.”

“Well. But I hope we won’t get lost. It would be so awful!” and the girl shuddered at the thought of the dreadful possibilities.

They started through a corridor, and traversed it in silence a long way, glancing at each new opening, to see if there was anything familiar about the look of it; but they were all strange. Every time Tom made an examination, Becky would watch his face for an encouraging sign, and he would say cheerily:

“Oh, it’s all right. This ain’t the one, but we’ll come to it right away!”

But he felt less and less hopeful with each failure, and presently began to turn off into diverging avenues at sheer random, in desperate hope of finding the one that was wanted. He still said it was “all right,” but there was such a leaden dread at his heart that the words had lost their ring and sounded just as if he had said, “All is lost!” Becky clung to his side in an anguish of fear, and tried hard to keep back the tears, but they would come. At last she said:

“Oh, Tom, never mind the bats, let’s go back that way! We seem to get worse and worse off all the time.”

“Listen!” said he.

Profound silence; silence so deep that even their breathings were conspicuous in the hush. Tom shouted. The call went echoing down the empty aisles and died out in the distance in a faint sound that resembled a ripple of mocking laughter.

“Oh, don’t do it again, Tom, it is too horrid,” said Becky.

“It is horrid, but I better, Becky; they might hear us, you know,” and he shouted again.

The “might” was even a chillier horror than the ghostly laughter, it so confessed a perishing hope. The children stood still and listened; but there was no result. Tom turned upon the back track at once, and hurried his steps. It was but a little while before a certain indecision in his manner revealed another fearful fact to Becky—he could not find his way back!

“Oh, Tom, you didn’t make any marks!”

“Becky, I was such a fool! Such a fool! I never thought we might want to come back! No—I can’t find the way. It’s all mixed up.”

“Tom, Tom, we’re lost! we’re lost! We never can get out of this awful place! Oh, why did we ever leave the others!”

She sank to the ground and burst into such a frenzy of crying that Tom was appalled with the idea that she might die, or lose her reason. He sat down by her and put his arms around her; she buried her face in his bosom, she clung to him, she poured out her terrors, her unavailing regrets, and the far echoes turned them all to jeering laughter. Tom begged her to pluck up hope again, and she said she could not. He fell to blaming and abusing himself for getting her into this miserable situation; this had a better effect. She said she would try to hope again, she would get up and follow wherever he might lead if only he would not talk like that any more. For he was no more to blame than she, she said.

So they moved on again—aimlessly—simply at random—all they could do was to move, keep moving. For a little while, hope made a show of reviving—not with any reason to back it, but only because it is its nature to revive when the spring has not been taken out of it by age and familiarity with failure.

By-and-by Tom took Becky’s candle and blew it out. This economy meant so much! Words were not needed. Becky understood, and her hope died again. She knew that Tom had a whole candle and three or four pieces in his pockets—yet he must economize.

By-and-by, fatigue began to assert its claims; the children tried to pay attention, for it was dreadful to think of sitting down when time was grown to be so precious, moving, in some direction, in any direction, was at least progress and might bear fruit; but to sit down was to invite death and shorten its pursuit.

At last Becky’s frail limbs refused to carry her farther. She sat down. Tom rested with her, and they talked of home, and the friends there, and the comfortable beds and, above all, the light! Becky cried, and Tom tried to think of some way of comforting her, but all his encouragements were grown thread-bare with use, and sounded like sarcasms. Fatigue bore so heavily upon Becky that she drowsed off to sleep. Tom was grateful. He sat looking into her drawn face and saw it grow smooth and natural under the influence of pleasant dreams; and by-and-by a smile dawned and rested there. The peaceful face reflected somewhat of peace and healing into his own spirit, and his thoughts wandered away to bygone times and dreamy memories. While he was deep in his musings, Becky woke up with a breezy little laugh—but it was stricken dead upon her lips, and a groan followed it.

“Oh, how could I sleep! I wish I never, never had waked! No! No, I don’t, Tom! Don’t look so! I won’t say it again.”

“I’m glad you’ve slept, Becky; you’ll feel rested, now, and we’ll find the way out.”

“We can try, Tom; but I’ve seen such a beautiful country in my dream. I reckon we are going there.”

“Maybe not, maybe not. Cheer up, Becky, and let’s go on trying.”

They rose up and wandered along, hand in hand and hopeless. They tried to estimate how long they had been in the cave, but all they knew was that it seemed days and weeks, and yet it was plain that this could not be, for their candles were not gone yet. A long time after this—they could not tell how long—Tom said they must go softly and listen for dripping water—they must find a spring. They found one presently, and Tom said it was time to rest again. Both were cruelly tired, yet Becky said she thought she could go a little farther. She was surprised to hear Tom dissent. She could not understand it. They sat down, and Tom fastened his candle to the wall in front of them with some clay. Thought was soon busy; nothing was said for some time. Then Becky broke the silence:

“Tom, I am so hungry!”

Tom took something out of his pocket.

“Do you remember this?” said he.

Becky almost smiled.

“It’s our wedding-cake, Tom.”

“Yes—I wish it was as big as a barrel, for it’s all we’ve got.”

“I saved it from the picnic for us to dream on, Tom, the way grownup people do with wedding-cake—but it’ll be our—”

She dropped the sentence where it was. Tom divided the cake and Becky ate with good appetite, while Tom nibbled at his moiety. There was abundance of cold water to finish the feast with. By-and-by Becky suggested that they move on again. Tom was silent a moment. Then he said:

“Becky, can you bear it if I tell you something?”

Becky’s face paled, but she thought she could.

“Well, then, Becky, we must stay here, where there’s water to drink. That little piece is our last candle!”

Becky gave loose to tears and wailings. Tom did what he could to comfort her, but with little effect. At length Becky said:

“Tom!”

“Well, Becky?”

“They’ll miss us and hunt for us!”

“Yes, they will! Certainly they will!”

“Maybe they’re hunting for us now, Tom.”

“Why, I reckon maybe they are. I hope they are.”

“When would they miss us, Tom?”

“When they get back to the boat, I reckon.”

“Tom, it might be dark then—would they notice we hadn’t come?”

“I don’t know. But anyway, your mother would miss you as soon as they got home.”

A frightened look in Becky’s face brought Tom to his senses and he saw that he had made a blunder. Becky was not to have gone home that night! The children became silent and thoughtful. In a moment a new burst of grief from Becky showed Tom that the thing in his mind had struck hers also—that the Sabbath morning might be half spent before Mrs. Thatcher discovered that Becky was not at Mrs. Harper’s.

The children fastened their eyes upon their bit of candle and watched it melt slowly and pitilessly away; saw the half inch of wick stand alone at last; saw the feeble flame rise and fall, climb the thin column of smoke, linger at its top a moment, and then—the horror of utter darkness reigned!

How long afterward it was that Becky came to a slow consciousness that she was crying in Tom’s arms, neither could tell. All that they knew was, that after what seemed a mighty stretch of time, both awoke out of a dead stupor of sleep and resumed their miseries once more. Tom said it might be Sunday, now—maybe Monday. He tried to get Becky to talk, but her sorrows were too oppressive, all her hopes were gone. Tom said that they must have been missed long ago, and no doubt the search was going on. He would shout and maybe some one would come. He tried it; but in the darkness the distant echoes sounded so hideously that he tried it no more.

The hours wasted away, and hunger came to torment the captives again. A portion of Tom’s half of the cake was left; they divided and ate it. But they seemed hungrier than before. The poor morsel of food only whetted desire.

By-and-by Tom said:

“SH! Did you hear that?”

Both held their breath and listened. There was a sound like the faintest, far-off shout. Instantly Tom answered it, and leading Becky by the hand, started groping down the corridor in its direction. Presently he listened again; again the sound was heard, and apparently a little nearer.

“It’s them!” said Tom; “they’re coming! Come along, Becky—we’re all right now!”

The joy of the prisoners was almost overwhelming. Their speed was slow, however, because pitfalls were somewhat common, and had to be guarded against. They shortly came to one and had to stop. It might be three feet deep, it might be a hundred—there was no passing it at any rate. Tom got down on his breast and reached as far down as he could. No bottom. They must stay there and wait until the searchers came. They listened; evidently the distant shoutings were growing more distant! a moment or two more and they had gone altogether. The heart-sinking misery of it! Tom whooped until he was hoarse, but it was of no use. He talked hopefully to Becky; but an age of anxious waiting passed and no sounds came again.

The children groped their way back to the spring. The weary time dragged on; they slept again, and awoke famished and woe-stricken. Tom believed it must be Tuesday by this time.

Now an idea struck him. There were some side passages near at hand. It would be better to explore some of these than bear the weight of the heavy time in idleness. He took a kite-line from his pocket, tied it to a projection, and he and Becky started, Tom in the lead, unwinding the line as he groped along. At the end of twenty steps the corridor ended in a “jumping-off place.” Tom got down on his knees and felt below, and then as far around the corner as he could reach with his hands conveniently; he made an effort to stretch yet a little farther to the right, and at that moment, not twenty yards away, a human hand, holding a candle, appeared from behind a rock! Tom lifted up a glorious shout, and instantly that hand was followed by the body it belonged to—Injun Joe’s! Tom was paralyzed; he could not move. He was vastly gratified the next moment, to see the “Spaniard” take to his heels and get himself out of sight. Tom wondered that Joe had not recognized his voice and come over and killed him for testifying in court. But the echoes must have disguised the voice. Without doubt, that was it, he reasoned. Tom’s fright weakened every muscle in his body. He said to himself that if he had strength enough to get back to the spring he would stay there, and nothing should tempt him to run the risk of meeting Injun Joe again. He was careful to keep from Becky what it was he had seen. He told her he had only shouted “for luck.”

But hunger and wretchedness rise superior to fears in the long run. Another tedious wait at the spring and another long sleep brought changes. The children awoke tortured with a raging hunger. Tom believed that it must be Wednesday or Thursday or even Friday or Saturday, now, and that the search had been given over. He proposed to explore another passage. He felt willing to risk Injun Joe and all other terrors. But Becky was very weak. She had sunk into a dreary apathy and would not be roused. She said she would wait, now, where she was, and die—it would not be long. She told Tom to go with the kite-line and explore if he chose; but she implored him to come back every little while and speak to her; and she made him promise that when the awful time came, he would stay by her and hold her hand until all was over.

Tom kissed her, with a choking sensation in his throat, and made a show of being confident of finding the searchers or an escape from the cave; then he took the kite-line in his hand and went groping down one of the passages on his hands and knees, distressed with hunger and sick with bodings of coming doom.$kitap$, 1423) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 31, $kitap$Chapter XXXII$kitap$, $kitap$Tuesday afternoon came, and waned to the twilight. The village of St. Petersburg still mourned. The lost children had not been found. Public prayers had been offered up for them, and many and many a private prayer that had the petitioner’s whole heart in it; but still no good news came from the cave. The majority of the searchers had given up the quest and gone back to their daily avocations, saying that it was plain the children could never be found. Mrs. Thatcher was very ill, and a great part of the time delirious. People said it was heartbreaking to hear her call her child, and raise her head and listen a whole minute at a time, then lay it wearily down again with a moan. Aunt Polly had drooped into a settled melancholy, and her gray hair had grown almost white. The village went to its rest on Tuesday night, sad and forlorn.

Away in the middle of the night a wild peal burst from the village bells, and in a moment the streets were swarming with frantic half-clad people, who shouted, “Turn out! turn out! they’re found! they’re found!” Tin pans and horns were added to the din, the population massed itself and moved toward the river, met the children coming in an open carriage drawn by shouting citizens, thronged around it, joined its homeward march, and swept magnificently up the main street roaring huzzah after huzzah!

The village was illuminated; nobody went to bed again; it was the greatest night the little town had ever seen. During the first half-hour a procession of villagers filed through Judge Thatcher’s house, seized the saved ones and kissed them, squeezed Mrs. Thatcher’s hand, tried to speak but couldn’t—and drifted out raining tears all over the place.

Aunt Polly’s happiness was complete, and Mrs. Thatcher’s nearly so. It would be complete, however, as soon as the messenger dispatched with the great news to the cave should get the word to her husband. Tom lay upon a sofa with an eager auditory about him and told the history of the wonderful adventure, putting in many striking additions to adorn it withal; and closed with a description of how he left Becky and went on an exploring expedition; how he followed two avenues as far as his kite-line would reach; how he followed a third to the fullest stretch of the kite-line, and was about to turn back when he glimpsed a far-off speck that looked like daylight; dropped the line and groped toward it, pushed his head and shoulders through a small hole, and saw the broad Mississippi rolling by!

And if it had only happened to be night he would not have seen that speck of daylight and would not have explored that passage any more! He told how he went back for Becky and broke the good news and she told him not to fret her with such stuff, for she was tired, and knew she was going to die, and wanted to. He described how he labored with her and convinced her; and how she almost died for joy when she had groped to where she actually saw the blue speck of daylight; how he pushed his way out at the hole and then helped her out; how they sat there and cried for gladness; how some men came along in a skiff and Tom hailed them and told them their situation and their famished condition; how the men didn’t believe the wild tale at first, “because,” said they, “you are five miles down the river below the valley the cave is in”—then took them aboard, rowed to a house, gave them supper, made them rest till two or three hours after dark and then brought them home.

Before day-dawn, Judge Thatcher and the handful of searchers with him were tracked out, in the cave, by the twine clews they had strung behind them, and informed of the great news.

Three days and nights of toil and hunger in the cave were not to be shaken off at once, as Tom and Becky soon discovered. They were bedridden all of Wednesday and Thursday, and seemed to grow more and more tired and worn, all the time. Tom got about, a little, on Thursday, was downtown Friday, and nearly as whole as ever Saturday; but Becky did not leave her room until Sunday, and then she looked as if she had passed through a wasting illness.

Tom learned of Huck’s sickness and went to see him on Friday, but could not be admitted to the bedroom; neither could he on Saturday or Sunday. He was admitted daily after that, but was warned to keep still about his adventure and introduce no exciting topic. The Widow Douglas stayed by to see that he obeyed. At home Tom learned of the Cardiff Hill event; also that the “ragged man’s” body had eventually been found in the river near the ferry-landing; he had been drowned while trying to escape, perhaps.

About a fortnight after Tom’s rescue from the cave, he started off to visit Huck, who had grown plenty strong enough, now, to hear exciting talk, and Tom had some that would interest him, he thought. Judge Thatcher’s house was on Tom’s way, and he stopped to see Becky. The Judge and some friends set Tom to talking, and some one asked him ironically if he wouldn’t like to go to the cave again. Tom said he thought he wouldn’t mind it. The Judge said:

“Well, there are others just like you, Tom, I’ve not the least doubt. But we have taken care of that. Nobody will get lost in that cave any more.”

“Why?”

“Because I had its big door sheathed with boiler iron two weeks ago, and triple-locked—and I’ve got the keys.”

Tom turned as white as a sheet.

“What’s the matter, boy! Here, run, somebody! Fetch a glass of water!”

The water was brought and thrown into Tom’s face.

“Ah, now you’re all right. What was the matter with you, Tom?”

“Oh, Judge, Injun Joe’s in the cave!”$kitap$, 486) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 32, $kitap$Chapter XXXIII$kitap$, $kitap$Within a few minutes the news had spread, and a dozen skiff-loads of men were on their way to McDougal’s cave, and the ferryboat, well filled with passengers, soon followed. Tom Sawyer was in the skiff that bore Judge Thatcher.

When the cave door was unlocked, a sorrowful sight presented itself in the dim twilight of the place. Injun Joe lay stretched upon the ground, dead, with his face close to the crack of the door, as if his longing eyes had been fixed, to the latest moment, upon the light and the cheer of the free world outside. Tom was touched, for he knew by his own experience how this wretch had suffered. His pity was moved, but nevertheless he felt an abounding sense of relief and security, now, which revealed to him in a degree which he had not fully appreciated before how vast a weight of dread had been lying upon him since the day he lifted his voice against this bloody-minded outcast.

Injun Joe’s bowie-knife lay close by, its blade broken in two. The great foundation-beam of the door had been chipped and hacked through, with tedious labor; useless labor, too, it was, for the native rock formed a sill outside it, and upon that stubborn material the knife had wrought no effect; the only damage done was to the knife itself. But if there had been no stony obstruction there the labor would have been useless still, for if the beam had been wholly cut away Injun Joe could not have squeezed his body under the door, and he knew it. So he had only hacked that place in order to be doing something—in order to pass the weary time—in order to employ his tortured faculties. Ordinarily one could find half a dozen bits of candle stuck around in the crevices of this vestibule, left there by tourists; but there were none now. The prisoner had searched them out and eaten them. He had also contrived to catch a few bats, and these, also, he had eaten, leaving only their claws. The poor unfortunate had starved to death. In one place, near at hand, a stalagmite had been slowly growing up from the ground for ages, builded by the water-drip from a stalactite overhead. The captive had broken off the stalagmite, and upon the stump had placed a stone, wherein he had scooped a shallow hollow to catch the precious drop that fell once in every three minutes with the dreary regularity of a clock-tick—a dessertspoonful once in four and twenty hours. That drop was falling when the Pyramids were new; when Troy fell; when the foundations of Rome were laid; when Christ was crucified; when the Conqueror created the British empire; when Columbus sailed; when the massacre at Lexington was “news.”

It is falling now; it will still be falling when all these things shall have sunk down the afternoon of history, and the twilight of tradition, and been swallowed up in the thick night of oblivion. Has everything a purpose and a mission? Did this drop fall patiently during five thousand years to be ready for this flitting human insect’s need? and has it another important object to accomplish ten thousand years to come? No matter. It is many and many a year since the hapless half-breed scooped out the stone to catch the priceless drops, but to this day the tourist stares longest at that pathetic stone and that slow-dropping water when he comes to see the wonders of McDougal’s cave. Injun Joe’s cup stands first in the list of the cavern’s marvels; even “Aladdin’s Palace” cannot rival it.

Injun Joe was buried near the mouth of the cave; and people flocked there in boats and wagons from the towns and from all the farms and hamlets for seven miles around; they brought their children, and all sorts of provisions, and confessed that they had had almost as satisfactory a time at the funeral as they could have had at the hanging.

This funeral stopped the further growth of one thing—the petition to the governor for Injun Joe’s pardon. The petition had been largely signed; many tearful and eloquent meetings had been held, and a committee of sappy women been appointed to go in deep mourning and wail around the governor, and implore him to be a merciful ass and trample his duty under foot. Injun Joe was believed to have killed five citizens of the village, but what of that? If he had been Satan himself there would have been plenty of weaklings ready to scribble their names to a pardon-petition, and drip a tear on it from their permanently impaired and leaky water-works.

The morning after the funeral Tom took Huck to a private place to have an important talk. Huck had learned all about Tom’s adventure from the Welshman and the Widow Douglas, by this time, but Tom said he reckoned there was one thing they had not told him; that thing was what he wanted to talk about now. Huck’s face saddened. He said:

“I know what it is. You got into No. 2 and never found anything but whiskey. Nobody told me it was you; but I just knowed it must ’a’ ben you, soon as I heard ’bout that whiskey business; and I knowed you hadn’t got the money becuz you’d ’a’ got at me some way or other and told me even if you was mum to everybody else. Tom, something’s always told me we’d never get holt of that swag.”

“Why, Huck, I never told on that tavern-keeper. You know his tavern was all right the Saturday I went to the picnic. Don’t you remember you was to watch there that night?”

“Oh yes! Why, it seems ’bout a year ago. It was that very night that I follered Injun Joe to the widder’s.”

“You followed him?”

“Yes—but you keep mum. I reckon Injun Joe’s left friends behind him, and I don’t want ’em souring on me and doing me mean tricks. If it hadn’t ben for me he’d be down in Texas now, all right.”

Then Huck told his entire adventure in confidence to Tom, who had only heard of the Welshman’s part of it before.

“Well,” said Huck, presently, coming back to the main question, “whoever nipped the whiskey in No. 2, nipped the money, too, I reckon—anyways it’s a goner for us, Tom.”

“Huck, that money wasn’t ever in No. 2!”

“What!” Huck searched his comrade’s face keenly. “Tom, have you got on the track of that money again?”

“Huck, it’s in the cave!”

Huck’s eyes blazed.

“Say it again, Tom.”

“The money’s in the cave!”

“Tom—honest injun, now—is it fun, or earnest?”

“Earnest, Huck—just as earnest as ever I was in my life. Will you go in there with me and help get it out?”

“I bet I will! I will if it’s where we can blaze our way to it and not get lost.”

“Huck, we can do that without the least little bit of trouble in the world.”

“Good as wheat! What makes you think the money’s—”

“Huck, you just wait till we get in there. If we don’t find it I’ll agree to give you my drum and every thing I’ve got in the world. I will, by jings.”

“All right—it’s a whiz. When do you say?”

“Right now, if you say it. Are you strong enough?”

“Is it far in the cave? I ben on my pins a little, three or four days, now, but I can’t walk more’n a mile, Tom—least I don’t think I could.”

“It’s about five mile into there the way anybody but me would go, Huck, but there’s a mighty short cut that they don’t anybody but me know about. Huck, I’ll take you right to it in a skiff. I’ll float the skiff down there, and I’ll pull it back again all by myself. You needn’t ever turn your hand over.”

“Less start right off, Tom.”

“All right. We want some bread and meat, and our pipes, and a little bag or two, and two or three kite-strings, and some of these new-fangled things they call lucifer matches. I tell you, many’s the time I wished I had some when I was in there before.”

A trifle after noon the boys borrowed a small skiff from a citizen who was absent, and got under way at once. When they were several miles below “Cave Hollow,” Tom said:

“Now you see this bluff here looks all alike all the way down from the cave hollow—no houses, no wood-yards, bushes all alike. But do you see that white place up yonder where there’s been a landslide? Well, that’s one of my marks. We’ll get ashore, now.”

They landed.

“Now, Huck, where we’re a-standing you could touch that hole I got out of with a fishing-pole. See if you can find it.”

Huck searched all the place about, and found nothing. Tom proudly marched into a thick clump of sumach bushes and said:

“Here you are! Look at it, Huck; it’s the snuggest hole in this country. You just keep mum about it. All along I’ve been wanting to be a robber, but I knew I’d got to have a thing like this, and where to run across it was the bother. We’ve got it now, and we’ll keep it quiet, only we’ll let Joe Harper and Ben Rogers in—because of course there’s got to be a Gang, or else there wouldn’t be any style about it. Tom Sawyer’s Gang—it sounds splendid, don’t it, Huck?”

“Well, it just does, Tom. And who’ll we rob?”

“Oh, most anybody. Waylay people—that’s mostly the way.”

“And kill them?”

“No, not always. Hive them in the cave till they raise a ransom.”

“What’s a ransom?”

“Money. You make them raise all they can, off’n their friends; and after you’ve kept them a year, if it ain’t raised then you kill them. That’s the general way. Only you don’t kill the women. You shut up the women, but you don’t kill them. They’re always beautiful and rich, and awfully scared. You take their watches and things, but you always take your hat off and talk polite. They ain’t anybody as polite as robbers—you’ll see that in any book. Well, the women get to loving you, and after they’ve been in the cave a week or two weeks they stop crying and after that you couldn’t get them to leave. If you drove them out they’d turn right around and come back. It’s so in all the books.”

“Why, it’s real bully, Tom. I believe it’s better’n to be a pirate.”

“Yes, it’s better in some ways, because it’s close to home and circuses and all that.”

By this time everything was ready and the boys entered the hole, Tom in the lead. They toiled their way to the farther end of the tunnel, then made their spliced kite-strings fast and moved on. A few steps brought them to the spring, and Tom felt a shudder quiver all through him. He showed Huck the fragment of candle-wick perched on a lump of clay against the wall, and described how he and Becky had watched the flame struggle and expire.

The boys began to quiet down to whispers, now, for the stillness and gloom of the place oppressed their spirits. They went on, and presently entered and followed Tom’s other corridor until they reached the “jumping-off place.” The candles revealed the fact that it was not really a precipice, but only a steep clay hill twenty or thirty feet high. Tom whispered:

“Now I’ll show you something, Huck.”

He held his candle aloft and said:

“Look as far around the corner as you can. Do you see that? There—on the big rock over yonder—done with candle-smoke.”

“Tom, it’s a cross!”

“Now where’s your Number Two? ‘under the cross,’ hey? Right yonder’s where I saw Injun Joe poke up his candle, Huck!”

Huck stared at the mystic sign awhile, and then said with a shaky voice:

“Tom, less git out of here!”

“What! and leave the treasure?”

“Yes—leave it. Injun Joe’s ghost is round about there, certain.”

“No it ain’t, Huck, no it ain’t. It would ha’nt the place where he died—away out at the mouth of the cave—five mile from here.”

“No, Tom, it wouldn’t. It would hang round the money. I know the ways of ghosts, and so do you.”

Tom began to fear that Huck was right. Misgivings gathered in his mind. But presently an idea occurred to him—

“Lookyhere, Huck, what fools we’re making of ourselves! Injun Joe’s ghost ain’t a going to come around where there’s a cross!”

The point was well taken. It had its effect.

“Tom, I didn’t think of that. But that’s so. It’s luck for us, that cross is. I reckon we’ll climb down there and have a hunt for that box.”

Tom went first, cutting rude steps in the clay hill as he descended. Huck followed. Four avenues opened out of the small cavern which the great rock stood in. The boys examined three of them with no result. They found a small recess in the one nearest the base of the rock, with a pallet of blankets spread down in it; also an old suspender, some bacon rind, and the well-gnawed bones of two or three fowls. But there was no moneybox. The lads searched and researched this place, but in vain. Tom said:

“He said under the cross. Well, this comes nearest to being under the cross. It can’t be under the rock itself, because that sets solid on the ground.”

They searched everywhere once more, and then sat down discouraged. Huck could suggest nothing. By-and-by Tom said:

“Lookyhere, Huck, there’s footprints and some candle-grease on the clay about one side of this rock, but not on the other sides. Now, what’s that for? I bet you the money is under the rock. I’m going to dig in the clay.”

“That ain’t no bad notion, Tom!” said Huck with animation.

Tom’s “real Barlow” was out at once, and he had not dug four inches before he struck wood.

“Hey, Huck!—you hear that?”

Huck began to dig and scratch now. Some boards were soon uncovered and removed. They had concealed a natural chasm which led under the rock. Tom got into this and held his candle as far under the rock as he could, but said he could not see to the end of the rift. He proposed to explore. He stooped and passed under; the narrow way descended gradually. He followed its winding course, first to the right, then to the left, Huck at his heels. Tom turned a short curve, by-and-by, and exclaimed:

“My goodness, Huck, lookyhere!”

It was the treasure-box, sure enough, occupying a snug little cavern, along with an empty powder-keg, a couple of guns in leather cases, two or three pairs of old moccasins, a leather belt, and some other rubbish well soaked with the water-drip.

“Got it at last!” said Huck, ploughing among the tarnished coins with his hand. “My, but we’re rich, Tom!”

“Huck, I always reckoned we’d get it. It’s just too good to believe, but we have got it, sure! Say—let’s not fool around here. Let’s snake it out. Lemme see if I can lift the box.”

It weighed about fifty pounds. Tom could lift it, after an awkward fashion, but could not carry it conveniently.

“I thought so,” he said; “They carried it like it was heavy, that day at the ha’nted house. I noticed that. I reckon I was right to think of fetching the little bags along.”

The money was soon in the bags and the boys took it up to the cross rock.

“Now less fetch the guns and things,” said Huck.

“No, Huck—leave them there. They’re just the tricks to have when we go to robbing. We’ll keep them there all the time, and we’ll hold our orgies there, too. It’s an awful snug place for orgies.”

“What orgies?”

“I dono. But robbers always have orgies, and of course we’ve got to have them, too. Come along, Huck, we’ve been in here a long time. It’s getting late, I reckon. I’m hungry, too. We’ll eat and smoke when we get to the skiff.”

They presently emerged into the clump of sumach bushes, looked warily out, found the coast clear, and were soon lunching and smoking in the skiff. As the sun dipped toward the horizon they pushed out and got under way. Tom skimmed up the shore through the long twilight, chatting cheerily with Huck, and landed shortly after dark.

“Now, Huck,” said Tom, “we’ll hide the money in the loft of the widow’s woodshed, and I’ll come up in the morning and we’ll count it and divide, and then we’ll hunt up a place out in the woods for it where it will be safe. Just you lay quiet here and watch the stuff till I run and hook Benny Taylor’s little wagon; I won’t be gone a minute.”

He disappeared, and presently returned with the wagon, put the two small sacks into it, threw some old rags on top of them, and started off, dragging his cargo behind him. When the boys reached the Welshman’s house, they stopped to rest. Just as they were about to move on, the Welshman stepped out and said:

“Hallo, who’s that?”

“Huck and Tom Sawyer.”

“Good! Come along with me, boys, you are keeping everybody waiting. Here—hurry up, trot ahead—I’ll haul the wagon for you. Why, it’s not as light as it might be. Got bricks in it?—or old metal?”

“Old metal,” said Tom.

“I judged so; the boys in this town will take more trouble and fool away more time hunting up six bits’ worth of old iron to sell to the foundry than they would to make twice the money at regular work. But that’s human nature—hurry along, hurry along!”

The boys wanted to know what the hurry was about.

“Never mind; you’ll see, when we get to the Widow Douglas’.”

Huck said with some apprehension—for he was long used to being falsely accused:

“Mr. Jones, we haven’t been doing nothing.”

The Welshman laughed.

“Well, I don’t know, Huck, my boy. I don’t know about that. Ain’t you and the widow good friends?”

“Yes. Well, she’s ben good friends to me, anyway.”

“All right, then. What do you want to be afraid for?”

This question was not entirely answered in Huck’s slow mind before he found himself pushed, along with Tom, into Mrs. Douglas’ drawing-room. Mr. Jones left the wagon near the door and followed.

The place was grandly lighted, and everybody that was of any consequence in the village was there. The Thatchers were there, the Harpers, the Rogerses, Aunt Polly, Sid, Mary, the minister, the editor, and a great many more, and all dressed in their best. The widow received the boys as heartily as any one could well receive two such looking beings. They were covered with clay and candle-grease. Aunt Polly blushed crimson with humiliation, and frowned and shook her head at Tom. Nobody suffered half as much as the two boys did, however. Mr. Jones said:

“Tom wasn’t at home, yet, so I gave him up; but I stumbled on him and Huck right at my door, and so I just brought them along in a hurry.”

“And you did just right,” said the widow. “Come with me, boys.”

She took them to a bedchamber and said:

“Now wash and dress yourselves. Here are two new suits of clothes—shirts, socks, everything complete. They’re Huck’s—no, no thanks, Huck—Mr. Jones bought one and I the other. But they’ll fit both of you. Get into them. We’ll wait—come down when you are slicked up enough.”

Then she left.$kitap$, 1572) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 33, $kitap$Chapter XXXIV$kitap$, $kitap$Huck said: “Tom, we can slope, if we can find a rope. The window ain’t high from the ground.”

“Shucks! what do you want to slope for?”

“Well, I ain’t used to that kind of a crowd. I can’t stand it. I ain’t going down there, Tom.”

“Oh, bother! It ain’t anything. I don’t mind it a bit. I’ll take care of you.”

Sid appeared.

“Tom,” said he, “auntie has been waiting for you all the afternoon. Mary got your Sunday clothes ready, and everybody’s been fretting about you. Say—ain’t this grease and clay, on your clothes?”

“Now, Mr. Siddy, you jist ’tend to your own business. What’s all this blowout about, anyway?”

“It’s one of the widow’s parties that she’s always having. This time it’s for the Welshman and his sons, on account of that scrape they helped her out of the other night. And say—I can tell you something, if you want to know.”

“Well, what?”

“Why, old Mr. Jones is going to try to spring something on the people here tonight, but I overheard him tell auntie today about it, as a secret, but I reckon it’s not much of a secret now. Everybody knows—the widow, too, for all she tries to let on she don’t. Mr. Jones was bound Huck should be here—couldn’t get along with his grand secret without Huck, you know!”

“Secret about what, Sid?”

“About Huck tracking the robbers to the widow’s. I reckon Mr. Jones was going to make a grand time over his surprise, but I bet you it will drop pretty flat.”

Sid chuckled in a very contented and satisfied way.

“Sid, was it you that told?”

“Oh, never mind who it was. Somebody told—that’s enough.”

“Sid, there’s only one person in this town mean enough to do that, and that’s you. If you had been in Huck’s place you’d ’a’ sneaked down the hill and never told anybody on the robbers. You can’t do any but mean things, and you can’t bear to see anybody praised for doing good ones. There—no thanks, as the widow says”—and Tom cuffed Sid’s ears and helped him to the door with several kicks. “Now go and tell auntie if you dare—and tomorrow you’ll catch it!”

Some minutes later the widow’s guests were at the supper-table, and a dozen children were propped up at little side-tables in the same room, after the fashion of that country and that day. At the proper time Mr. Jones made his little speech, in which he thanked the widow for the honor she was doing himself and his sons, but said that there was another person whose modesty—

And so forth and so on. He sprung his secret about Huck’s share in the adventure in the finest dramatic manner he was master of, but the surprise it occasioned was largely counterfeit and not as clamorous and effusive as it might have been under happier circumstances. However, the widow made a pretty fair show of astonishment, and heaped so many compliments and so much gratitude upon Huck that he almost forgot the nearly intolerable discomfort of his new clothes in the entirely intolerable discomfort of being set up as a target for everybody’s gaze and everybody’s laudations.

The widow said she meant to give Huck a home under her roof and have him educated; and that when she could spare the money she would start him in business in a modest way. Tom’s chance was come. He said:

“Huck don’t need it. Huck’s rich.”

Nothing but a heavy strain upon the good manners of the company kept back the due and proper complimentary laugh at this pleasant joke. But the silence was a little awkward. Tom broke it:

“Huck’s got money. Maybe you don’t believe it, but he’s got lots of it. Oh, you needn’t smile—I reckon I can show you. You just wait a minute.”

Tom ran out of doors. The company looked at each other with a perplexed interest—and inquiringly at Huck, who was tongue-tied.

“Sid, what ails Tom?” said Aunt Polly. “He—well, there ain’t ever any making of that boy out. I never—”

Tom entered, struggling with the weight of his sacks, and Aunt Polly did not finish her sentence. Tom poured the mass of yellow coin upon the table and said:

“There—what did I tell you? Half of it’s Huck’s and half of it’s mine!”

The spectacle took the general breath away. All gazed, nobody spoke for a moment. Then there was a unanimous call for an explanation. Tom said he could furnish it, and he did. The tale was long, but brimful of interest. There was scarcely an interruption from any one to break the charm of its flow. When he had finished, Mr. Jones said:

“I thought I had fixed up a little surprise for this occasion, but it don’t amount to anything now. This one makes it sing mighty small, I’m willing to allow.”

The money was counted. The sum amounted to a little over twelve thousand dollars. It was more than any one present had ever seen at one time before, though several persons were there who were worth considerably more than that in property.$kitap$, 414) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 34, $kitap$Chapter XXXV$kitap$, $kitap$The reader may rest satisfied that Tom’s and Huck’s windfall made a mighty stir in the poor little village of St. Petersburg. So vast a sum, all in actual cash, seemed next to incredible. It was talked about, gloated over, glorified, until the reason of many of the citizens tottered under the strain of the unhealthy excitement. Every “haunted” house in St. Petersburg and the neighboring villages was dissected, plank by plank, and its foundations dug up and ransacked for hidden treasure—and not by boys, but men—pretty grave, unromantic men, too, some of them. Wherever Tom and Huck appeared they were courted, admired, stared at. The boys were not able to remember that their remarks had possessed weight before; but now their sayings were treasured and repeated; everything they did seemed somehow to be regarded as remarkable; they had evidently lost the power of doing and saying commonplace things; moreover, their past history was raked up and discovered to bear marks of conspicuous originality. The village paper published biographical sketches of the boys.

The Widow Douglas put Huck’s money out at six per cent., and Judge Thatcher did the same with Tom’s at Aunt Polly’s request. Each lad had an income, now, that was simply prodigious—a dollar for every weekday in the year and half of the Sundays. It was just what the minister got—no, it was what he was promised—he generally couldn’t collect it. A dollar and a quarter a week would board, lodge, and school a boy in those old simple days—and clothe him and wash him, too, for that matter.

Judge Thatcher had conceived a great opinion of Tom. He said that no commonplace boy would ever have got his daughter out of the cave. When Becky told her father, in strict confidence, how Tom had taken her whipping at school, the Judge was visibly moved; and when she pleaded grace for the mighty lie which Tom had told in order to shift that whipping from her shoulders to his own, the Judge said with a fine outburst that it was a noble, a generous, a magnanimous lie—a lie that was worthy to hold up its head and march down through history breast to breast with George Washington’s lauded Truth about the hatchet! Becky thought her father had never looked so tall and so superb as when he walked the floor and stamped his foot and said that. She went straight off and told Tom about it.

Judge Thatcher hoped to see Tom a great lawyer or a great soldier some day. He said he meant to look to it that Tom should be admitted to the National Military Academy and afterward trained in the best law school in the country, in order that he might be ready for either career or both.

Huck Finn’s wealth and the fact that he was now under the Widow Douglas’ protection introduced him into society—no, dragged him into it, hurled him into it—and his sufferings were almost more than he could bear. The widow’s servants kept him clean and neat, combed and brushed, and they bedded him nightly in unsympathetic sheets that had not one little spot or stain which he could press to his heart and know for a friend. He had to eat with a knife and fork; he had to use napkin, cup, and plate; he had to learn his book, he had to go to church; he had to talk so properly that speech was become insipid in his mouth; whithersoever he turned, the bars and shackles of civilization shut him in and bound him hand and foot.

He bravely bore his miseries three weeks, and then one day turned up missing. For forty-eight hours the widow hunted for him everywhere in great distress. The public were profoundly concerned; they searched high and low, they dragged the river for his body. Early the third morning Tom Sawyer wisely went poking among some old empty hogsheads down behind the abandoned slaughter-house, and in one of them he found the refugee. Huck had slept there; he had just breakfasted upon some stolen odds and ends of food, and was lying off, now, in comfort, with his pipe. He was unkempt, uncombed, and clad in the same old ruin of rags that had made him picturesque in the days when he was free and happy. Tom routed him out, told him the trouble he had been causing, and urged him to go home. Huck’s face lost its tranquil content, and took a melancholy cast. He said:

“Don’t talk about it, Tom. I’ve tried it, and it don’t work; it don’t work, Tom. It ain’t for me; I ain’t used to it. The widder’s good to me, and friendly; but I can’t stand them ways. She makes me get up just at the same time every morning; she makes me wash, they comb me all to thunder; she won’t let me sleep in the woodshed; I got to wear them blamed clothes that just smothers me, Tom; they don’t seem to any air git through ’em, somehow; and they’re so rotten nice that I can’t set down, nor lay down, nor roll around anywher’s; I hain’t slid on a cellar-door for—well, it ’pears to be years; I got to go to church and sweat and sweat—I hate them ornery sermons! I can’t ketch a fly in there, I can’t chaw. I got to wear shoes all Sunday. The widder eats by a bell; she goes to bed by a bell; she gits up by a bell—everything’s so awful reg’lar a body can’t stand it.”

“Well, everybody does that way, Huck.”

“Tom, it don’t make no difference. I ain’t everybody, and I can’t stand it. It’s awful to be tied up so. And grub comes too easy—I don’t take no interest in vittles, that way. I got to ask to go a-fishing; I got to ask to go in a-swimming—dern’d if I hain’t got to ask to do everything. Well, I’d got to talk so nice it wasn’t no comfort—I’d got to go up in the attic and rip out awhile, every day, to git a taste in my mouth, or I’d a died, Tom. The widder wouldn’t let me smoke; she wouldn’t let me yell, she wouldn’t let me gape, nor stretch, nor scratch, before folks—” [Then with a spasm of special irritation and injury]—“And dad fetch it, she prayed all the time! I never see such a woman! I had to shove, Tom—I just had to. And besides, that school’s going to open, and I’d a had to go to it—well, I wouldn’t stand that, Tom. Looky-here, Tom, being rich ain’t what it’s cracked up to be. It’s just worry and worry, and sweat and sweat, and a-wishing you was dead all the time. Now these clothes suits me, and this bar’l suits me, and I ain’t ever going to shake ’em any more. Tom, I wouldn’t ever got into all this trouble if it hadn’t ’a’ been for that money; now you just take my sheer of it along with your’n, and gimme a ten-center sometimes—not many times, becuz I don’t give a dern for a thing ’thout it’s tollable hard to git—and you go and beg off for me with the widder.”

“Oh, Huck, you know I can’t do that. ’Tain’t fair; and besides if you’ll try this thing just a while longer you’ll come to like it.”

“Like it! Yes—the way I’d like a hot stove if I was to set on it long enough. No, Tom, I won’t be rich, and I won’t live in them cussed smothery houses. I like the woods, and the river, and hogsheads, and I’ll stick to ’em, too. Blame it all! just as we’d got guns, and a cave, and all just fixed to rob, here this dern foolishness has got to come up and spile it all!”

Tom saw his opportunity—

“Lookyhere, Huck, being rich ain’t going to keep me back from turning robber.”

“No! Oh, good-licks; are you in real dead-wood earnest, Tom?”

“Just as dead earnest as I’m sitting here. But Huck, we can’t let you into the gang if you ain’t respectable, you know.”

Huck’s joy was quenched.

“Can’t let me in, Tom? Didn’t you let me go for a pirate?”

“Yes, but that’s different. A robber is more high-toned than what a pirate is—as a general thing. In most countries they’re awful high up in the nobility—dukes and such.”

“Now, Tom, hain’t you always ben friendly to me? You wouldn’t shet me out, would you, Tom? You wouldn’t do that, now, would you, Tom?”

“Huck, I wouldn’t want to, and I don’t want to—but what would people say? Why, they’d say, ‘Mph! Tom Sawyer’s Gang! pretty low characters in it!’ They’d mean you, Huck. You wouldn’t like that, and I wouldn’t.”

Huck was silent for some time, engaged in a mental struggle. Finally he said:

“Well, I’ll go back to the widder for a month and tackle it and see if I can come to stand it, if you’ll let me b’long to the gang, Tom.”

“All right, Huck, it’s a whiz! Come along, old chap, and I’ll ask the widow to let up on you a little, Huck.”

“Will you, Tom—now will you? That’s good. If she’ll let up on some of the roughest things, I’ll smoke private and cuss private, and crowd through or bust. When you going to start the gang and turn robbers?”

“Oh, right off. We’ll get the boys together and have the initiation tonight, maybe.”

“Have the which?”

“Have the initiation.”

“What’s that?”

“It’s to swear to stand by one another, and never tell the gang’s secrets, even if you’re chopped all to flinders, and kill anybody and all his family that hurts one of the gang.”

“That’s gay—that’s mighty gay, Tom, I tell you.”

“Well, I bet it is. And all that swearing’s got to be done at midnight, in the lonesomest, awfulest place you can find—a ha’nted house is the best, but they’re all ripped up now.”

“Well, midnight’s good, anyway, Tom.”

“Yes, so it is. And you’ve got to swear on a coffin, and sign it with blood.”

“Now, that’s something like! Why, it’s a million times bullier than pirating. I’ll stick to the widder till I rot, Tom; and if I git to be a reg’lar ripper of a robber, and everybody talking ’bout it, I reckon she’ll be proud she snaked me in out of the wet.”$kitap$, 818) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('tom-sawyer', 'en', 35, $kitap$Conclusion$kitap$, $kitap$So endeth this chronicle. It being strictly a history of a boy, it must stop here; the story could not go much further without becoming the history of a man. When one writes a novel about grown people, he knows exactly where to stop—that is, with a marriage; but when he writes of juveniles, he must stop where he best can.

Most of the characters that perform in this book still live, and are prosperous and happy. Some day it may seem worth while to take up the story of the younger ones again and see what sort of men and women they turned out to be; therefore it will be wisest not to reveal any of that part of their lives at present.$kitap$, 56) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- heart-of-darkness (8 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('heart-of-darkness', $kitap$Joseph Conrad$kitap$, array['roman', 'klasik']::text[], '#22261E', '#ECEEE6', null, $kitap${"en": "Marlow sails up the Congo River in search of Kurtz, an ivory trader who has gone beyond all limits. Conrad's dark journey into colonialism and the human soul.", "tr": "Marlow, tüm sınırları aşmış fildişi tüccarı Kurtz'u bulmak için Kongo Nehri'nde yukarı doğru yol alır. Conrad'ın sömürgecilik ve insan ruhunun karanlığına yolculuğu: Karanlığın Yüreği.", "uz": "Marlou barcha chegaralardan o‘tib ketgan fil suyagi savdogari Kurtsni izlab Kongo daryosi bo‘ylab suzadi. Konradning mustamlakachilik va inson qalbining zulmatiga sayohati."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('heart-of-darkness', 'en', $kitap$Heart of Darkness$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'heart-of-darkness' and lang = 'en' and idx >= 8;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('heart-of-darkness', 'en', 0, $kitap$Part I (1)$kitap$, $kitap$The Nellie, a cruising yawl, swung to her anchor without a flutter of the sails, and was at rest. The flood had made, the wind was nearly calm, and being bound down the river, the only thing for it was to come to and wait for the turn of the tide.

The sea-reach of the Thames stretched before us like the beginning of an interminable waterway. In the offing the sea and the sky were welded together without a joint, and in the luminous space the tanned sails of the barges drifting up with the tide seemed to stand still in red clusters of canvas sharply peaked, with gleams of varnished sprits. A haze rested on the low shores that ran out to sea in vanishing flatness. The air was dark above Gravesend, and farther back still seemed condensed into a mournful gloom, brooding motionless over the biggest, and the greatest, town on earth.

The Director of Companies was our captain and our host. We four affectionately watched his back as he stood in the bows looking to seaward. On the whole river there was nothing that looked half so nautical. He resembled a pilot, which to a seaman is trustworthiness personified. It was difficult to realize his work was not out there in the luminous estuary, but behind him, within the brooding gloom.

Between us there was, as I have already said somewhere, the bond of the sea. Besides holding our hearts together through long periods of separation, it had the effect of making us tolerant of each other’s yarns—and even convictions. The Lawyer—the best of old fellows—had, because of his many years and many virtues, the only cushion on deck, and was lying on the only rug. The Accountant had brought out already a box of dominoes, and was toying architecturally with the bones. Marlow sat cross-legged right aft, leaning against the mizzen-mast. He had sunken cheeks, a yellow complexion, a straight back, an ascetic aspect, and, with his arms dropped, the palms of hands outwards, resembled an idol. The director, satisfied the anchor had good hold, made his way aft and sat down amongst us. We exchanged a few words lazily. Afterwards there was silence on board the yacht. For some reason or other we did not begin that game of dominoes. We felt meditative, and fit for nothing but placid staring. The day was ending in a serenity of still and exquisite brilliance. The water shone pacifically; the sky, without a speck, was a benign immensity of unstained light; the very mist on the Essex marsh was like a gauzy and radiant fabric, hung from the wooded rises inland, and draping the low shores in diaphanous folds. Only the gloom to the west, brooding over the upper reaches, became more sombre every minute, as if angered by the approach of the sun.

And at last, in its curved and imperceptible fall, the sun sank low, and from glowing white changed to a dull red without rays and without heat, as if about to go out suddenly, stricken to death by the touch of that gloom brooding over a crowd of men.

Forthwith a change came over the waters, and the serenity became less brilliant but more profound. The old river in its broad reach rested unruffled at the decline of day, after ages of good service done to the race that peopled its banks, spread out in the tranquil dignity of a waterway leading to the uttermost ends of the earth. We looked at the venerable stream not in the vivid flush of a short day that comes and departs for ever, but in the august light of abiding memories. And indeed nothing is easier for a man who has, as the phrase goes, “followed the sea” with reverence and affection, than to evoke the great spirit of the past upon the lower reaches of the Thames. The tidal current runs to and fro in its unceasing service, crowded with memories of men and ships it had borne to the rest of home or to the battles of the sea. It had known and served all the men of whom the nation is proud, from Sir Francis Drake to Sir John Franklin, knights all, titled and untitled—the great knights-errant of the sea. It had borne all the ships whose names are like jewels flashing in the night of time, from the Golden Hind returning with her rotund flanks full of treasure, to be visited by the Queen’s Highness and thus pass out of the gigantic tale, to the Erebus and Terror, bound on other conquests—and that never returned. It had known the ships and the men. They had sailed from Deptford, from Greenwich, from Erith—the adventurers and the settlers; kings’ ships and the ships of men on ’Change; captains, admirals, the dark “interlopers” of the Eastern trade, and the commissioned “generals” of East India fleets. Hunters for gold or pursuers of fame, they all had gone out on that stream, bearing the sword, and often the torch, messengers of the might within the land, bearers of a spark from the sacred fire. What greatness had not floated on the ebb of that river into the mystery of an unknown earth!... The dreams of men, the seed of commonwealths, the germs of empires.

The sun set; the dusk fell on the stream, and lights began to appear along the shore. The Chapman light-house, a three-legged thing erect on a mud-flat, shone strongly. Lights of ships moved in the fairway—a great stir of lights going up and going down. And farther west on the upper reaches the place of the monstrous town was still marked ominously on the sky, a brooding gloom in sunshine, a lurid glare under the stars.

“And this also,” said Marlow suddenly, “has been one of the dark places of the earth.”

He was the only man of us who still “followed the sea.” The worst that could be said of him was that he did not represent his class. He was a seaman, but he was a wanderer, too, while most seamen lead, if one may so express it, a sedentary life. Their minds are of the stay-at-home order, and their home is always with them—the ship; and so is their country—the sea. One ship is very much like another, and the sea is always the same. In the immutability of their surroundings the foreign shores, the foreign faces, the changing immensity of life, glide past, veiled not by a sense of mystery but by a slightly disdainful ignorance; for there is nothing mysterious to a seaman unless it be the sea itself, which is the mistress of his existence and as inscrutable as Destiny. For the rest, after his hours of work, a casual stroll or a casual spree on shore suffices to unfold for him the secret of a whole continent, and generally he finds the secret not worth knowing. The yarns of seamen have a direct simplicity, the whole meaning of which lies within the shell of a cracked nut. But Marlow was not typical (if his propensity to spin yarns be excepted), and to him the meaning of an episode was not inside like a kernel but outside, enveloping the tale which brought it out only as a glow brings out a haze, in the likeness of one of these misty halos that sometimes are made visible by the spectral illumination of moonshine.

His remark did not seem at all surprising. It was just like Marlow. It was accepted in silence. No one took the trouble to grunt even; and presently he said, very slow—“I was thinking of very old times, when the Romans first came here, nineteen hundred years ago—the other day .... Light came out of this river since—you say Knights? Yes; but it is like a running blaze on a plain, like a flash of lightning in the clouds. We live in the flicker—may it last as long as the old earth keeps rolling! But darkness was here yesterday. Imagine the feelings of a commander of a fine—what d’ye call ’em?—trireme in the Mediterranean, ordered suddenly to the north; run overland across the Gauls in a hurry; put in charge of one of these craft the legionaries—a wonderful lot of handy men they must have been, too—used to build, apparently by the hundred, in a month or two, if we may believe what we read. Imagine him here—the very end of the world, a sea the colour of lead, a sky the colour of smoke, a kind of ship about as rigid as a concertina—and going up this river with stores, or orders, or what you like. Sand-banks, marshes, forests, savages,—precious little to eat fit for a civilized man, nothing but Thames water to drink. No Falernian wine here, no going ashore. Here and there a military camp lost in a wilderness, like a needle in a bundle of hay—cold, fog, tempests, disease, exile, and death—death skulking in the air, in the water, in the bush. They must have been dying like flies here. Oh, yes—he did it. Did it very well, too, no doubt, and without thinking much about it either, except afterwards to brag of what he had gone through in his time, perhaps. They were men enough to face the darkness. And perhaps he was cheered by keeping his eye on a chance of promotion to the fleet at Ravenna by and by, if he had good friends in Rome and survived the awful climate. Or think of a decent young citizen in a toga—perhaps too much dice, you know—coming out here in the train of some prefect, or tax-gatherer, or trader even, to mend his fortunes. Land in a swamp, march through the woods, and in some inland post feel the savagery, the utter savagery, had closed round him—all that mysterious life of the wilderness that stirs in the forest, in the jungles, in the hearts of wild men. There’s no initiation either into such mysteries. He has to live in the midst of the incomprehensible, which is also detestable. And it has a fascination, too, that goes to work upon him. The fascination of the abomination—you know, imagine the growing regrets, the longing to escape, the powerless disgust, the surrender, the hate.”

He paused.

“Mind,” he began again, lifting one arm from the elbow, the palm of the hand outwards, so that, with his legs folded before him, he had the pose of a Buddha preaching in European clothes and without a lotus-flower—“Mind, none of us would feel exactly like this. What saves us is efficiency—the devotion to efficiency. But these chaps were not much account, really. They were no colonists; their administration was merely a squeeze, and nothing more, I suspect. They were conquerors, and for that you want only brute force—nothing to boast of, when you have it, since your strength is just an accident arising from the weakness of others. They grabbed what they could get for the sake of what was to be got. It was just robbery with violence, aggravated murder on a great scale, and men going at it blind—as is very proper for those who tackle a darkness. The conquest of the earth, which mostly means the taking it away from those who have a different complexion or slightly flatter noses than ourselves, is not a pretty thing when you look into it too much. What redeems it is the idea only. An idea at the back of it; not a sentimental pretence but an idea; and an unselfish belief in the idea—something you can set up, and bow down before, and offer a sacrifice to....”

He broke off. Flames glided in the river, small green flames, red flames, white flames, pursuing, overtaking, joining, crossing each other—then separating slowly or hastily. The traffic of the great city went on in the deepening night upon the sleepless river. We looked on, waiting patiently—there was nothing else to do till the end of the flood; but it was only after a long silence, when he said, in a hesitating voice, “I suppose you fellows remember I did once turn fresh-water sailor for a bit,” that we knew we were fated, before the ebb began to run, to hear about one of Marlow’s inconclusive experiences.

“I don’t want to bother you much with what happened to me personally,” he began, showing in this remark the weakness of many tellers of tales who seem so often unaware of what their audience would like best to hear; “yet to understand the effect of it on me you ought to know how I got out there, what I saw, how I went up that river to the place where I first met the poor chap. It was the farthest point of navigation and the culminating point of my experience. It seemed somehow to throw a kind of light on everything about me—and into my thoughts. It was sombre enough, too—and pitiful—not extraordinary in any way—not very clear either. No, not very clear. And yet it seemed to throw a kind of light.

“I had then, as you remember, just returned to London after a lot of Indian Ocean, Pacific, China Seas—a regular dose of the East—six years or so, and I was loafing about, hindering you fellows in your work and invading your homes, just as though I had got a heavenly mission to civilize you. It was very fine for a time, but after a bit I did get tired of resting. Then I began to look for a ship—I should think the hardest work on earth. But the ships wouldn’t even look at me. And I got tired of that game, too.

“Now when I was a little chap I had a passion for maps. I would look for hours at South America, or Africa, or Australia, and lose myself in all the glories of exploration. At that time there were many blank spaces on the earth, and when I saw one that looked particularly inviting on a map (but they all look that) I would put my finger on it and say, ‘When I grow up I will go there.’ The North Pole was one of these places, I remember. Well, I haven’t been there yet, and shall not try now. The glamour’s off. Other places were scattered about the hemispheres. I have been in some of them, and... well, we won’t talk about that. But there was one yet—the biggest, the most blank, so to speak—that I had a hankering after.

“True, by this time it was not a blank space any more. It had got filled since my boyhood with rivers and lakes and names. It had ceased to be a blank space of delightful mystery—a white patch for a boy to dream gloriously over. It had become a place of darkness. But there was in it one river especially, a mighty big river, that you could see on the map, resembling an immense snake uncoiled, with its head in the sea, its body at rest curving afar over a vast country, and its tail lost in the depths of the land. And as I looked at the map of it in a shop-window, it fascinated me as a snake would a bird—a silly little bird. Then I remembered there was a big concern, a Company for trade on that river. Dash it all! I thought to myself, they can’t trade without using some kind of craft on that lot of fresh water—steamboats! Why shouldn’t I try to get charge of one? I went on along Fleet Street, but could not shake off the idea. The snake had charmed me.

“You understand it was a Continental concern, that Trading society; but I have a lot of relations living on the Continent, because it’s cheap and not so nasty as it looks, they say.

“I am sorry to own I began to worry them. This was already a fresh departure for me. I was not used to get things that way, you know. I always went my own road and on my own legs where I had a mind to go. I wouldn’t have believed it of myself; but, then—you see—I felt somehow I must get there by hook or by crook. So I worried them. The men said ‘My dear fellow,’ and did nothing. Then—would you believe it?—I tried the women. I, Charlie Marlow, set the women to work—to get a job. Heavens! Well, you see, the notion drove me. I had an aunt, a dear enthusiastic soul. She wrote: ‘It will be delightful. I am ready to do anything, anything for you. It is a glorious idea. I know the wife of a very high personage in the Administration, and also a man who has lots of influence with,’ etc. She was determined to make no end of fuss to get me appointed skipper of a river steamboat, if such was my fancy.

“I got my appointment—of course; and I got it very quick. It appears the Company had received news that one of their captains had been killed in a scuffle with the natives. This was my chance, and it made me the more anxious to go. It was only months and months afterwards, when I made the attempt to recover what was left of the body, that I heard the original quarrel arose from a misunderstanding about some hens. Yes, two black hens. Fresleven—that was the fellow’s name, a Dane—thought himself wronged somehow in the bargain, so he went ashore and started to hammer the chief of the village with a stick. Oh, it didn’t surprise me in the least to hear this, and at the same time to be told that Fresleven was the gentlest, quietest creature that ever walked on two legs. No doubt he was; but he had been a couple of years already out there engaged in the noble cause, you know, and he probably felt the need at last of asserting his self-respect in some way. Therefore he whacked the old nigger mercilessly, while a big crowd of his people watched him, thunderstruck, till some man—I was told the chief’s son—in desperation at hearing the old chap yell, made a tentative jab with a spear at the white man—and of course it went quite easy between the shoulder-blades. Then the whole population cleared into the forest, expecting all kinds of calamities to happen, while, on the other hand, the steamer Fresleven commanded left also in a bad panic, in charge of the engineer, I believe. Afterwards nobody seemed to trouble much about Fresleven’s remains, till I got out and stepped into his shoes. I couldn’t let it rest, though; but when an opportunity offered at last to meet my predecessor, the grass growing through his ribs was tall enough to hide his bones. They were all there. The supernatural being had not been touched after he fell. And the village was deserted, the huts gaped black, rotting, all askew within the fallen enclosures. A calamity had come to it, sure enough. The people had vanished. Mad terror had scattered them, men, women, and children, through the bush, and they had never returned. What became of the hens I don’t know either. I should think the cause of progress got them, anyhow. However, through this glorious affair I got my appointment, before I had fairly begun to hope for it.

“I flew around like mad to get ready, and before forty-eight hours I was crossing the Channel to show myself to my employers, and sign the contract. In a very few hours I arrived in a city that always makes me think of a whited sepulchre. Prejudice no doubt. I had no difficulty in finding the Company’s offices. It was the biggest thing in the town, and everybody I met was full of it. They were going to run an over-sea empire, and make no end of coin by trade.

“A narrow and deserted street in deep shadow, high houses, innumerable windows with venetian blinds, a dead silence, grass sprouting between the stones, imposing carriage archways right and left, immense double doors standing ponderously ajar. I slipped through one of these cracks, went up a swept and ungarnished staircase, as arid as a desert, and opened the first door I came to. Two women, one fat and the other slim, sat on straw-bottomed chairs, knitting black wool. The slim one got up and walked straight at me—still knitting with downcast eyes—and only just as I began to think of getting out of her way, as you would for a somnambulist, stood still, and looked up. Her dress was as plain as an umbrella-cover, and she turned round without a word and preceded me into a waiting-room. I gave my name, and looked about. Deal table in the middle, plain chairs all round the walls, on one end a large shining map, marked with all the colours of a rainbow. There was a vast amount of red—good to see at any time, because one knows that some real work is done in there, a deuce of a lot of blue, a little green, smears of orange, and, on the East Coast, a purple patch, to show where the jolly pioneers of progress drink the jolly lager-beer. However, I wasn’t going into any of these. I was going into the yellow. Dead in the centre. And the river was there—fascinating—deadly—like a snake. Ough! A door opened, a white-haired secretarial head, but wearing a compassionate expression, appeared, and a skinny forefinger beckoned me into the sanctuary. Its light was dim, and a heavy writing-desk squatted in the middle. From behind that structure came out an impression of pale plumpness in a frock-coat. The great man himself. He was five feet six, I should judge, and had his grip on the handle-end of ever so many millions. He shook hands, I fancy, murmured vaguely, was satisfied with my French. Bon Voyage.

“In about forty-five seconds I found myself again in the waiting-room with the compassionate secretary, who, full of desolation and sympathy, made me sign some document. I believe I undertook amongst other things not to disclose any trade secrets. Well, I am not going to.

“I began to feel slightly uneasy. You know I am not used to such ceremonies, and there was something ominous in the atmosphere. It was just as though I had been let into some conspiracy—I don’t know—something not quite right; and I was glad to get out. In the outer room the two women knitted black wool feverishly. People were arriving, and the younger one was walking back and forth introducing them. The old one sat on her chair. Her flat cloth slippers were propped up on a foot-warmer, and a cat reposed on her lap. She wore a starched white affair on her head, had a wart on one cheek, and silver-rimmed spectacles hung on the tip of her nose. She glanced at me above the glasses. The swift and indifferent placidity of that look troubled me. Two youths with foolish and cheery countenances were being piloted over, and she threw at them the same quick glance of unconcerned wisdom. She seemed to know all about them and about me, too. An eerie feeling came over me. She seemed uncanny and fateful. Often far away there I thought of these two, guarding the door of Darkness, knitting black wool as for a warm pall, one introducing, introducing continuously to the unknown, the other scrutinizing the cheery and foolish faces with unconcerned old eyes. Ave! Old knitter of black wool. Morituri te salutant. Not many of those she looked at ever saw her again—not half, by a long way.

“There was yet a visit to the doctor. ‘A simple formality,’ assured me the secretary, with an air of taking an immense part in all my sorrows. Accordingly a young chap wearing his hat over the left eyebrow, some clerk I suppose—there must have been clerks in the business, though the house was as still as a house in a city of the dead—came from somewhere up-stairs, and led me forth. He was shabby and careless, with inkstains on the sleeves of his jacket, and his cravat was large and billowy, under a chin shaped like the toe of an old boot. It was a little too early for the doctor, so I proposed a drink, and thereupon he developed a vein of joviality. As we sat over our vermouths he glorified the Company’s business, and by and by I expressed casually my surprise at him not going out there. He became very cool and collected all at once. ‘I am not such a fool as I look, quoth Plato to his disciples,’ he said sententiously, emptied his glass with great resolution, and we rose.

“The old doctor felt my pulse, evidently thinking of something else the while. ‘Good, good for there,’ he mumbled, and then with a certain eagerness asked me whether I would let him measure my head. Rather surprised, I said Yes, when he produced a thing like calipers and got the dimensions back and front and every way, taking notes carefully. He was an unshaven little man in a threadbare coat like a gaberdine, with his feet in slippers, and I thought him a harmless fool. ‘I always ask leave, in the interests of science, to measure the crania of those going out there,’ he said. ‘And when they come back, too?’ I asked. ‘Oh, I never see them,’ he remarked; ‘and, moreover, the changes take place inside, you know.’ He smiled, as if at some quiet joke. ‘So you are going out there. Famous. Interesting, too.’ He gave me a searching glance, and made another note. ‘Ever any madness in your family?’ he asked, in a matter-of-fact tone. I felt very annoyed. ‘Is that question in the interests of science, too?’ ‘It would be,’ he said, without taking notice of my irritation, ‘interesting for science to watch the mental changes of individuals, on the spot, but...’ ‘Are you an alienist?’ I interrupted. ‘Every doctor should be—a little,’ answered that original, imperturbably. ‘I have a little theory which you messieurs who go out there must help me to prove. This is my share in the advantages my country shall reap from the possession of such a magnificent dependency. The mere wealth I leave to others. Pardon my questions, but you are the first Englishman coming under my observation...’ I hastened to assure him I was not in the least typical. ‘If I were,’ said I, ‘I wouldn’t be talking like this with you.’ ‘What you say is rather profound, and probably erroneous,’ he said, with a laugh. ‘Avoid irritation more than exposure to the sun. Adieu. How do you English say, eh? Good-bye. Ah! Good-bye. Adieu. In the tropics one must before everything keep calm.’... He lifted a warning forefinger.... ‘Du calme, du calme.’

“One thing more remained to do—say good-bye to my excellent aunt. I found her triumphant. I had a cup of tea—the last decent cup of tea for many days—and in a room that most soothingly looked just as you would expect a lady’s drawing-room to look, we had a long quiet chat by the fireside. In the course of these confidences it became quite plain to me I had been represented to the wife of the high dignitary, and goodness knows to how many more people besides, as an exceptional and gifted creature—a piece of good fortune for the Company—a man you don’t get hold of every day. Good heavens! and I was going to take charge of a two-penny-half-penny river-steamboat with a penny whistle attached! It appeared, however, I was also one of the Workers, with a capital—you know. Something like an emissary of light, something like a lower sort of apostle. There had been a lot of such rot let loose in print and talk just about that time, and the excellent woman, living right in the rush of all that humbug, got carried off her feet. She talked about ‘weaning those ignorant millions from their horrid ways,’ till, upon my word, she made me quite uncomfortable. I ventured to hint that the Company was run for profit.

“‘You forget, dear Charlie, that the labourer is worthy of his hire,’ she said, brightly. It’s queer how out of touch with truth women are. They live in a world of their own, and there has never been anything like it, and never can be. It is too beautiful altogether, and if they were to set it up it would go to pieces before the first sunset. Some confounded fact we men have been living contentedly with ever since the day of creation would start up and knock the whole thing over.$kitap$, 2305) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('heart-of-darkness', 'en', 1, $kitap$Part I (2)$kitap$, $kitap$“After this I got embraced, told to wear flannel, be sure to write often, and so on—and I left. In the street—I don’t know why—a queer feeling came to me that I was an imposter. Odd thing that I, who used to clear out for any part of the world at twenty-four hours’ notice, with less thought than most men give to the crossing of a street, had a moment—I won’t say of hesitation, but of startled pause, before this commonplace affair. The best way I can explain it to you is by saying that, for a second or two, I felt as though, instead of going to the centre of a continent, I were about to set off for the centre of the earth.

“I left in a French steamer, and she called in every blamed port they have out there, for, as far as I could see, the sole purpose of landing soldiers and custom-house officers. I watched the coast. Watching a coast as it slips by the ship is like thinking about an enigma. There it is before you—smiling, frowning, inviting, grand, mean, insipid, or savage, and always mute with an air of whispering, ‘Come and find out.’ This one was almost featureless, as if still in the making, with an aspect of monotonous grimness. The edge of a colossal jungle, so dark-green as to be almost black, fringed with white surf, ran straight, like a ruled line, far, far away along a blue sea whose glitter was blurred by a creeping mist. The sun was fierce, the land seemed to glisten and drip with steam. Here and there greyish-whitish specks showed up clustered inside the white surf, with a flag flying above them perhaps. Settlements some centuries old, and still no bigger than pinheads on the untouched expanse of their background. We pounded along, stopped, landed soldiers; went on, landed custom-house clerks to levy toll in what looked like a God-forsaken wilderness, with a tin shed and a flag-pole lost in it; landed more soldiers—to take care of the custom-house clerks, presumably. Some, I heard, got drowned in the surf; but whether they did or not, nobody seemed particularly to care. They were just flung out there, and on we went. Every day the coast looked the same, as though we had not moved; but we passed various places—trading places—with names like Gran’ Bassam, Little Popo; names that seemed to belong to some sordid farce acted in front of a sinister back-cloth. The idleness of a passenger, my isolation amongst all these men with whom I had no point of contact, the oily and languid sea, the uniform sombreness of the coast, seemed to keep me away from the truth of things, within the toil of a mournful and senseless delusion. The voice of the surf heard now and then was a positive pleasure, like the speech of a brother. It was something natural, that had its reason, that had a meaning. Now and then a boat from the shore gave one a momentary contact with reality. It was paddled by black fellows. You could see from afar the white of their eyeballs glistening. They shouted, sang; their bodies streamed with perspiration; they had faces like grotesque masks—these chaps; but they had bone, muscle, a wild vitality, an intense energy of movement, that was as natural and true as the surf along their coast. They wanted no excuse for being there. They were a great comfort to look at. For a time I would feel I belonged still to a world of straightforward facts; but the feeling would not last long. Something would turn up to scare it away. Once, I remember, we came upon a man-of-war anchored off the coast. There wasn’t even a shed there, and she was shelling the bush. It appears the French had one of their wars going on thereabouts. Her ensign dropped limp like a rag; the muzzles of the long six-inch guns stuck out all over the low hull; the greasy, slimy swell swung her up lazily and let her down, swaying her thin masts. In the empty immensity of earth, sky, and water, there she was, incomprehensible, firing into a continent. Pop, would go one of the six-inch guns; a small flame would dart and vanish, a little white smoke would disappear, a tiny projectile would give a feeble screech—and nothing happened. Nothing could happen. There was a touch of insanity in the proceeding, a sense of lugubrious drollery in the sight; and it was not dissipated by somebody on board assuring me earnestly there was a camp of natives—he called them enemies!—hidden out of sight somewhere.

“We gave her her letters (I heard the men in that lonely ship were dying of fever at the rate of three a day) and went on. We called at some more places with farcical names, where the merry dance of death and trade goes on in a still and earthy atmosphere as of an overheated catacomb; all along the formless coast bordered by dangerous surf, as if Nature herself had tried to ward off intruders; in and out of rivers, streams of death in life, whose banks were rotting into mud, whose waters, thickened into slime, invaded the contorted mangroves, that seemed to writhe at us in the extremity of an impotent despair. Nowhere did we stop long enough to get a particularized impression, but the general sense of vague and oppressive wonder grew upon me. It was like a weary pilgrimage amongst hints for nightmares.

“It was upward of thirty days before I saw the mouth of the big river. We anchored off the seat of the government. But my work would not begin till some two hundred miles farther on. So as soon as I could I made a start for a place thirty miles higher up.

“I had my passage on a little sea-going steamer. Her captain was a Swede, and knowing me for a seaman, invited me on the bridge. He was a young man, lean, fair, and morose, with lanky hair and a shuffling gait. As we left the miserable little wharf, he tossed his head contemptuously at the shore. ‘Been living there?’ he asked. I said, ‘Yes.’ ‘Fine lot these government chaps—are they not?’ he went on, speaking English with great precision and considerable bitterness. ‘It is funny what some people will do for a few francs a month. I wonder what becomes of that kind when it goes upcountry?’ I said to him I expected to see that soon. ‘So-o-o!’ he exclaimed. He shuffled athwart, keeping one eye ahead vigilantly. ‘Don’t be too sure,’ he continued. ‘The other day I took up a man who hanged himself on the road. He was a Swede, too.’ ‘Hanged himself! Why, in God’s name?’ I cried. He kept on looking out watchfully. ‘Who knows? The sun too much for him, or the country perhaps.’

“At last we opened a reach. A rocky cliff appeared, mounds of turned-up earth by the shore, houses on a hill, others with iron roofs, amongst a waste of excavations, or hanging to the declivity. A continuous noise of the rapids above hovered over this scene of inhabited devastation. A lot of people, mostly black and naked, moved about like ants. A jetty projected into the river. A blinding sunlight drowned all this at times in a sudden recrudescence of glare. ‘There’s your Company’s station,’ said the Swede, pointing to three wooden barrack-like structures on the rocky slope. ‘I will send your things up. Four boxes did you say? So. Farewell.’

“I came upon a boiler wallowing in the grass, then found a path leading up the hill. It turned aside for the boulders, and also for an undersized railway-truck lying there on its back with its wheels in the air. One was off. The thing looked as dead as the carcass of some animal. I came upon more pieces of decaying machinery, a stack of rusty rails. To the left a clump of trees made a shady spot, where dark things seemed to stir feebly. I blinked, the path was steep. A horn tooted to the right, and I saw the black people run. A heavy and dull detonation shook the ground, a puff of smoke came out of the cliff, and that was all. No change appeared on the face of the rock. They were building a railway. The cliff was not in the way or anything; but this objectless blasting was all the work going on.

“A slight clinking behind me made me turn my head. Six black men advanced in a file, toiling up the path. They walked erect and slow, balancing small baskets full of earth on their heads, and the clink kept time with their footsteps. Black rags were wound round their loins, and the short ends behind waggled to and fro like tails. I could see every rib, the joints of their limbs were like knots in a rope; each had an iron collar on his neck, and all were connected together with a chain whose bights swung between them, rhythmically clinking. Another report from the cliff made me think suddenly of that ship of war I had seen firing into a continent. It was the same kind of ominous voice; but these men could by no stretch of imagination be called enemies. They were called criminals, and the outraged law, like the bursting shells, had come to them, an insoluble mystery from the sea. All their meagre breasts panted together, the violently dilated nostrils quivered, the eyes stared stonily uphill. They passed me within six inches, without a glance, with that complete, deathlike indifference of unhappy savages. Behind this raw matter one of the reclaimed, the product of the new forces at work, strolled despondently, carrying a rifle by its middle. He had a uniform jacket with one button off, and seeing a white man on the path, hoisted his weapon to his shoulder with alacrity. This was simple prudence, white men being so much alike at a distance that he could not tell who I might be. He was speedily reassured, and with a large, white, rascally grin, and a glance at his charge, seemed to take me into partnership in his exalted trust. After all, I also was a part of the great cause of these high and just proceedings.

“Instead of going up, I turned and descended to the left. My idea was to let that chain-gang get out of sight before I climbed the hill. You know I am not particularly tender; I’ve had to strike and to fend off. I’ve had to resist and to attack sometimes—that’s only one way of resisting—without counting the exact cost, according to the demands of such sort of life as I had blundered into. I’ve seen the devil of violence, and the devil of greed, and the devil of hot desire; but, by all the stars! these were strong, lusty, red-eyed devils, that swayed and drove men—men, I tell you. But as I stood on this hillside, I foresaw that in the blinding sunshine of that land I would become acquainted with a flabby, pretending, weak-eyed devil of a rapacious and pitiless folly. How insidious he could be, too, I was only to find out several months later and a thousand miles farther. For a moment I stood appalled, as though by a warning. Finally I descended the hill, obliquely, towards the trees I had seen.

“I avoided a vast artificial hole somebody had been digging on the slope, the purpose of which I found it impossible to divine. It wasn’t a quarry or a sandpit, anyhow. It was just a hole. It might have been connected with the philanthropic desire of giving the criminals something to do. I don’t know. Then I nearly fell into a very narrow ravine, almost no more than a scar in the hillside. I discovered that a lot of imported drainage-pipes for the settlement had been tumbled in there. There wasn’t one that was not broken. It was a wanton smash-up. At last I got under the trees. My purpose was to stroll into the shade for a moment; but no sooner within than it seemed to me I had stepped into the gloomy circle of some Inferno. The rapids were near, and an uninterrupted, uniform, headlong, rushing noise filled the mournful stillness of the grove, where not a breath stirred, not a leaf moved, with a mysterious sound—as though the tearing pace of the launched earth had suddenly become audible.

“Black shapes crouched, lay, sat between the trees leaning against the trunks, clinging to the earth, half coming out, half effaced within the dim light, in all the attitudes of pain, abandonment, and despair. Another mine on the cliff went off, followed by a slight shudder of the soil under my feet. The work was going on. The work! And this was the place where some of the helpers had withdrawn to die.

“They were dying slowly—it was very clear. They were not enemies, they were not criminals, they were nothing earthly now—nothing but black shadows of disease and starvation, lying confusedly in the greenish gloom. Brought from all the recesses of the coast in all the legality of time contracts, lost in uncongenial surroundings, fed on unfamiliar food, they sickened, became inefficient, and were then allowed to crawl away and rest. These moribund shapes were free as air—and nearly as thin. I began to distinguish the gleam of the eyes under the trees. Then, glancing down, I saw a face near my hand. The black bones reclined at full length with one shoulder against the tree, and slowly the eyelids rose and the sunken eyes looked up at me, enormous and vacant, a kind of blind, white flicker in the depths of the orbs, which died out slowly. The man seemed young—almost a boy—but you know with them it’s hard to tell. I found nothing else to do but to offer him one of my good Swede’s ship’s biscuits I had in my pocket. The fingers closed slowly on it and held—there was no other movement and no other glance. He had tied a bit of white worsted round his neck—Why? Where did he get it? Was it a badge—an ornament—a charm—a propitiatory act? Was there any idea at all connected with it? It looked startling round his black neck, this bit of white thread from beyond the seas.

“Near the same tree two more bundles of acute angles sat with their legs drawn up. One, with his chin propped on his knees, stared at nothing, in an intolerable and appalling manner: his brother phantom rested its forehead, as if overcome with a great weariness; and all about others were scattered in every pose of contorted collapse, as in some picture of a massacre or a pestilence. While I stood horror-struck, one of these creatures rose to his hands and knees, and went off on all-fours towards the river to drink. He lapped out of his hand, then sat up in the sunlight, crossing his shins in front of him, and after a time let his woolly head fall on his breastbone.

“I didn’t want any more loitering in the shade, and I made haste towards the station. When near the buildings I met a white man, in such an unexpected elegance of get-up that in the first moment I took him for a sort of vision. I saw a high starched collar, white cuffs, a light alpaca jacket, snowy trousers, a clean necktie, and varnished boots. No hat. Hair parted, brushed, oiled, under a green-lined parasol held in a big white hand. He was amazing, and had a penholder behind his ear.

“I shook hands with this miracle, and I learned he was the Company’s chief accountant, and that all the book-keeping was done at this station. He had come out for a moment, he said, ‘to get a breath of fresh air. The expression sounded wonderfully odd, with its suggestion of sedentary desk-life. I wouldn’t have mentioned the fellow to you at all, only it was from his lips that I first heard the name of the man who is so indissolubly connected with the memories of that time. Moreover, I respected the fellow. Yes; I respected his collars, his vast cuffs, his brushed hair. His appearance was certainly that of a hairdresser’s dummy; but in the great demoralization of the land he kept up his appearance. That’s backbone. His starched collars and got-up shirt-fronts were achievements of character. He had been out nearly three years; and, later, I could not help asking him how he managed to sport such linen. He had just the faintest blush, and said modestly, ‘I’ve been teaching one of the native women about the station. It was difficult. She had a distaste for the work.’ Thus this man had verily accomplished something. And he was devoted to his books, which were in apple-pie order.

“Everything else in the station was in a muddle—heads, things, buildings. Strings of dusty niggers with splay feet arrived and departed; a stream of manufactured goods, rubbishy cottons, beads, and brass-wire sent into the depths of darkness, and in return came a precious trickle of ivory.

“I had to wait in the station for ten days—an eternity. I lived in a hut in the yard, but to be out of the chaos I would sometimes get into the accountant’s office. It was built of horizontal planks, and so badly put together that, as he bent over his high desk, he was barred from neck to heels with narrow strips of sunlight. There was no need to open the big shutter to see. It was hot there, too; big flies buzzed fiendishly, and did not sting, but stabbed. I sat generally on the floor, while, of faultless appearance (and even slightly scented), perching on a high stool, he wrote, he wrote. Sometimes he stood up for exercise. When a truckle-bed with a sick man (some invalid agent from upcountry) was put in there, he exhibited a gentle annoyance. ‘The groans of this sick person,’ he said, ‘distract my attention. And without that it is extremely difficult to guard against clerical errors in this climate.’

“One day he remarked, without lifting his head, ‘In the interior you will no doubt meet Mr. Kurtz.’ On my asking who Mr. Kurtz was, he said he was a first-class agent; and seeing my disappointment at this information, he added slowly, laying down his pen, ‘He is a very remarkable person.’ Further questions elicited from him that Mr. Kurtz was at present in charge of a trading-post, a very important one, in the true ivory-country, at ‘the very bottom of there. Sends in as much ivory as all the others put together...’ He began to write again. The sick man was too ill to groan. The flies buzzed in a great peace.

“Suddenly there was a growing murmur of voices and a great tramping of feet. A caravan had come in. A violent babble of uncouth sounds burst out on the other side of the planks. All the carriers were speaking together, and in the midst of the uproar the lamentable voice of the chief agent was heard ‘giving it up’ tearfully for the twentieth time that day.... He rose slowly. ‘What a frightful row,’ he said. He crossed the room gently to look at the sick man, and returning, said to me, ‘He does not hear.’ ‘What! Dead?’ I asked, startled. ‘No, not yet,’ he answered, with great composure. Then, alluding with a toss of the head to the tumult in the station-yard, ‘When one has got to make correct entries, one comes to hate those savages—hate them to the death.’ He remained thoughtful for a moment. ‘When you see Mr. Kurtz’ he went on, ‘tell him from me that everything here’—he glanced at the deck—‘is very satisfactory. I don’t like to write to him—with those messengers of ours you never know who may get hold of your letter—at that Central Station.’ He stared at me for a moment with his mild, bulging eyes. ‘Oh, he will go far, very far,’ he began again. ‘He will be a somebody in the Administration before long. They, above—the Council in Europe, you know—mean him to be.’

“He turned to his work. The noise outside had ceased, and presently in going out I stopped at the door. In the steady buzz of flies the homeward-bound agent was lying finished and insensible; the other, bent over his books, was making correct entries of perfectly correct transactions; and fifty feet below the doorstep I could see the still tree-tops of the grove of death.

“Next day I left that station at last, with a caravan of sixty men, for a two-hundred-mile tramp.

“No use telling you much about that. Paths, paths, everywhere; a stamped-in network of paths spreading over the empty land, through the long grass, through burnt grass, through thickets, down and up chilly ravines, up and down stony hills ablaze with heat; and a solitude, a solitude, nobody, not a hut. The population had cleared out a long time ago. Well, if a lot of mysterious niggers armed with all kinds of fearful weapons suddenly took to travelling on the road between Deal and Gravesend, catching the yokels right and left to carry heavy loads for them, I fancy every farm and cottage thereabouts would get empty very soon. Only here the dwellings were gone, too. Still I passed through several abandoned villages. There’s something pathetically childish in the ruins of grass walls. Day after day, with the stamp and shuffle of sixty pair of bare feet behind me, each pair under a 60-lb. load. Camp, cook, sleep, strike camp, march. Now and then a carrier dead in harness, at rest in the long grass near the path, with an empty water-gourd and his long staff lying by his side. A great silence around and above. Perhaps on some quiet night the tremor of far-off drums, sinking, swelling, a tremor vast, faint; a sound weird, appealing, suggestive, and wild—and perhaps with as profound a meaning as the sound of bells in a Christian country. Once a white man in an unbuttoned uniform, camping on the path with an armed escort of lank Zanzibaris, very hospitable and festive—not to say drunk. Was looking after the upkeep of the road, he declared. Can’t say I saw any road or any upkeep, unless the body of a middle-aged negro, with a bullet-hole in the forehead, upon which I absolutely stumbled three miles farther on, may be considered as a permanent improvement. I had a white companion, too, not a bad chap, but rather too fleshy and with the exasperating habit of fainting on the hot hillsides, miles away from the least bit of shade and water. Annoying, you know, to hold your own coat like a parasol over a man’s head while he is coming to. I couldn’t help asking him once what he meant by coming there at all. ‘To make money, of course. What do you think?’ he said, scornfully. Then he got fever, and had to be carried in a hammock slung under a pole. As he weighed sixteen stone I had no end of rows with the carriers. They jibbed, ran away, sneaked off with their loads in the night—quite a mutiny. So, one evening, I made a speech in English with gestures, not one of which was lost to the sixty pairs of eyes before me, and the next morning I started the hammock off in front all right. An hour afterwards I came upon the whole concern wrecked in a bush—man, hammock, groans, blankets, horrors. The heavy pole had skinned his poor nose. He was very anxious for me to kill somebody, but there wasn’t the shadow of a carrier near. I remembered the old doctor—‘It would be interesting for science to watch the mental changes of individuals, on the spot.’ I felt I was becoming scientifically interesting. However, all that is to no purpose. On the fifteenth day I came in sight of the big river again, and hobbled into the Central Station. It was on a back water surrounded by scrub and forest, with a pretty border of smelly mud on one side, and on the three others enclosed by a crazy fence of rushes. A neglected gap was all the gate it had, and the first glance at the place was enough to let you see the flabby devil was running that show. White men with long staves in their hands appeared languidly from amongst the buildings, strolling up to take a look at me, and then retired out of sight somewhere. One of them, a stout, excitable chap with black moustaches, informed me with great volubility and many digressions, as soon as I told him who I was, that my steamer was at the bottom of the river. I was thunderstruck. What, how, why? Oh, it was ‘all right.’ The ‘manager himself’ was there. All quite correct. ‘Everybody had behaved splendidly! splendidly!’—‘you must,’ he said in agitation, ‘go and see the general manager at once. He is waiting!’

“I did not see the real significance of that wreck at once. I fancy I see it now, but I am not sure—not at all. Certainly the affair was too stupid—when I think of it—to be altogether natural. Still... But at the moment it presented itself simply as a confounded nuisance. The steamer was sunk. They had started two days before in a sudden hurry up the river with the manager on board, in charge of some volunteer skipper, and before they had been out three hours they tore the bottom out of her on stones, and she sank near the south bank. I asked myself what I was to do there, now my boat was lost. As a matter of fact, I had plenty to do in fishing my command out of the river. I had to set about it the very next day. That, and the repairs when I brought the pieces to the station, took some months.

“My first interview with the manager was curious. He did not ask me to sit down after my twenty-mile walk that morning. He was commonplace in complexion, in features, in manners, and in voice. He was of middle size and of ordinary build. His eyes, of the usual blue, were perhaps remarkably cold, and he certainly could make his glance fall on one as trenchant and heavy as an axe. But even at these times the rest of his person seemed to disclaim the intention. Otherwise there was only an indefinable, faint expression of his lips, something stealthy—a smile—not a smile—I remember it, but I can’t explain. It was unconscious, this smile was, though just after he had said something it got intensified for an instant. It came at the end of his speeches like a seal applied on the words to make the meaning of the commonest phrase appear absolutely inscrutable. He was a common trader, from his youth up employed in these parts—nothing more. He was obeyed, yet he inspired neither love nor fear, nor even respect. He inspired uneasiness. That was it! Uneasiness. Not a definite mistrust—just uneasiness—nothing more. You have no idea how effective such a... a... faculty can be. He had no genius for organizing, for initiative, or for order even. That was evident in such things as the deplorable state of the station. He had no learning, and no intelligence. His position had come to him—why? Perhaps because he was never ill... He had served three terms of three years out there... Because triumphant health in the general rout of constitutions is a kind of power in itself. When he went home on leave he rioted on a large scale—pompously. Jack ashore—with a difference—in externals only. This one could gather from his casual talk. He originated nothing, he could keep the routine going—that’s all. But he was great. He was great by this little thing that it was impossible to tell what could control such a man. He never gave that secret away. Perhaps there was nothing within him. Such a suspicion made one pause—for out there there were no external checks. Once when various tropical diseases had laid low almost every ‘agent’ in the station, he was heard to say, ‘Men who come out here should have no entrails.’ He sealed the utterance with that smile of his, as though it had been a door opening into a darkness he had in his keeping. You fancied you had seen things—but the seal was on. When annoyed at meal-times by the constant quarrels of the white men about precedence, he ordered an immense round table to be made, for which a special house had to be built. This was the station’s mess-room. Where he sat was the first place—the rest were nowhere. One felt this to be his unalterable conviction. He was neither civil nor uncivil. He was quiet. He allowed his ‘boy’—an overfed young negro from the coast—to treat the white men, under his very eyes, with provoking insolence.$kitap$, 2358) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('heart-of-darkness', 'en', 2, $kitap$Part I (3)$kitap$, $kitap$“He began to speak as soon as he saw me. I had been very long on the road. He could not wait. Had to start without me. The up-river stations had to be relieved. There had been so many delays already that he did not know who was dead and who was alive, and how they got on—and so on, and so on. He paid no attention to my explanations, and, playing with a stick of sealing-wax, repeated several times that the situation was ‘very grave, very grave.’ There were rumours that a very important station was in jeopardy, and its chief, Mr. Kurtz, was ill. Hoped it was not true. Mr. Kurtz was... I felt weary and irritable. Hang Kurtz, I thought. I interrupted him by saying I had heard of Mr. Kurtz on the coast. ‘Ah! So they talk of him down there,’ he murmured to himself. Then he began again, assuring me Mr. Kurtz was the best agent he had, an exceptional man, of the greatest importance to the Company; therefore I could understand his anxiety. He was, he said, ‘very, very uneasy.’ Certainly he fidgeted on his chair a good deal, exclaimed, ‘Ah, Mr. Kurtz!’ broke the stick of sealing-wax and seemed dumfounded by the accident. Next thing he wanted to know ‘how long it would take to’... I interrupted him again. Being hungry, you know, and kept on my feet too. I was getting savage. ‘How can I tell?’ I said. ‘I haven’t even seen the wreck yet—some months, no doubt.’ All this talk seemed to me so futile. ‘Some months,’ he said. ‘Well, let us say three months before we can make a start. Yes. That ought to do the affair.’ I flung out of his hut (he lived all alone in a clay hut with a sort of verandah) muttering to myself my opinion of him. He was a chattering idiot. Afterwards I took it back when it was borne in upon me startlingly with what extreme nicety he had estimated the time requisite for the ‘affair.’

“I went to work the next day, turning, so to speak, my back on that station. In that way only it seemed to me I could keep my hold on the redeeming facts of life. Still, one must look about sometimes; and then I saw this station, these men strolling aimlessly about in the sunshine of the yard. I asked myself sometimes what it all meant. They wandered here and there with their absurd long staves in their hands, like a lot of faithless pilgrims bewitched inside a rotten fence. The word ‘ivory’ rang in the air, was whispered, was sighed. You would think they were praying to it. A taint of imbecile rapacity blew through it all, like a whiff from some corpse. By Jove! I’ve never seen anything so unreal in my life. And outside, the silent wilderness surrounding this cleared speck on the earth struck me as something great and invincible, like evil or truth, waiting patiently for the passing away of this fantastic invasion.

“Oh, these months! Well, never mind. Various things happened. One evening a grass shed full of calico, cotton prints, beads, and I don’t know what else, burst into a blaze so suddenly that you would have thought the earth had opened to let an avenging fire consume all that trash. I was smoking my pipe quietly by my dismantled steamer, and saw them all cutting capers in the light, with their arms lifted high, when the stout man with moustaches came tearing down to the river, a tin pail in his hand, assured me that everybody was ‘behaving splendidly, splendidly,’ dipped about a quart of water and tore back again. I noticed there was a hole in the bottom of his pail.

“I strolled up. There was no hurry. You see the thing had gone off like a box of matches. It had been hopeless from the very first. The flame had leaped high, driven everybody back, lighted up everything—and collapsed. The shed was already a heap of embers glowing fiercely. A nigger was being beaten near by. They said he had caused the fire in some way; be that as it may, he was screeching most horribly. I saw him, later, for several days, sitting in a bit of shade looking very sick and trying to recover himself; afterwards he arose and went out—and the wilderness without a sound took him into its bosom again. As I approached the glow from the dark I found myself at the back of two men, talking. I heard the name of Kurtz pronounced, then the words, ‘take advantage of this unfortunate accident.’ One of the men was the manager. I wished him a good evening. ‘Did you ever see anything like it—eh? it is incredible,’ he said, and walked off. The other man remained. He was a first-class agent, young, gentlemanly, a bit reserved, with a forked little beard and a hooked nose. He was stand-offish with the other agents, and they on their side said he was the manager’s spy upon them. As to me, I had hardly ever spoken to him before. We got into talk, and by and by we strolled away from the hissing ruins. Then he asked me to his room, which was in the main building of the station. He struck a match, and I perceived that this young aristocrat had not only a silver-mounted dressing-case but also a whole candle all to himself. Just at that time the manager was the only man supposed to have any right to candles. Native mats covered the clay walls; a collection of spears, assegais, shields, knives was hung up in trophies. The business intrusted to this fellow was the making of bricks—so I had been informed; but there wasn’t a fragment of a brick anywhere in the station, and he had been there more than a year—waiting. It seems he could not make bricks without something, I don’t know what—straw maybe. Anyway, it could not be found there and as it was not likely to be sent from Europe, it did not appear clear to me what he was waiting for. An act of special creation perhaps. However, they were all waiting—all the sixteen or twenty pilgrims of them—for something; and upon my word it did not seem an uncongenial occupation, from the way they took it, though the only thing that ever came to them was disease—as far as I could see. They beguiled the time by back-biting and intriguing against each other in a foolish kind of way. There was an air of plotting about that station, but nothing came of it, of course. It was as unreal as everything else—as the philanthropic pretence of the whole concern, as their talk, as their government, as their show of work. The only real feeling was a desire to get appointed to a trading-post where ivory was to be had, so that they could earn percentages. They intrigued and slandered and hated each other only on that account—but as to effectually lifting a little finger—oh, no. By heavens! there is something after all in the world allowing one man to steal a horse while another must not look at a halter. Steal a horse straight out. Very well. He has done it. Perhaps he can ride. But there is a way of looking at a halter that would provoke the most charitable of saints into a kick.

“I had no idea why he wanted to be sociable, but as we chatted in there it suddenly occurred to me the fellow was trying to get at something—in fact, pumping me. He alluded constantly to Europe, to the people I was supposed to know there—putting leading questions as to my acquaintances in the sepulchral city, and so on. His little eyes glittered like mica discs—with curiosity—though he tried to keep up a bit of superciliousness. At first I was astonished, but very soon I became awfully curious to see what he would find out from me. I couldn’t possibly imagine what I had in me to make it worth his while. It was very pretty to see how he baffled himself, for in truth my body was full only of chills, and my head had nothing in it but that wretched steamboat business. It was evident he took me for a perfectly shameless prevaricator. At last he got angry, and, to conceal a movement of furious annoyance, he yawned. I rose. Then I noticed a small sketch in oils, on a panel, representing a woman, draped and blindfolded, carrying a lighted torch. The background was sombre—almost black. The movement of the woman was stately, and the effect of the torchlight on the face was sinister.

“It arrested me, and he stood by civilly, holding an empty half-pint champagne bottle (medical comforts) with the candle stuck in it. To my question he said Mr. Kurtz had painted this—in this very station more than a year ago—while waiting for means to go to his trading post. ‘Tell me, pray,’ said I, ‘who is this Mr. Kurtz?’

“‘The chief of the Inner Station,’ he answered in a short tone, looking away. ‘Much obliged,’ I said, laughing. ‘And you are the brickmaker of the Central Station. Every one knows that.’ He was silent for a while. ‘He is a prodigy,’ he said at last. ‘He is an emissary of pity and science and progress, and devil knows what else. We want,’ he began to declaim suddenly, ‘for the guidance of the cause intrusted to us by Europe, so to speak, higher intelligence, wide sympathies, a singleness of purpose.’ ‘Who says that?’ I asked. ‘Lots of them,’ he replied. ‘Some even write that; and so he comes here, a special being, as you ought to know.’ ‘Why ought I to know?’ I interrupted, really surprised. He paid no attention. ‘Yes. Today he is chief of the best station, next year he will be assistant-manager, two years more and... but I dare-say you know what he will be in two years’ time. You are of the new gang—the gang of virtue. The same people who sent him specially also recommended you. Oh, don’t say no. I’ve my own eyes to trust.’ Light dawned upon me. My dear aunt’s influential acquaintances were producing an unexpected effect upon that young man. I nearly burst into a laugh. ‘Do you read the Company’s confidential correspondence?’ I asked. He hadn’t a word to say. It was great fun. ‘When Mr. Kurtz,’ I continued, severely, ‘is General Manager, you won’t have the opportunity.’

“He blew the candle out suddenly, and we went outside. The moon had risen. Black figures strolled about listlessly, pouring water on the glow, whence proceeded a sound of hissing; steam ascended in the moonlight, the beaten nigger groaned somewhere. ‘What a row the brute makes!’ said the indefatigable man with the moustaches, appearing near us. ‘Serve him right. Transgression—punishment—bang! Pitiless, pitiless. That’s the only way. This will prevent all conflagrations for the future. I was just telling the manager...’ He noticed my companion, and became crestfallen all at once. ‘Not in bed yet,’ he said, with a kind of servile heartiness; ‘it’s so natural. Ha! Danger—agitation.’ He vanished. I went on to the riverside, and the other followed me. I heard a scathing murmur at my ear, ‘Heap of muffs—go to.’ The pilgrims could be seen in knots gesticulating, discussing. Several had still their staves in their hands. I verily believe they took these sticks to bed with them. Beyond the fence the forest stood up spectrally in the moonlight, and through that dim stir, through the faint sounds of that lamentable courtyard, the silence of the land went home to one’s very heart—its mystery, its greatness, the amazing reality of its concealed life. The hurt nigger moaned feebly somewhere near by, and then fetched a deep sigh that made me mend my pace away from there. I felt a hand introducing itself under my arm. ‘My dear sir,’ said the fellow, ‘I don’t want to be misunderstood, and especially by you, who will see Mr. Kurtz long before I can have that pleasure. I wouldn’t like him to get a false idea of my disposition....’

“I let him run on, this papier-mache Mephistopheles, and it seemed to me that if I tried I could poke my forefinger through him, and would find nothing inside but a little loose dirt, maybe. He, don’t you see, had been planning to be assistant-manager by and by under the present man, and I could see that the coming of that Kurtz had upset them both not a little. He talked precipitately, and I did not try to stop him. I had my shoulders against the wreck of my steamer, hauled up on the slope like a carcass of some big river animal. The smell of mud, of primeval mud, by Jove! was in my nostrils, the high stillness of primeval forest was before my eyes; there were shiny patches on the black creek. The moon had spread over everything a thin layer of silver—over the rank grass, over the mud, upon the wall of matted vegetation standing higher than the wall of a temple, over the great river I could see through a sombre gap glittering, glittering, as it flowed broadly by without a murmur. All this was great, expectant, mute, while the man jabbered about himself. I wondered whether the stillness on the face of the immensity looking at us two were meant as an appeal or as a menace. What were we who had strayed in here? Could we handle that dumb thing, or would it handle us? I felt how big, how confoundedly big, was that thing that couldn’t talk, and perhaps was deaf as well. What was in there? I could see a little ivory coming out from there, and I had heard Mr. Kurtz was in there. I had heard enough about it, too—God knows! Yet somehow it didn’t bring any image with it—no more than if I had been told an angel or a fiend was in there. I believed it in the same way one of you might believe there are inhabitants in the planet Mars. I knew once a Scotch sailmaker who was certain, dead sure, there were people in Mars. If you asked him for some idea how they looked and behaved, he would get shy and mutter something about ‘walking on all-fours.’ If you as much as smiled, he would—though a man of sixty—offer to fight you. I would not have gone so far as to fight for Kurtz, but I went for him near enough to a lie. You know I hate, detest, and can’t bear a lie, not because I am straighter than the rest of us, but simply because it appalls me. There is a taint of death, a flavour of mortality in lies—which is exactly what I hate and detest in the world—what I want to forget. It makes me miserable and sick, like biting something rotten would do. Temperament, I suppose. Well, I went near enough to it by letting the young fool there believe anything he liked to imagine as to my influence in Europe. I became in an instant as much of a pretence as the rest of the bewitched pilgrims. This simply because I had a notion it somehow would be of help to that Kurtz whom at the time I did not see—you understand. He was just a word for me. I did not see the man in the name any more than you do. Do you see him? Do you see the story? Do you see anything? It seems to me I am trying to tell you a dream—making a vain attempt, because no relation of a dream can convey the dream-sensation, that commingling of absurdity, surprise, and bewilderment in a tremor of struggling revolt, that notion of being captured by the incredible which is of the very essence of dreams....”

He was silent for a while.

“... No, it is impossible; it is impossible to convey the life-sensation of any given epoch of one’s existence—that which makes its truth, its meaning—its subtle and penetrating essence. It is impossible. We live, as we dream—alone....”

He paused again as if reflecting, then added:

“Of course in this you fellows see more than I could then. You see me, whom you know....”

It had become so pitch dark that we listeners could hardly see one another. For a long time already he, sitting apart, had been no more to us than a voice. There was not a word from anybody. The others might have been asleep, but I was awake. I listened, I listened on the watch for the sentence, for the word, that would give me the clue to the faint uneasiness inspired by this narrative that seemed to shape itself without human lips in the heavy night-air of the river.

“... Yes—I let him run on,” Marlow began again, “and think what he pleased about the powers that were behind me. I did! And there was nothing behind me! There was nothing but that wretched, old, mangled steamboat I was leaning against, while he talked fluently about ‘the necessity for every man to get on.’ ‘And when one comes out here, you conceive, it is not to gaze at the moon.’ Mr. Kurtz was a ‘universal genius,’ but even a genius would find it easier to work with ‘adequate tools—intelligent men.’ He did not make bricks—why, there was a physical impossibility in the way—as I was well aware; and if he did secretarial work for the manager, it was because ‘no sensible man rejects wantonly the confidence of his superiors.’ Did I see it? I saw it. What more did I want? What I really wanted was rivets, by heaven! Rivets. To get on with the work—to stop the hole. Rivets I wanted. There were cases of them down at the coast—cases—piled up—burst—split! You kicked a loose rivet at every second step in that station-yard on the hillside. Rivets had rolled into the grove of death. You could fill your pockets with rivets for the trouble of stooping down—and there wasn’t one rivet to be found where it was wanted. We had plates that would do, but nothing to fasten them with. And every week the messenger, a long negro, letter-bag on shoulder and staff in hand, left our station for the coast. And several times a week a coast caravan came in with trade goods—ghastly glazed calico that made you shudder only to look at it, glass beads value about a penny a quart, confounded spotted cotton handkerchiefs. And no rivets. Three carriers could have brought all that was wanted to set that steamboat afloat.

“He was becoming confidential now, but I fancy my unresponsive attitude must have exasperated him at last, for he judged it necessary to inform me he feared neither God nor devil, let alone any mere man. I said I could see that very well, but what I wanted was a certain quantity of rivets—and rivets were what really Mr. Kurtz wanted, if he had only known it. Now letters went to the coast every week.... ‘My dear sir,’ he cried, ‘I write from dictation.’ I demanded rivets. There was a way—for an intelligent man. He changed his manner; became very cold, and suddenly began to talk about a hippopotamus; wondered whether sleeping on board the steamer (I stuck to my salvage night and day) I wasn’t disturbed. There was an old hippo that had the bad habit of getting out on the bank and roaming at night over the station grounds. The pilgrims used to turn out in a body and empty every rifle they could lay hands on at him. Some even had sat up o’ nights for him. All this energy was wasted, though. ‘That animal has a charmed life,’ he said; ‘but you can say this only of brutes in this country. No man—you apprehend me?—no man here bears a charmed life.’ He stood there for a moment in the moonlight with his delicate hooked nose set a little askew, and his mica eyes glittering without a wink, then, with a curt Good-night, he strode off. I could see he was disturbed and considerably puzzled, which made me feel more hopeful than I had been for days. It was a great comfort to turn from that chap to my influential friend, the battered, twisted, ruined, tin-pot steamboat. I clambered on board. She rang under my feet like an empty Huntley & Palmer biscuit-tin kicked along a gutter; she was nothing so solid in make, and rather less pretty in shape, but I had expended enough hard work on her to make me love her. No influential friend would have served me better. She had given me a chance to come out a bit—to find out what I could do. No, I don’t like work. I had rather laze about and think of all the fine things that can be done. I don’t like work—no man does—but I like what is in the work—the chance to find yourself. Your own reality—for yourself, not for others—what no other man can ever know. They can only see the mere show, and never can tell what it really means.

“I was not surprised to see somebody sitting aft, on the deck, with his legs dangling over the mud. You see I rather chummed with the few mechanics there were in that station, whom the other pilgrims naturally despised—on account of their imperfect manners, I suppose. This was the foreman—a boiler-maker by trade—a good worker. He was a lank, bony, yellow-faced man, with big intense eyes. His aspect was worried, and his head was as bald as the palm of my hand; but his hair in falling seemed to have stuck to his chin, and had prospered in the new locality, for his beard hung down to his waist. He was a widower with six young children (he had left them in charge of a sister of his to come out there), and the passion of his life was pigeon-flying. He was an enthusiast and a connoisseur. He would rave about pigeons. After work hours he used sometimes to come over from his hut for a talk about his children and his pigeons; at work, when he had to crawl in the mud under the bottom of the steamboat, he would tie up that beard of his in a kind of white serviette he brought for the purpose. It had loops to go over his ears. In the evening he could be seen squatted on the bank rinsing that wrapper in the creek with great care, then spreading it solemnly on a bush to dry.

“I slapped him on the back and shouted, ‘We shall have rivets!’ He scrambled to his feet exclaiming, ‘No! Rivets!’ as though he couldn’t believe his ears. Then in a low voice, ‘You... eh?’ I don’t know why we behaved like lunatics. I put my finger to the side of my nose and nodded mysteriously. ‘Good for you!’ he cried, snapped his fingers above his head, lifting one foot. I tried a jig. We capered on the iron deck. A frightful clatter came out of that hulk, and the virgin forest on the other bank of the creek sent it back in a thundering roll upon the sleeping station. It must have made some of the pilgrims sit up in their hovels. A dark figure obscured the lighted doorway of the manager’s hut, vanished, then, a second or so after, the doorway itself vanished, too. We stopped, and the silence driven away by the stamping of our feet flowed back again from the recesses of the land. The great wall of vegetation, an exuberant and entangled mass of trunks, branches, leaves, boughs, festoons, motionless in the moonlight, was like a rioting invasion of soundless life, a rolling wave of plants, piled up, crested, ready to topple over the creek, to sweep every little man of us out of his little existence. And it moved not. A deadened burst of mighty splashes and snorts reached us from afar, as though an icthyosaurus had been taking a bath of glitter in the great river. ‘After all,’ said the boiler-maker in a reasonable tone, ‘why shouldn’t we get the rivets?’ Why not, indeed! I did not know of any reason why we shouldn’t. ‘They’ll come in three weeks,’ I said confidently.

“But they didn’t. Instead of rivets there came an invasion, an infliction, a visitation. It came in sections during the next three weeks, each section headed by a donkey carrying a white man in new clothes and tan shoes, bowing from that elevation right and left to the impressed pilgrims. A quarrelsome band of footsore sulky niggers trod on the heels of the donkey; a lot of tents, camp-stools, tin boxes, white cases, brown bales would be shot down in the courtyard, and the air of mystery would deepen a little over the muddle of the station. Five such instalments came, with their absurd air of disorderly flight with the loot of innumerable outfit shops and provision stores, that, one would think, they were lugging, after a raid, into the wilderness for equitable division. It was an inextricable mess of things decent in themselves but that human folly made look like the spoils of thieving.

“This devoted band called itself the Eldorado Exploring Expedition, and I believe they were sworn to secrecy. Their talk, however, was the talk of sordid buccaneers: it was reckless without hardihood, greedy without audacity, and cruel without courage; there was not an atom of foresight or of serious intention in the whole batch of them, and they did not seem aware these things are wanted for the work of the world. To tear treasure out of the bowels of the land was their desire, with no more moral purpose at the back of it than there is in burglars breaking into a safe. Who paid the expenses of the noble enterprise I don’t know; but the uncle of our manager was leader of that lot.

“In exterior he resembled a butcher in a poor neighbourhood, and his eyes had a look of sleepy cunning. He carried his fat paunch with ostentation on his short legs, and during the time his gang infested the station spoke to no one but his nephew. You could see these two roaming about all day long with their heads close together in an everlasting confab.

“I had given up worrying myself about the rivets. One’s capacity for that kind of folly is more limited than you would suppose. I said Hang!—and let things slide. I had plenty of time for meditation, and now and then I would give some thought to Kurtz. I wasn’t very interested in him. No. Still, I was curious to see whether this man, who had come out equipped with moral ideas of some sort, would climb to the top after all and how he would set about his work when there.”$kitap$, 2156) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('heart-of-darkness', 'en', 3, $kitap$Part II (1)$kitap$, $kitap$“One evening as I was lying flat on the deck of my steamboat, I heard voices approaching—and there were the nephew and the uncle strolling along the bank. I laid my head on my arm again, and had nearly lost myself in a doze, when somebody said in my ear, as it were: ‘I am as harmless as a little child, but I don’t like to be dictated to. Am I the manager—or am I not? I was ordered to send him there. It’s incredible.’ ... I became aware that the two were standing on the shore alongside the forepart of the steamboat, just below my head. I did not move; it did not occur to me to move: I was sleepy. ‘It is unpleasant,’ grunted the uncle. ‘He has asked the Administration to be sent there,’ said the other, ‘with the idea of showing what he could do; and I was instructed accordingly. Look at the influence that man must have. Is it not frightful?’ They both agreed it was frightful, then made several bizarre remarks: ‘Make rain and fine weather—one man—the Council—by the nose’—bits of absurd sentences that got the better of my drowsiness, so that I had pretty near the whole of my wits about me when the uncle said, ‘The climate may do away with this difficulty for you. Is he alone there?’ ‘Yes,’ answered the manager; ‘he sent his assistant down the river with a note to me in these terms: “Clear this poor devil out of the country, and don’t bother sending more of that sort. I had rather be alone than have the kind of men you can dispose of with me.” It was more than a year ago. Can you imagine such impudence!’ ‘Anything since then?’ asked the other hoarsely. ‘Ivory,’ jerked the nephew; ‘lots of it—prime sort—lots—most annoying, from him.’ ‘And with that?’ questioned the heavy rumble. ‘Invoice,’ was the reply fired out, so to speak. Then silence. They had been talking about Kurtz.

“I was broad awake by this time, but, lying perfectly at ease, remained still, having no inducement to change my position. ‘How did that ivory come all this way?’ growled the elder man, who seemed very vexed. The other explained that it had come with a fleet of canoes in charge of an English half-caste clerk Kurtz had with him; that Kurtz had apparently intended to return himself, the station being by that time bare of goods and stores, but after coming three hundred miles, had suddenly decided to go back, which he started to do alone in a small dugout with four paddlers, leaving the half-caste to continue down the river with the ivory. The two fellows there seemed astounded at anybody attempting such a thing. They were at a loss for an adequate motive. As to me, I seemed to see Kurtz for the first time. It was a distinct glimpse: the dugout, four paddling savages, and the lone white man turning his back suddenly on the headquarters, on relief, on thoughts of home—perhaps; setting his face towards the depths of the wilderness, towards his empty and desolate station. I did not know the motive. Perhaps he was just simply a fine fellow who stuck to his work for its own sake. His name, you understand, had not been pronounced once. He was ‘that man.’ The half-caste, who, as far as I could see, had conducted a difficult trip with great prudence and pluck, was invariably alluded to as ‘that scoundrel.’ The ‘scoundrel’ had reported that the ‘man’ had been very ill—had recovered imperfectly.... The two below me moved away then a few paces, and strolled back and forth at some little distance. I heard: ‘Military post—doctor—two hundred miles—quite alone now—unavoidable delays—nine months—no news—strange rumours.’ They approached again, just as the manager was saying, ‘No one, as far as I know, unless a species of wandering trader—a pestilential fellow, snapping ivory from the natives.’ Who was it they were talking about now? I gathered in snatches that this was some man supposed to be in Kurtz’s district, and of whom the manager did not approve. ‘We will not be free from unfair competition till one of these fellows is hanged for an example,’ he said. ‘Certainly,’ grunted the other; ‘get him hanged! Why not? Anything—anything can be done in this country. That’s what I say; nobody here, you understand, here, can endanger your position. And why? You stand the climate—you outlast them all. The danger is in Europe; but there before I left I took care to—’ They moved off and whispered, then their voices rose again. ‘The extraordinary series of delays is not my fault. I did my best.’ The fat man sighed. ‘Very sad.’ ‘And the pestiferous absurdity of his talk,’ continued the other; ‘he bothered me enough when he was here. “Each station should be like a beacon on the road towards better things, a centre for trade of course, but also for humanizing, improving, instructing.” Conceive you—that ass! And he wants to be manager! No, it’s—’ Here he got choked by excessive indignation, and I lifted my head the least bit. I was surprised to see how near they were—right under me. I could have spat upon their hats. They were looking on the ground, absorbed in thought. The manager was switching his leg with a slender twig: his sagacious relative lifted his head. ‘You have been well since you came out this time?’ he asked. The other gave a start. ‘Who? I? Oh! Like a charm—like a charm. But the rest—oh, my goodness! All sick. They die so quick, too, that I haven’t the time to send them out of the country—it’s incredible!’ ‘Hm’m. Just so,’ grunted the uncle. ‘Ah! my boy, trust to this—I say, trust to this.’ I saw him extend his short flipper of an arm for a gesture that took in the forest, the creek, the mud, the river—seemed to beckon with a dishonouring flourish before the sunlit face of the land a treacherous appeal to the lurking death, to the hidden evil, to the profound darkness of its heart. It was so startling that I leaped to my feet and looked back at the edge of the forest, as though I had expected an answer of some sort to that black display of confidence. You know the foolish notions that come to one sometimes. The high stillness confronted these two figures with its ominous patience, waiting for the passing away of a fantastic invasion.

“They swore aloud together—out of sheer fright, I believe—then pretending not to know anything of my existence, turned back to the station. The sun was low; and leaning forward side by side, they seemed to be tugging painfully uphill their two ridiculous shadows of unequal length, that trailed behind them slowly over the tall grass without bending a single blade.

“In a few days the Eldorado Expedition went into the patient wilderness, that closed upon it as the sea closes over a diver. Long afterwards the news came that all the donkeys were dead. I know nothing as to the fate of the less valuable animals. They, no doubt, like the rest of us, found what they deserved. I did not inquire. I was then rather excited at the prospect of meeting Kurtz very soon. When I say very soon I mean it comparatively. It was just two months from the day we left the creek when we came to the bank below Kurtz’s station.

“Going up that river was like traveling back to the earliest beginnings of the world, when vegetation rioted on the earth and the big trees were kings. An empty stream, a great silence, an impenetrable forest. The air was warm, thick, heavy, sluggish. There was no joy in the brilliance of sunshine. The long stretches of the waterway ran on, deserted, into the gloom of overshadowed distances. On silvery sand-banks hippos and alligators sunned themselves side by side. The broadening waters flowed through a mob of wooded islands; you lost your way on that river as you would in a desert, and butted all day long against shoals, trying to find the channel, till you thought yourself bewitched and cut off for ever from everything you had known once—somewhere—far away—in another existence perhaps. There were moments when one’s past came back to one, as it will sometimes when you have not a moment to spare for yourself; but it came in the shape of an unrestful and noisy dream, remembered with wonder amongst the overwhelming realities of this strange world of plants, and water, and silence. And this stillness of life did not in the least resemble a peace. It was the stillness of an implacable force brooding over an inscrutable intention. It looked at you with a vengeful aspect. I got used to it afterwards; I did not see it any more; I had no time. I had to keep guessing at the channel; I had to discern, mostly by inspiration, the signs of hidden banks; I watched for sunken stones; I was learning to clap my teeth smartly before my heart flew out, when I shaved by a fluke some infernal sly old snag that would have ripped the life out of the tin-pot steamboat and drowned all the pilgrims; I had to keep a lookout for the signs of dead wood we could cut up in the night for next day’s steaming. When you have to attend to things of that sort, to the mere incidents of the surface, the reality—the reality, I tell you—fades. The inner truth is hidden—luckily, luckily. But I felt it all the same; I felt often its mysterious stillness watching me at my monkey tricks, just as it watches you fellows performing on your respective tight-ropes for—what is it? half-a-crown a tumble—”

“Try to be civil, Marlow,” growled a voice, and I knew there was at least one listener awake besides myself.

“I beg your pardon. I forgot the heartache which makes up the rest of the price. And indeed what does the price matter, if the trick be well done? You do your tricks very well. And I didn’t do badly either, since I managed not to sink that steamboat on my first trip. It’s a wonder to me yet. Imagine a blindfolded man set to drive a van over a bad road. I sweated and shivered over that business considerably, I can tell you. After all, for a seaman, to scrape the bottom of the thing that’s supposed to float all the time under his care is the unpardonable sin. No one may know of it, but you never forget the thump—eh? A blow on the very heart. You remember it, you dream of it, you wake up at night and think of it—years after—and go hot and cold all over. I don’t pretend to say that steamboat floated all the time. More than once she had to wade for a bit, with twenty cannibals splashing around and pushing. We had enlisted some of these chaps on the way for a crew. Fine fellows—cannibals—in their place. They were men one could work with, and I am grateful to them. And, after all, they did not eat each other before my face: they had brought along a provision of hippo-meat which went rotten, and made the mystery of the wilderness stink in my nostrils. Phoo! I can sniff it now. I had the manager on board and three or four pilgrims with their staves—all complete. Sometimes we came upon a station close by the bank, clinging to the skirts of the unknown, and the white men rushing out of a tumble-down hovel, with great gestures of joy and surprise and welcome, seemed very strange—had the appearance of being held there captive by a spell. The word ivory would ring in the air for a while—and on we went again into the silence, along empty reaches, round the still bends, between the high walls of our winding way, reverberating in hollow claps the ponderous beat of the stern-wheel. Trees, trees, millions of trees, massive, immense, running up high; and at their foot, hugging the bank against the stream, crept the little begrimed steamboat, like a sluggish beetle crawling on the floor of a lofty portico. It made you feel very small, very lost, and yet it was not altogether depressing, that feeling. After all, if you were small, the grimy beetle crawled on—which was just what you wanted it to do. Where the pilgrims imagined it crawled to I don’t know. To some place where they expected to get something. I bet! For me it crawled towards Kurtz—exclusively; but when the steam-pipes started leaking we crawled very slow. The reaches opened before us and closed behind, as if the forest had stepped leisurely across the water to bar the way for our return. We penetrated deeper and deeper into the heart of darkness. It was very quiet there. At night sometimes the roll of drums behind the curtain of trees would run up the river and remain sustained faintly, as if hovering in the air high over our heads, till the first break of day. Whether it meant war, peace, or prayer we could not tell. The dawns were heralded by the descent of a chill stillness; the wood-cutters slept, their fires burned low; the snapping of a twig would make you start. We were wanderers on a prehistoric earth, on an earth that wore the aspect of an unknown planet. We could have fancied ourselves the first of men taking possession of an accursed inheritance, to be subdued at the cost of profound anguish and of excessive toil. But suddenly, as we struggled round a bend, there would be a glimpse of rush walls, of peaked grass-roofs, a burst of yells, a whirl of black limbs, a mass of hands clapping, of feet stamping, of bodies swaying, of eyes rolling, under the droop of heavy and motionless foliage. The steamer toiled along slowly on the edge of a black and incomprehensible frenzy. The prehistoric man was cursing us, praying to us, welcoming us—who could tell? We were cut off from the comprehension of our surroundings; we glided past like phantoms, wondering and secretly appalled, as sane men would be before an enthusiastic outbreak in a madhouse. We could not understand because we were too far and could not remember because we were travelling in the night of first ages, of those ages that are gone, leaving hardly a sign—and no memories.

“The earth seemed unearthly. We are accustomed to look upon the shackled form of a conquered monster, but there—there you could look at a thing monstrous and free. It was unearthly, and the men were—No, they were not inhuman. Well, you know, that was the worst of it—this suspicion of their not being inhuman. It would come slowly to one. They howled and leaped, and spun, and made horrid faces; but what thrilled you was just the thought of their humanity—like yours—the thought of your remote kinship with this wild and passionate uproar. Ugly. Yes, it was ugly enough; but if you were man enough you would admit to yourself that there was in you just the faintest trace of a response to the terrible frankness of that noise, a dim suspicion of there being a meaning in it which you—you so remote from the night of first ages—could comprehend. And why not? The mind of man is capable of anything—because everything is in it, all the past as well as all the future. What was there after all? Joy, fear, sorrow, devotion, valour, rage—who can tell?—but truth—truth stripped of its cloak of time. Let the fool gape and shudder—the man knows, and can look on without a wink. But he must at least be as much of a man as these on the shore. He must meet that truth with his own true stuff—with his own inborn strength. Principles won’t do. Acquisitions, clothes, pretty rags—rags that would fly off at the first good shake. No; you want a deliberate belief. An appeal to me in this fiendish row—is there? Very well; I hear; I admit, but I have a voice, too, and for good or evil mine is the speech that cannot be silenced. Of course, a fool, what with sheer fright and fine sentiments, is always safe. Who’s that grunting? You wonder I didn’t go ashore for a howl and a dance? Well, no—I didn’t. Fine sentiments, you say? Fine sentiments, be hanged! I had no time. I had to mess about with white-lead and strips of woolen blanket helping to put bandages on those leaky steam-pipes—I tell you. I had to watch the steering, and circumvent those snags, and get the tin-pot along by hook or by crook. There was surface-truth enough in these things to save a wiser man. And between whiles I had to look after the savage who was fireman. He was an improved specimen; he could fire up a vertical boiler. He was there below me, and, upon my word, to look at him was as edifying as seeing a dog in a parody of breeches and a feather hat, walking on his hind-legs. A few months of training had done for that really fine chap. He squinted at the steam-gauge and at the water-gauge with an evident effort of intrepidity—and he had filed teeth, too, the poor devil, and the wool of his pate shaved into queer patterns, and three ornamental scars on each of his cheeks. He ought to have been clapping his hands and stamping his feet on the bank, instead of which he was hard at work, a thrall to strange witchcraft, full of improving knowledge. He was useful because he had been instructed; and what he knew was this—that should the water in that transparent thing disappear, the evil spirit inside the boiler would get angry through the greatness of his thirst, and take a terrible vengeance. So he sweated and fired up and watched the glass fearfully (with an impromptu charm, made of rags, tied to his arm, and a piece of polished bone, as big as a watch, stuck flatways through his lower lip), while the wooded banks slipped past us slowly, the short noise was left behind, the interminable miles of silence—and we crept on, towards Kurtz. But the snags were thick, the water was treacherous and shallow, the boiler seemed indeed to have a sulky devil in it, and thus neither that fireman nor I had any time to peer into our creepy thoughts.

“Some fifty miles below the Inner Station we came upon a hut of reeds, an inclined and melancholy pole, with the unrecognizable tatters of what had been a flag of some sort flying from it, and a neatly stacked wood-pile. This was unexpected. We came to the bank, and on the stack of firewood found a flat piece of board with some faded pencil-writing on it. When deciphered it said: ‘Wood for you. Hurry up. Approach cautiously.’ There was a signature, but it was illegible—not Kurtz—a much longer word. ‘Hurry up.’ Where? Up the river? ‘Approach cautiously.’ We had not done so. But the warning could not have been meant for the place where it could be only found after approach. Something was wrong above. But what—and how much? That was the question. We commented adversely upon the imbecility of that telegraphic style. The bush around said nothing, and would not let us look very far, either. A torn curtain of red twill hung in the doorway of the hut, and flapped sadly in our faces. The dwelling was dismantled; but we could see a white man had lived there not very long ago. There remained a rude table—a plank on two posts; a heap of rubbish reposed in a dark corner, and by the door I picked up a book. It had lost its covers, and the pages had been thumbed into a state of extremely dirty softness; but the back had been lovingly stitched afresh with white cotton thread, which looked clean yet. It was an extraordinary find. Its title was, An Inquiry into some Points of Seamanship, by a man Towser, Towson—some such name—Master in his Majesty’s Navy. The matter looked dreary reading enough, with illustrative diagrams and repulsive tables of figures, and the copy was sixty years old. I handled this amazing antiquity with the greatest possible tenderness, lest it should dissolve in my hands. Within, Towson or Towser was inquiring earnestly into the breaking strain of ships’ chains and tackle, and other such matters. Not a very enthralling book; but at the first glance you could see there a singleness of intention, an honest concern for the right way of going to work, which made these humble pages, thought out so many years ago, luminous with another than a professional light. The simple old sailor, with his talk of chains and purchases, made me forget the jungle and the pilgrims in a delicious sensation of having come upon something unmistakably real. Such a book being there was wonderful enough; but still more astounding were the notes pencilled in the margin, and plainly referring to the text. I couldn’t believe my eyes! They were in cipher! Yes, it looked like cipher. Fancy a man lugging with him a book of that description into this nowhere and studying it—and making notes—in cipher at that! It was an extravagant mystery.

“I had been dimly aware for some time of a worrying noise, and when I lifted my eyes I saw the wood-pile was gone, and the manager, aided by all the pilgrims, was shouting at me from the riverside. I slipped the book into my pocket. I assure you to leave off reading was like tearing myself away from the shelter of an old and solid friendship.

“I started the lame engine ahead. ‘It must be this miserable trader—this intruder,’ exclaimed the manager, looking back malevolently at the place we had left. ‘He must be English,’ I said. ‘It will not save him from getting into trouble if he is not careful,’ muttered the manager darkly. I observed with assumed innocence that no man was safe from trouble in this world.

“The current was more rapid now, the steamer seemed at her last gasp, the stern-wheel flopped languidly, and I caught myself listening on tiptoe for the next beat of the boat, for in sober truth I expected the wretched thing to give up every moment. It was like watching the last flickers of a life. But still we crawled. Sometimes I would pick out a tree a little way ahead to measure our progress towards Kurtz by, but I lost it invariably before we got abreast. To keep the eyes so long on one thing was too much for human patience. The manager displayed a beautiful resignation. I fretted and fumed and took to arguing with myself whether or no I would talk openly with Kurtz; but before I could come to any conclusion it occurred to me that my speech or my silence, indeed any action of mine, would be a mere futility. What did it matter what any one knew or ignored? What did it matter who was manager? One gets sometimes such a flash of insight. The essentials of this affair lay deep under the surface, beyond my reach, and beyond my power of meddling.

“Towards the evening of the second day we judged ourselves about eight miles from Kurtz’s station. I wanted to push on; but the manager looked grave, and told me the navigation up there was so dangerous that it would be advisable, the sun being very low already, to wait where we were till next morning. Moreover, he pointed out that if the warning to approach cautiously were to be followed, we must approach in daylight—not at dusk or in the dark. This was sensible enough. Eight miles meant nearly three hours’ steaming for us, and I could also see suspicious ripples at the upper end of the reach. Nevertheless, I was annoyed beyond expression at the delay, and most unreasonably, too, since one night more could not matter much after so many months. As we had plenty of wood, and caution was the word, I brought up in the middle of the stream. The reach was narrow, straight, with high sides like a railway cutting. The dusk came gliding into it long before the sun had set. The current ran smooth and swift, but a dumb immobility sat on the banks. The living trees, lashed together by the creepers and every living bush of the undergrowth, might have been changed into stone, even to the slenderest twig, to the lightest leaf. It was not sleep—it seemed unnatural, like a state of trance. Not the faintest sound of any kind could be heard. You looked on amazed, and began to suspect yourself of being deaf—then the night came suddenly, and struck you blind as well. About three in the morning some large fish leaped, and the loud splash made me jump as though a gun had been fired. When the sun rose there was a white fog, very warm and clammy, and more blinding than the night. It did not shift or drive; it was just there, standing all round you like something solid. At eight or nine, perhaps, it lifted as a shutter lifts. We had a glimpse of the towering multitude of trees, of the immense matted jungle, with the blazing little ball of the sun hanging over it—all perfectly still—and then the white shutter came down again, smoothly, as if sliding in greased grooves. I ordered the chain, which we had begun to heave in, to be paid out again. Before it stopped running with a muffled rattle, a cry, a very loud cry, as of infinite desolation, soared slowly in the opaque air. It ceased. A complaining clamour, modulated in savage discords, filled our ears. The sheer unexpectedness of it made my hair stir under my cap. I don’t know how it struck the others: to me it seemed as though the mist itself had screamed, so suddenly, and apparently from all sides at once, did this tumultuous and mournful uproar arise. It culminated in a hurried outbreak of almost intolerably excessive shrieking, which stopped short, leaving us stiffened in a variety of silly attitudes, and obstinately listening to the nearly as appalling and excessive silence. ‘Good God! What is the meaning—’ stammered at my elbow one of the pilgrims—a little fat man, with sandy hair and red whiskers, who wore sidespring boots, and pink pyjamas tucked into his socks. Two others remained open-mouthed a whole minute, then dashed into the little cabin, to rush out incontinently and stand darting scared glances, with Winchesters at ‘ready’ in their hands. What we could see was just the steamer we were on, her outlines blurred as though she had been on the point of dissolving, and a misty strip of water, perhaps two feet broad, around her—and that was all. The rest of the world was nowhere, as far as our eyes and ears were concerned. Just nowhere. Gone, disappeared; swept off without leaving a whisper or a shadow behind.

“I went forward, and ordered the chain to be hauled in short, so as to be ready to trip the anchor and move the steamboat at once if necessary. ‘Will they attack?’ whispered an awed voice. ‘We will be all butchered in this fog,’ murmured another. The faces twitched with the strain, the hands trembled slightly, the eyes forgot to wink. It was very curious to see the contrast of expressions of the white men and of the black fellows of our crew, who were as much strangers to that part of the river as we, though their homes were only eight hundred miles away. The whites, of course greatly discomposed, had besides a curious look of being painfully shocked by such an outrageous row. The others had an alert, naturally interested expression; but their faces were essentially quiet, even those of the one or two who grinned as they hauled at the chain. Several exchanged short, grunting phrases, which seemed to settle the matter to their satisfaction. Their headman, a young, broad-chested black, severely draped in dark-blue fringed cloths, with fierce nostrils and his hair all done up artfully in oily ringlets, stood near me. ‘Aha!’ I said, just for good fellowship’s sake. ‘Catch ’im,’ he snapped, with a bloodshot widening of his eyes and a flash of sharp teeth—‘catch ’im. Give ’im to us.’ ‘To you, eh?’ I asked; ‘what would you do with them?’ ‘Eat ’im!’ he said curtly, and, leaning his elbow on the rail, looked out into the fog in a dignified and profoundly pensive attitude. I would no doubt have been properly horrified, had it not occurred to me that he and his chaps must be very hungry: that they must have been growing increasingly hungry for at least this month past. They had been engaged for six months (I don’t think a single one of them had any clear idea of time, as we at the end of countless ages have. They still belonged to the beginnings of time—had no inherited experience to teach them as it were), and of course, as long as there was a piece of paper written over in accordance with some farcical law or other made down the river, it didn’t enter anybody’s head to trouble how they would live. Certainly they had brought with them some rotten hippo-meat, which couldn’t have lasted very long, anyway, even if the pilgrims hadn’t, in the midst of a shocking hullabaloo, thrown a considerable quantity of it overboard. It looked like a high-handed proceeding; but it was really a case of legitimate self-defence. You can’t breathe dead hippo waking, sleeping, and eating, and at the same time keep your precarious grip on existence. Besides that, they had given them every week three pieces of brass wire, each about nine inches long; and the theory was they were to buy their provisions with that currency in riverside villages. You can see how that worked. There were either no villages, or the people were hostile, or the director, who like the rest of us fed out of tins, with an occasional old he-goat thrown in, didn’t want to stop the steamer for some more or less recondite reason. So, unless they swallowed the wire itself, or made loops of it to snare the fishes with, I don’t see what good their extravagant salary could be to them. I must say it was paid with a regularity worthy of a large and honourable trading company. For the rest, the only thing to eat—though it didn’t look eatable in the least—I saw in their possession was a few lumps of some stuff like half-cooked dough, of a dirty lavender colour, they kept wrapped in leaves, and now and then swallowed a piece of, but so small that it seemed done more for the looks of the thing than for any serious purpose of sustenance. Why in the name of all the gnawing devils of hunger they didn’t go for us—they were thirty to five—and have a good tuck-in for once, amazes me now when I think of it. They were big powerful men, with not much capacity to weigh the consequences, with courage, with strength, even yet, though their skins were no longer glossy and their muscles no longer hard. And I saw that something restraining, one of those human secrets that baffle probability, had come into play there. I looked at them with a swift quickening of interest—not because it occurred to me I might be eaten by them before very long, though I own to you that just then I perceived—in a new light, as it were—how unwholesome the pilgrims looked, and I hoped, yes, I positively hoped, that my aspect was not so—what shall I say?—so—unappetizing: a touch of fantastic vanity which fitted well with the dream-sensation that pervaded all my days at that time. Perhaps I had a little fever, too. One can’t live with one’s finger everlastingly on one’s pulse. I had often ‘a little fever,’ or a little touch of other things—the playful paw-strokes of the wilderness, the preliminary trifling before the more serious onslaught which came in due course. Yes; I looked at them as you would on any human being, with a curiosity of their impulses, motives, capacities, weaknesses, when brought to the test of an inexorable physical necessity. Restraint! What possible restraint? Was it superstition, disgust, patience, fear—or some kind of primitive honour? No fear can stand up to hunger, no patience can wear it out, disgust simply does not exist where hunger is; and as to superstition, beliefs, and what you may call principles, they are less than chaff in a breeze. Don’t you know the devilry of lingering starvation, its exasperating torment, its black thoughts, its sombre and brooding ferocity? Well, I do. It takes a man all his inborn strength to fight hunger properly. It’s really easier to face bereavement, dishonour, and the perdition of one’s soul—than this kind of prolonged hunger. Sad, but true. And these chaps, too, had no earthly reason for any kind of scruple. Restraint! I would just as soon have expected restraint from a hyena prowling amongst the corpses of a battlefield. But there was the fact facing me—the fact dazzling, to be seen, like the foam on the depths of the sea, like a ripple on an unfathomable enigma, a mystery greater—when I thought of it—than the curious, inexplicable note of desperate grief in this savage clamour that had swept by us on the river-bank, behind the blind whiteness of the fog.$kitap$, 2755) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('heart-of-darkness', 'en', 4, $kitap$Part II (2)$kitap$, $kitap$“Two pilgrims were quarrelling in hurried whispers as to which bank. ‘Left.’ ‘no, no; how can you? Right, right, of course.’ ‘It is very serious,’ said the manager’s voice behind me; ‘I would be desolated if anything should happen to Mr. Kurtz before we came up.’ I looked at him, and had not the slightest doubt he was sincere. He was just the kind of man who would wish to preserve appearances. That was his restraint. But when he muttered something about going on at once, I did not even take the trouble to answer him. I knew, and he knew, that it was impossible. Were we to let go our hold of the bottom, we would be absolutely in the air—in space. We wouldn’t be able to tell where we were going to—whether up or down stream, or across—till we fetched against one bank or the other—and then we wouldn’t know at first which it was. Of course I made no move. I had no mind for a smash-up. You couldn’t imagine a more deadly place for a shipwreck. Whether we drowned at once or not, we were sure to perish speedily in one way or another. ‘I authorize you to take all the risks,’ he said, after a short silence. ‘I refuse to take any,’ I said shortly; which was just the answer he expected, though its tone might have surprised him. ‘Well, I must defer to your judgment. You are captain,’ he said with marked civility. I turned my shoulder to him in sign of my appreciation, and looked into the fog. How long would it last? It was the most hopeless lookout. The approach to this Kurtz grubbing for ivory in the wretched bush was beset by as many dangers as though he had been an enchanted princess sleeping in a fabulous castle. ‘Will they attack, do you think?’ asked the manager, in a confidential tone.

“I did not think they would attack, for several obvious reasons. The thick fog was one. If they left the bank in their canoes they would get lost in it, as we would be if we attempted to move. Still, I had also judged the jungle of both banks quite impenetrable—and yet eyes were in it, eyes that had seen us. The riverside bushes were certainly very thick; but the undergrowth behind was evidently penetrable. However, during the short lift I had seen no canoes anywhere in the reach—certainly not abreast of the steamer. But what made the idea of attack inconceivable to me was the nature of the noise—of the cries we had heard. They had not the fierce character boding immediate hostile intention. Unexpected, wild, and violent as they had been, they had given me an irresistible impression of sorrow. The glimpse of the steamboat had for some reason filled those savages with unrestrained grief. The danger, if any, I expounded, was from our proximity to a great human passion let loose. Even extreme grief may ultimately vent itself in violence—but more generally takes the form of apathy....

“You should have seen the pilgrims stare! They had no heart to grin, or even to revile me: but I believe they thought me gone mad—with fright, maybe. I delivered a regular lecture. My dear boys, it was no good bothering. Keep a lookout? Well, you may guess I watched the fog for the signs of lifting as a cat watches a mouse; but for anything else our eyes were of no more use to us than if we had been buried miles deep in a heap of cotton-wool. It felt like it, too—choking, warm, stifling. Besides, all I said, though it sounded extravagant, was absolutely true to fact. What we afterwards alluded to as an attack was really an attempt at repulse. The action was very far from being aggressive—it was not even defensive, in the usual sense: it was undertaken under the stress of desperation, and in its essence was purely protective.

“It developed itself, I should say, two hours after the fog lifted, and its commencement was at a spot, roughly speaking, about a mile and a half below Kurtz’s station. We had just floundered and flopped round a bend, when I saw an islet, a mere grassy hummock of bright green, in the middle of the stream. It was the only thing of the kind; but as we opened the reach more, I perceived it was the head of a long sand-bank, or rather of a chain of shallow patches stretching down the middle of the river. They were discoloured, just awash, and the whole lot was seen just under the water, exactly as a man’s backbone is seen running down the middle of his back under the skin. Now, as far as I did see, I could go to the right or to the left of this. I didn’t know either channel, of course. The banks looked pretty well alike, the depth appeared the same; but as I had been informed the station was on the west side, I naturally headed for the western passage.

“No sooner had we fairly entered it than I became aware it was much narrower than I had supposed. To the left of us there was the long uninterrupted shoal, and to the right a high, steep bank heavily overgrown with bushes. Above the bush the trees stood in serried ranks. The twigs overhung the current thickly, and from distance to distance a large limb of some tree projected rigidly over the stream. It was then well on in the afternoon, the face of the forest was gloomy, and a broad strip of shadow had already fallen on the water. In this shadow we steamed up—very slowly, as you may imagine. I sheered her well inshore—the water being deepest near the bank, as the sounding-pole informed me.

“One of my hungry and forbearing friends was sounding in the bows just below me. This steamboat was exactly like a decked scow. On the deck, there were two little teakwood houses, with doors and windows. The boiler was in the fore-end, and the machinery right astern. Over the whole there was a light roof, supported on stanchions. The funnel projected through that roof, and in front of the funnel a small cabin built of light planks served for a pilot-house. It contained a couch, two camp-stools, a loaded Martini-Henry leaning in one corner, a tiny table, and the steering-wheel. It had a wide door in front and a broad shutter at each side. All these were always thrown open, of course. I spent my days perched up there on the extreme fore-end of that roof, before the door. At night I slept, or tried to, on the couch. An athletic black belonging to some coast tribe and educated by my poor predecessor, was the helmsman. He sported a pair of brass earrings, wore a blue cloth wrapper from the waist to the ankles, and thought all the world of himself. He was the most unstable kind of fool I had ever seen. He steered with no end of a swagger while you were by; but if he lost sight of you, he became instantly the prey of an abject funk, and would let that cripple of a steamboat get the upper hand of him in a minute.

“I was looking down at the sounding-pole, and feeling much annoyed to see at each try a little more of it stick out of that river, when I saw my poleman give up on the business suddenly, and stretch himself flat on the deck, without even taking the trouble to haul his pole in. He kept hold on it though, and it trailed in the water. At the same time the fireman, whom I could also see below me, sat down abruptly before his furnace and ducked his head. I was amazed. Then I had to look at the river mighty quick, because there was a snag in the fairway. Sticks, little sticks, were flying about—thick: they were whizzing before my nose, dropping below me, striking behind me against my pilot-house. All this time the river, the shore, the woods, were very quiet—perfectly quiet. I could only hear the heavy splashing thump of the stern-wheel and the patter of these things. We cleared the snag clumsily. Arrows, by Jove! We were being shot at! I stepped in quickly to close the shutter on the landside. That fool-helmsman, his hands on the spokes, was lifting his knees high, stamping his feet, champing his mouth, like a reined-in horse. Confound him! And we were staggering within ten feet of the bank. I had to lean right out to swing the heavy shutter, and I saw a face amongst the leaves on the level with my own, looking at me very fierce and steady; and then suddenly, as though a veil had been removed from my eyes, I made out, deep in the tangled gloom, naked breasts, arms, legs, glaring eyes—the bush was swarming with human limbs in movement, glistening of bronze colour. The twigs shook, swayed, and rustled, the arrows flew out of them, and then the shutter came to. ‘Steer her straight,’ I said to the helmsman. He held his head rigid, face forward; but his eyes rolled, he kept on lifting and setting down his feet gently, his mouth foamed a little. ‘Keep quiet!’ I said in a fury. I might just as well have ordered a tree not to sway in the wind. I darted out. Below me there was a great scuffle of feet on the iron deck; confused exclamations; a voice screamed, ‘Can you turn back?’ I caught sight of a V-shaped ripple on the water ahead. What? Another snag! A fusillade burst out under my feet. The pilgrims had opened with their Winchesters, and were simply squirting lead into that bush. A deuce of a lot of smoke came up and drove slowly forward. I swore at it. Now I couldn’t see the ripple or the snag either. I stood in the doorway, peering, and the arrows came in swarms. They might have been poisoned, but they looked as though they wouldn’t kill a cat. The bush began to howl. Our wood-cutters raised a warlike whoop; the report of a rifle just at my back deafened me. I glanced over my shoulder, and the pilot-house was yet full of noise and smoke when I made a dash at the wheel. The fool-nigger had dropped everything, to throw the shutter open and let off that Martini-Henry. He stood before the wide opening, glaring, and I yelled at him to come back, while I straightened the sudden twist out of that steamboat. There was no room to turn even if I had wanted to, the snag was somewhere very near ahead in that confounded smoke, there was no time to lose, so I just crowded her into the bank—right into the bank, where I knew the water was deep.

“We tore slowly along the overhanging bushes in a whirl of broken twigs and flying leaves. The fusillade below stopped short, as I had foreseen it would when the squirts got empty. I threw my head back to a glinting whizz that traversed the pilot-house, in at one shutter-hole and out at the other. Looking past that mad helmsman, who was shaking the empty rifle and yelling at the shore, I saw vague forms of men running bent double, leaping, gliding, distinct, incomplete, evanescent. Something big appeared in the air before the shutter, the rifle went overboard, and the man stepped back swiftly, looked at me over his shoulder in an extraordinary, profound, familiar manner, and fell upon my feet. The side of his head hit the wheel twice, and the end of what appeared a long cane clattered round and knocked over a little camp-stool. It looked as though after wrenching that thing from somebody ashore he had lost his balance in the effort. The thin smoke had blown away, we were clear of the snag, and looking ahead I could see that in another hundred yards or so I would be free to sheer off, away from the bank; but my feet felt so very warm and wet that I had to look down. The man had rolled on his back and stared straight up at me; both his hands clutched that cane. It was the shaft of a spear that, either thrown or lunged through the opening, had caught him in the side, just below the ribs; the blade had gone in out of sight, after making a frightful gash; my shoes were full; a pool of blood lay very still, gleaming dark-red under the wheel; his eyes shone with an amazing lustre. The fusillade burst out again. He looked at me anxiously, gripping the spear like something precious, with an air of being afraid I would try to take it away from him. I had to make an effort to free my eyes from his gaze and attend to the steering. With one hand I felt above my head for the line of the steam whistle, and jerked out screech after screech hurriedly. The tumult of angry and warlike yells was checked instantly, and then from the depths of the woods went out such a tremulous and prolonged wail of mournful fear and utter despair as may be imagined to follow the flight of the last hope from the earth. There was a great commotion in the bush; the shower of arrows stopped, a few dropping shots rang out sharply—then silence, in which the languid beat of the stern-wheel came plainly to my ears. I put the helm hard a-starboard at the moment when the pilgrim in pink pyjamas, very hot and agitated, appeared in the doorway. ‘The manager sends me—’ he began in an official tone, and stopped short. ‘Good God!’ he said, glaring at the wounded man.

“We two whites stood over him, and his lustrous and inquiring glance enveloped us both. I declare it looked as though he would presently put to us some questions in an understandable language; but he died without uttering a sound, without moving a limb, without twitching a muscle. Only in the very last moment, as though in response to some sign we could not see, to some whisper we could not hear, he frowned heavily, and that frown gave to his black death-mask an inconceivably sombre, brooding, and menacing expression. The lustre of inquiring glance faded swiftly into vacant glassiness. ‘Can you steer?’ I asked the agent eagerly. He looked very dubious; but I made a grab at his arm, and he understood at once I meant him to steer whether or no. To tell you the truth, I was morbidly anxious to change my shoes and socks. ‘He is dead,’ murmured the fellow, immensely impressed. ‘No doubt about it,’ said I, tugging like mad at the shoe-laces. ‘And by the way, I suppose Mr. Kurtz is dead as well by this time.’

“For the moment that was the dominant thought. There was a sense of extreme disappointment, as though I had found out I had been striving after something altogether without a substance. I couldn’t have been more disgusted if I had travelled all this way for the sole purpose of talking with Mr. Kurtz. Talking with... I flung one shoe overboard, and became aware that that was exactly what I had been looking forward to—a talk with Kurtz. I made the strange discovery that I had never imagined him as doing, you know, but as discoursing. I didn’t say to myself, ‘Now I will never see him,’ or ‘Now I will never shake him by the hand,’ but, ‘Now I will never hear him.’ The man presented himself as a voice. Not of course that I did not connect him with some sort of action. Hadn’t I been told in all the tones of jealousy and admiration that he had collected, bartered, swindled, or stolen more ivory than all the other agents together? That was not the point. The point was in his being a gifted creature, and that of all his gifts the one that stood out preeminently, that carried with it a sense of real presence, was his ability to talk, his words—the gift of expression, the bewildering, the illuminating, the most exalted and the most contemptible, the pulsating stream of light, or the deceitful flow from the heart of an impenetrable darkness.

“The other shoe went flying unto the devil-god of that river. I thought, ‘By Jove! it’s all over. We are too late; he has vanished—the gift has vanished, by means of some spear, arrow, or club. I will never hear that chap speak after all’—and my sorrow had a startling extravagance of emotion, even such as I had noticed in the howling sorrow of these savages in the bush. I couldn’t have felt more of lonely desolation somehow, had I been robbed of a belief or had missed my destiny in life.... Why do you sigh in this beastly way, somebody? Absurd? Well, absurd. Good Lord! mustn’t a man ever—Here, give me some tobacco.”...

There was a pause of profound stillness, then a match flared, and Marlow’s lean face appeared, worn, hollow, with downward folds and dropped eyelids, with an aspect of concentrated attention; and as he took vigorous draws at his pipe, it seemed to retreat and advance out of the night in the regular flicker of tiny flame. The match went out.

“Absurd!” he cried. “This is the worst of trying to tell.... Here you all are, each moored with two good addresses, like a hulk with two anchors, a butcher round one corner, a policeman round another, excellent appetites, and temperature normal—you hear—normal from year’s end to year’s end. And you say, Absurd! Absurd be—exploded! Absurd! My dear boys, what can you expect from a man who out of sheer nervousness had just flung overboard a pair of new shoes! Now I think of it, it is amazing I did not shed tears. I am, upon the whole, proud of my fortitude. I was cut to the quick at the idea of having lost the inestimable privilege of listening to the gifted Kurtz. Of course I was wrong. The privilege was waiting for me. Oh, yes, I heard more than enough. And I was right, too. A voice. He was very little more than a voice. And I heard—him—it—this voice—other voices—all of them were so little more than voices—and the memory of that time itself lingers around me, impalpable, like a dying vibration of one immense jabber, silly, atrocious, sordid, savage, or simply mean, without any kind of sense. Voices, voices—even the girl herself—now—”

He was silent for a long time.

“I laid the ghost of his gifts at last with a lie,” he began, suddenly. “Girl! What? Did I mention a girl? Oh, she is out of it—completely. They—the women, I mean—are out of it—should be out of it. We must help them to stay in that beautiful world of their own, lest ours gets worse. Oh, she had to be out of it. You should have heard the disinterred body of Mr. Kurtz saying, ‘My Intended.’ You would have perceived directly then how completely she was out of it. And the lofty frontal bone of Mr. Kurtz! They say the hair goes on growing sometimes, but this—ah—specimen, was impressively bald. The wilderness had patted him on the head, and, behold, it was like a ball—an ivory ball; it had caressed him, and—lo!—he had withered; it had taken him, loved him, embraced him, got into his veins, consumed his flesh, and sealed his soul to its own by the inconceivable ceremonies of some devilish initiation. He was its spoiled and pampered favourite. Ivory? I should think so. Heaps of it, stacks of it. The old mud shanty was bursting with it. You would think there was not a single tusk left either above or below the ground in the whole country. ‘Mostly fossil,’ the manager had remarked, disparagingly. It was no more fossil than I am; but they call it fossil when it is dug up. It appears these niggers do bury the tusks sometimes—but evidently they couldn’t bury this parcel deep enough to save the gifted Mr. Kurtz from his fate. We filled the steamboat with it, and had to pile a lot on the deck. Thus he could see and enjoy as long as he could see, because the appreciation of this favour had remained with him to the last. You should have heard him say, ‘My ivory.’ Oh, yes, I heard him. ‘My Intended, my ivory, my station, my river, my—’ everything belonged to him. It made me hold my breath in expectation of hearing the wilderness burst into a prodigious peal of laughter that would shake the fixed stars in their places. Everything belonged to him—but that was a trifle. The thing was to know what he belonged to, how many powers of darkness claimed him for their own. That was the reflection that made you creepy all over. It was impossible—it was not good for one either—trying to imagine. He had taken a high seat amongst the devils of the land—I mean literally. You can’t understand. How could you?—with solid pavement under your feet, surrounded by kind neighbours ready to cheer you or to fall on you, stepping delicately between the butcher and the policeman, in the holy terror of scandal and gallows and lunatic asylums—how can you imagine what particular region of the first ages a man’s untrammelled feet may take him into by the way of solitude—utter solitude without a policeman—by the way of silence—utter silence, where no warning voice of a kind neighbour can be heard whispering of public opinion? These little things make all the great difference. When they are gone you must fall back upon your own innate strength, upon your own capacity for faithfulness. Of course you may be too much of a fool to go wrong—too dull even to know you are being assaulted by the powers of darkness. I take it, no fool ever made a bargain for his soul with the devil; the fool is too much of a fool, or the devil too much of a devil—I don’t know which. Or you may be such a thunderingly exalted creature as to be altogether deaf and blind to anything but heavenly sights and sounds. Then the earth for you is only a standing place—and whether to be like this is your loss or your gain I won’t pretend to say. But most of us are neither one nor the other. The earth for us is a place to live in, where we must put up with sights, with sounds, with smells, too, by Jove!—breathe dead hippo, so to speak, and not be contaminated. And there, don’t you see? Your strength comes in, the faith in your ability for the digging of unostentatious holes to bury the stuff in—your power of devotion, not to yourself, but to an obscure, back-breaking business. And that’s difficult enough. Mind, I am not trying to excuse or even explain—I am trying to account to myself for—for—Mr. Kurtz—for the shade of Mr. Kurtz. This initiated wraith from the back of Nowhere honoured me with its amazing confidence before it vanished altogether. This was because it could speak English to me. The original Kurtz had been educated partly in England, and—as he was good enough to say himself—his sympathies were in the right place. His mother was half-English, his father was half-French. All Europe contributed to the making of Kurtz; and by and by I learned that, most appropriately, the International Society for the Suppression of Savage Customs had intrusted him with the making of a report, for its future guidance. And he had written it, too. I’ve seen it. I’ve read it. It was eloquent, vibrating with eloquence, but too high-strung, I think. Seventeen pages of close writing he had found time for! But this must have been before his—let us say—nerves, went wrong, and caused him to preside at certain midnight dances ending with unspeakable rites, which—as far as I reluctantly gathered from what I heard at various times—were offered up to him—do you understand?—to Mr. Kurtz himself. But it was a beautiful piece of writing. The opening paragraph, however, in the light of later information, strikes me now as ominous. He began with the argument that we whites, from the point of development we had arrived at, ‘must necessarily appear to them [savages] in the nature of supernatural beings—we approach them with the might of a deity,’ and so on, and so on. ‘By the simple exercise of our will we can exert a power for good practically unbounded,’ etc., etc. From that point he soared and took me with him. The peroration was magnificent, though difficult to remember, you know. It gave me the notion of an exotic Immensity ruled by an august Benevolence. It made me tingle with enthusiasm. This was the unbounded power of eloquence—of words—of burning noble words. There were no practical hints to interrupt the magic current of phrases, unless a kind of note at the foot of the last page, scrawled evidently much later, in an unsteady hand, may be regarded as the exposition of a method. It was very simple, and at the end of that moving appeal to every altruistic sentiment it blazed at you, luminous and terrifying, like a flash of lightning in a serene sky: ‘Exterminate all the brutes!’ The curious part was that he had apparently forgotten all about that valuable postscriptum, because, later on, when he in a sense came to himself, he repeatedly entreated me to take good care of ‘my pamphlet’ (he called it), as it was sure to have in the future a good influence upon his career. I had full information about all these things, and, besides, as it turned out, I was to have the care of his memory. I’ve done enough for it to give me the indisputable right to lay it, if I choose, for an everlasting rest in the dust-bin of progress, amongst all the sweepings and, figuratively speaking, all the dead cats of civilization. But then, you see, I can’t choose. He won’t be forgotten. Whatever he was, he was not common. He had the power to charm or frighten rudimentary souls into an aggravated witch-dance in his honour; he could also fill the small souls of the pilgrims with bitter misgivings: he had one devoted friend at least, and he had conquered one soul in the world that was neither rudimentary nor tainted with self-seeking. No; I can’t forget him, though I am not prepared to affirm the fellow was exactly worth the life we lost in getting to him. I missed my late helmsman awfully—I missed him even while his body was still lying in the pilot-house. Perhaps you will think it passing strange this regret for a savage who was no more account than a grain of sand in a black Sahara. Well, don’t you see, he had done something, he had steered; for months I had him at my back—a help—an instrument. It was a kind of partnership. He steered for me—I had to look after him, I worried about his deficiencies, and thus a subtle bond had been created, of which I only became aware when it was suddenly broken. And the intimate profundity of that look he gave me when he received his hurt remains to this day in my memory—like a claim of distant kinship affirmed in a supreme moment.

“Poor fool! If he had only left that shutter alone. He had no restraint, no restraint—just like Kurtz—a tree swayed by the wind. As soon as I had put on a dry pair of slippers, I dragged him out, after first jerking the spear out of his side, which operation I confess I performed with my eyes shut tight. His heels leaped together over the little doorstep; his shoulders were pressed to my breast; I hugged him from behind desperately. Oh! he was heavy, heavy; heavier than any man on earth, I should imagine. Then without more ado I tipped him overboard. The current snatched him as though he had been a wisp of grass, and I saw the body roll over twice before I lost sight of it for ever. All the pilgrims and the manager were then congregated on the awning-deck about the pilot-house, chattering at each other like a flock of excited magpies, and there was a scandalized murmur at my heartless promptitude. What they wanted to keep that body hanging about for I can’t guess. Embalm it, maybe. But I had also heard another, and a very ominous, murmur on the deck below. My friends the wood-cutters were likewise scandalized, and with a better show of reason—though I admit that the reason itself was quite inadmissible. Oh, quite! I had made up my mind that if my late helmsman was to be eaten, the fishes alone should have him. He had been a very second-rate helmsman while alive, but now he was dead he might have become a first-class temptation, and possibly cause some startling trouble. Besides, I was anxious to take the wheel, the man in pink pyjamas showing himself a hopeless duffer at the business.

“This I did directly the simple funeral was over. We were going half-speed, keeping right in the middle of the stream, and I listened to the talk about me. They had given up Kurtz, they had given up the station; Kurtz was dead, and the station had been burnt—and so on—and so on. The red-haired pilgrim was beside himself with the thought that at least this poor Kurtz had been properly avenged. ‘Say! We must have made a glorious slaughter of them in the bush. Eh? What do you think? Say?’ He positively danced, the bloodthirsty little gingery beggar. And he had nearly fainted when he saw the wounded man! I could not help saying, ‘You made a glorious lot of smoke, anyhow.’ I had seen, from the way the tops of the bushes rustled and flew, that almost all the shots had gone too high. You can’t hit anything unless you take aim and fire from the shoulder; but these chaps fired from the hip with their eyes shut. The retreat, I maintained—and I was right—was caused by the screeching of the steam whistle. Upon this they forgot Kurtz, and began to howl at me with indignant protests.

“The manager stood by the wheel murmuring confidentially about the necessity of getting well away down the river before dark at all events, when I saw in the distance a clearing on the riverside and the outlines of some sort of building. ‘What’s this?’ I asked. He clapped his hands in wonder. ‘The station!’ he cried. I edged in at once, still going half-speed.

“Through my glasses I saw the slope of a hill interspersed with rare trees and perfectly free from undergrowth. A long decaying building on the summit was half buried in the high grass; the large holes in the peaked roof gaped black from afar; the jungle and the woods made a background. There was no enclosure or fence of any kind; but there had been one apparently, for near the house half-a-dozen slim posts remained in a row, roughly trimmed, and with their upper ends ornamented with round carved balls. The rails, or whatever there had been between, had disappeared. Of course the forest surrounded all that. The river-bank was clear, and on the waterside I saw a white man under a hat like a cart-wheel beckoning persistently with his whole arm. Examining the edge of the forest above and below, I was almost certain I could see movements—human forms gliding here and there. I steamed past prudently, then stopped the engines and let her drift down. The man on the shore began to shout, urging us to land. ‘We have been attacked,’ screamed the manager. ‘I know—I know. It’s all right,’ yelled back the other, as cheerful as you please. ‘Come along. It’s all right. I am glad.’

“His aspect reminded me of something I had seen—something funny I had seen somewhere. As I manoeuvred to get alongside, I was asking myself, ‘What does this fellow look like?’ Suddenly I got it. He looked like a harlequin. His clothes had been made of some stuff that was brown holland probably, but it was covered with patches all over, with bright patches, blue, red, and yellow—patches on the back, patches on the front, patches on elbows, on knees; coloured binding around his jacket, scarlet edging at the bottom of his trousers; and the sunshine made him look extremely gay and wonderfully neat withal, because you could see how beautifully all this patching had been done. A beardless, boyish face, very fair, no features to speak of, nose peeling, little blue eyes, smiles and frowns chasing each other over that open countenance like sunshine and shadow on a wind-swept plain. ‘Look out, captain!’ he cried; ‘there’s a snag lodged in here last night.’ What! Another snag? I confess I swore shamefully. I had nearly holed my cripple, to finish off that charming trip. The harlequin on the bank turned his little pug-nose up to me. ‘You English?’ he asked, all smiles. ‘Are you?’ I shouted from the wheel. The smiles vanished, and he shook his head as if sorry for my disappointment. Then he brightened up. ‘Never mind!’ he cried encouragingly. ‘Are we in time?’ I asked. ‘He is up there,’ he replied, with a toss of the head up the hill, and becoming gloomy all of a sudden. His face was like the autumn sky, overcast one moment and bright the next.

“When the manager, escorted by the pilgrims, all of them armed to the teeth, had gone to the house this chap came on board. ‘I say, I don’t like this. These natives are in the bush,’ I said. He assured me earnestly it was all right. ‘They are simple people,’ he added; ‘well, I am glad you came. It took me all my time to keep them off.’ ‘But you said it was all right,’ I cried. ‘Oh, they meant no harm,’ he said; and as I stared he corrected himself, ‘Not exactly.’ Then vivaciously, ‘My faith, your pilot-house wants a clean-up!’ In the next breath he advised me to keep enough steam on the boiler to blow the whistle in case of any trouble. ‘One good screech will do more for you than all your rifles. They are simple people,’ he repeated. He rattled away at such a rate he quite overwhelmed me. He seemed to be trying to make up for lots of silence, and actually hinted, laughing, that such was the case. ‘Don’t you talk with Mr. Kurtz?’ I said. ‘You don’t talk with that man—you listen to him,’ he exclaimed with severe exaltation. ‘But now—’ He waved his arm, and in the twinkling of an eye was in the uttermost depths of despondency. In a moment he came up again with a jump, possessed himself of both my hands, shook them continuously, while he gabbled: ‘Brother sailor... honour... pleasure... delight... introduce myself... Russian... son of an arch-priest... Government of Tambov... What? Tobacco! English tobacco; the excellent English tobacco! Now, that’s brotherly. Smoke? Where’s a sailor that does not smoke?”

“The pipe soothed him, and gradually I made out he had run away from school, had gone to sea in a Russian ship; ran away again; served some time in English ships; was now reconciled with the arch-priest. He made a point of that. ‘But when one is young one must see things, gather experience, ideas; enlarge the mind.’ ‘Here!’ I interrupted. ‘You can never tell! Here I met Mr. Kurtz,’ he said, youthfully solemn and reproachful. I held my tongue after that. It appears he had persuaded a Dutch trading-house on the coast to fit him out with stores and goods, and had started for the interior with a light heart and no more idea of what would happen to him than a baby. He had been wandering about that river for nearly two years alone, cut off from everybody and everything. ‘I am not so young as I look. I am twenty-five,’ he said. ‘At first old Van Shuyten would tell me to go to the devil,’ he narrated with keen enjoyment; ‘but I stuck to him, and talked and talked, till at last he got afraid I would talk the hind-leg off his favourite dog, so he gave me some cheap things and a few guns, and told me he hoped he would never see my face again. Good old Dutchman, Van Shuyten. I’ve sent him one small lot of ivory a year ago, so that he can’t call me a little thief when I get back. I hope he got it. And for the rest I don’t care. I had some wood stacked for you. That was my old house. Did you see?’

“I gave him Towson’s book. He made as though he would kiss me, but restrained himself. ‘The only book I had left, and I thought I had lost it,’ he said, looking at it ecstatically. ‘So many accidents happen to a man going about alone, you know. Canoes get upset sometimes—and sometimes you’ve got to clear out so quick when the people get angry.’ He thumbed the pages. ‘You made notes in Russian?’ I asked. He nodded. ‘I thought they were written in cipher,’ I said. He laughed, then became serious. ‘I had lots of trouble to keep these people off,’ he said. ‘Did they want to kill you?’ I asked. ‘Oh, no!’ he cried, and checked himself. ‘Why did they attack us?’ I pursued. He hesitated, then said shamefacedly, ‘They don’t want him to go.’ ‘Don’t they?’ I said curiously. He nodded a nod full of mystery and wisdom. ‘I tell you,’ he cried, ‘this man has enlarged my mind.’ He opened his arms wide, staring at me with his little blue eyes that were perfectly round.”$kitap$, 3053) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
