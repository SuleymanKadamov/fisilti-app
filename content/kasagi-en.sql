-- Ömer Seyfettin — Kaşağı ve Diğer Hikâyeler: İngilizce, Özbekçe, Arapça, İspanyolca çeviriler
-- Tekrar çalıştırılabilir. Önce Türkçe dosyası (kasagi-ve-diger-hikayeler.sql) çalıştırılmış olmalı.
begin;
insert into public.editions (book_id, lang, title) values ('kasagi-ve-diger-hikayeler', 'en', $kitap$The Curry Comb and Other Stories$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'kasagi-ve-diger-hikayeler' and lang = 'en' and idx >= 16;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 0, $kitap$The Curry Comb$kitap$, $kitap$While we played in the stable yard, we could hear the mournful murmur of the stream hidden below beneath the silver willows. Our house seemed lost behind the great chestnut trees of the inner fence. Since my mother had gone to Istanbul, my brother Hasan, a year younger than me, and I never left Dadaruh's side. He was my father's groom, an old man. Early in the morning we would run to the stable. What we loved most were the horses. Taking them to the water with Dadaruh, riding on their bare backs — what an endless delight it was! Hasan was afraid and could not ride alone. Dadaruh would sit him in front of himself. Putting barley in the nosebags, filling the mangers with hay, clearing away the dung pleased us more than any fun game. And the grooming... That was the best of all. The moment Dadaruh took the curry comb in his hand and set to work, just like... tick... tick... tick... just like a clock... I couldn't keep still:

"I'll do it too!" I would insist.

Then Dadaruh would set me on Tosun's back, put the curry comb in my hand,

"Go on, do it!" he'd say.

I would rub this iron tool over the animal, but I could never make that harmonious ticking.

"Is he swishing his tail?"

"He is."

"Where, let me see?.."

I would lean over, stretch out. But from the horse's rump I could not see the tail.

Every morning, as soon as I came into the stable,

"Dadaruh, I'm going to do the grooming," I would say.

"You can't."

"Why?"

"Because you're still little..."

"I will."

"Grow up first."

"When?"

"When you're as tall as a horse."

"....."

Of all the work with horses and the stable, grooming was the only thing I couldn't manage. I didn't even reach the horse's belly. And yet it was the most delightful, the most fun thing of all. It was as if the regular ticking of the curry comb pleased Tosun; he would lay back his ears and swish his tail like a huge tassel. Just as the grooming was about to end he would grow restless, and then Dadaruh would slap his rump with a "Hoyt.." and begin grooming the other horses. One day I was left all alone. Hasan and Dadaruh had gone down to the stream. A craving to groom awoke in me. I looked for the curry comb but couldn't find it. In the corner of the stable Dadaruh had a small windowless room. I went in. I searched the shelves. I looked among the saddles and such. Nothing, nothing! Under the bed stood a chest of green wood. I opened it. I nearly cried out with joy. The nickel-silver curry comb that had come among the presents my mother sent from Istanbul a week before was gleaming brightly. I snatched it at once. I ran to Tosun. I wanted to rub it on his belly. He wouldn't stand still.

"I suppose it hurts?" I said.

I looked at the teeth of this beautiful curry comb that shone like silver. They were very sharp, very pointed. To blunt them a little I began rubbing them on the stones of the wall. When the teeth were spoiled I tried again. Still none of the horses would stand still. I grew angry. It was as if I wanted to take my rage out on the curry comb. I ran to the fountain ten steps away. I laid the curry comb on the stone of the trough. Finding the heaviest stone I could lift from the ground, I began to bring it down on it again and again. This beautiful curry comb that had come from Istanbul, which Dadaruh perhaps could not bear to use, I crushed and smashed to pieces. Then I threw it into the trough.
Every morning, on his way out, my father would stop once at the stable and look around. That day I was again alone in the stable. Hasan had stayed home with our maid Pervin. As my father looked at the fountain, he saw the broken curry comb in the trough; he shouted at Dadaruh:

"Come here!"

I could hardly breathe; I don't know why, I was terribly frightened. Dadaruh was bewildered; when the broken curry comb was brought out, my father asked who had done it. Dadaruh:

"I don't know," he said.

My father's eyes turned to me, and before he could ask anything:

"Hasan," I said.

"Hasan?"

"Yes, yesterday while Dadaruh was asleep he went into the room. He took it from the chest. Then he smashed it on the stone of the trough."

"Why didn't you tell Dadaruh?"

"He was asleep."

"Call him here, let me see."

"....."

I went through the gate in the fence. I ran down the shady road toward the house. I called Hasan. The poor boy knew nothing. He came running after me. My father was very stern. One look from him was enough to terrify us. He said to Hasan:
"If you lie, I'll beat you!"
"I won't."
"Very well, why did you break this curry comb?"
Hasan stared in bewilderment at the tool in Dadaruh's hand! Then, shaking his fair-haired head:
"I didn't break it," he said.
"Don't lie, I tell you."
"I didn't break it."
Again my father:
"Tell the truth, I won't be angry. Lying is very wicked," he said.
Hasan stubbornly kept denying it. My father flew into a rage. He went at him and slapped his face, crying "Shameless liar!"
"Take him to the house; don't you ever bring him here again. Let him sit with Pervin all the time!" he shouted.
Dadaruh took my weeping brother in his arms. He walked toward the gate in the fence. From then on I always played alone in the stable. Hasan was a prisoner in the house. Even after my mother came back he was not forgiven. Whenever he had the chance, my father would say "That liar." Whenever Hasan remembered the slap he had been given he would start to cry and could hardly stop. My poor dear mother never imagined I could have told a lie against him. "That fool Dadaruh, didn't he let the horses trample it?" she would say.

The next year, in summer, my mother went to Istanbul again. We were left alone. The stable was still forbidden to Hasan. At night in bed he would ask me what the horses were doing, whether the foals had grown. One day he suddenly fell ill. A horse was sent to the town. The doctor came. "Croup," he said. The village women from the farm swarmed into the house. They were bringing birds, slaughtering them and wrapping them around my brother's neck. My father never left the bedside.
Dadaruh was very quiet. Pervin was sobbing her heart out.

"Why are you crying?" I asked.

"Your brother is ill."

"He'll get better."

"He won't get better."

"Then what will happen?"

"Your brother is going to die!" she said.

"Is he going to die?"

I began to cry too. Since he fell ill I had been sleeping beside Pervin. That night I couldn't sleep at all. The moment I dozed off, Hasan's image came before my eyes, weeping in front of me: "Slanderer! Slanderer!"
I woke Pervin.

"I'm going to Hasan," I said.

"Why?"

"I'm going to tell my father something."

"What are you going to tell him?"

"That I was the one who broke the curry comb, that's what I'll tell him."

"Which curry comb?"

"Last year's. You know, when my father was angry with Hasan..."

I couldn't finish my words. I was choking with deep sobs. Weeping, I told Pervin everything. If I told my father now, Hasan would hear too, and perhaps he would forgive me.

"You'll tell him tomorrow," she said.

"No, I'll go now."

"Your father is asleep now; tell him tomorrow morning. Hasan is asleep too. You'll kiss him, you'll cry, he'll forgive you."

"All right!"

"Now go to sleep!"

"....."

Again I could not close my eyes until morning. As the day was just breaking, I woke Pervin. I got up. I was hurrying to empty out the remorse, that poison inside me. Alas, my poor innocent brother had died that night. In the hall we saw the farm imam and Dadaruh weeping. They were waiting for my father to come out.$kitap$, 562) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 1, $kitap$The Pink Pearl Kaftan$kitap$, $kitap$The cool, great-domed Divan was calmer, shadier today. The blue, violet, squirrel-grey spring light filtering through the windows gathered and deepened in the green depths of its tiles. The weary viziers kneeling on high silk cushions stared at the colorful patterns of the carpet before them, and the dim eyes of the old grand vizier, holding his long white beard in his thin hand, sank into points that did not exist, as if thinking of things very far away, very dark.

"We need a brave man, pashas..." he said. "We did not let the envoy he sent us, drowned in gold thread, gold and diamonds, kiss our padishah's hand; we only allowed him to kiss his knee. No doubt he will try to repay us in kind."

"No doubt."

"No doubt at all."

"Certainly..."

The grand vizier, seeing that the viziers of the Dome were wholly of his opinion, spoke his thought more plainly:

"Then the man who goes as our envoy must be very brave! A man who does not fear death. Who stands up to any act that would touch the honor of the state. Who does not bow, for fear of death, to the insults he may meet..."

"Yes!"

"Indeed, indeed."

"Very true..."

The grand vizier rested on his knee the hand that had been stroking his beard. He sat up. He raised his head. He looked one by one at the viziers, whose bright plumes quivered:

"Come then... Find a brave man," he said. "Among the clerks, the palace school, the Divan, I can think of no one so fearless. You think too."

"..... I'm at a loss..."

"....."

"....."

"....."

The Divan, the quiet little brain of the mighty state of a pious, peace-loving, calm padishah, began to think.

This envoy was to be sent to Ismail the Safavid, who seven years later would pay at a single stroke for all his pride, all his crimes, under the terrible slap of fate named "Yavuz"! Bayezid the Saint, who had spent his years as a prince with books rather than riding, playing javelin or handling weapons, was of an exceedingly gentle nature. He loved only poetry, wisdom and mysticism; he hated war and strife. The viziers believed their greatest duty was not to disturb the peace of their beloved padishah. Even so, the fighting on the frontiers never ceased. Campaigns to Bosnia, Wallachia, Karaman, Belgrade, Transylvania, Croatia and Venice followed one another; Modon, Koron, Zonchio and Santa Maura were conquered. It was as if the will and genius of the Conqueror of Istanbul did not die out even in the time of his ascetic successor — who, as soon as he came to the throne, had his father's statue broken because "its shadow falls on the ground," hoping to earn merit by it — but lived on like an unquenchable flame, an eternal spirit. The more peace was sought, the more troubles piled up. And the East above all... It writhed in blood, in fire, in tyranny. On the ruins of the fallen, extinguished Akkoyunlu dynasty, Shah Ismail had founded a vagabond realm. This rabid Shah, who left no tree standing wherever he passed, seized by a mad pride because he had avenged his father and grandfather Cüneyd, lashed out right and left with unheard-of savagery. This cruel Shah, who at a feast to which he had invited even those who had sought refuge with him threw them as if they were food into great boiling cauldrons and made a cold dish of them, who drank wine from the skull of the Uzbek ruler he had defeated, was truly a tyrant without equal in the world. The cultured, calm, good-natured, devout viziers of Bayezid's Divan could not bear even to remember his savageries. One day this tyrant would surely violate our frontier too and try to seize the eastern provinces. Everyone knew it. Last year he had asked Alaüddevle, the ruler of Dulkadir, for his daughter in marriage. Alaüddevle did not give her. Ismail, enraged by the insult of this refusal, crossed the padishah's land for revenge. He entered the defenseless lands of Dulkadir and took the fortresses of Diyarbekir and Harput. Alaüddevle's son and two grandsons, who had fled to a steep mountain, fell captive into his hands. Shah Ismail had these poor wretches roasted over the fire like kebab. He ate their flesh like lamb. Such savagery was unheard of even in the East. The padishah, who wanted no war, did nothing but send an army to Ankara under the command of Yahya Pasha. This Shah was as cunning as he was cruel. He apologized for crossing Ottoman land and sent envoy after envoy. Prince Yavuz, then governor of Trabzon, unable to be patient like his father, had crossed the Tabriz frontier, plundered everything as far as Bayburt and Erzincan, and had even taken the Shah's brother Ibrahim captive. Ismail's envoy was now complaining about this attack too, repeating that their last raid on Ottoman land had been aimed not at the padishah's state but solely at Alaüddevle. And so in the Divan no suitable envoy could be found to send to this cunning, cruel, ruthless upstart; for this vagabond, who held himself equal to the Ottoman sultan and had even set up as a world-conqueror over the whole East, would surely commit many outrages against the man who represented the state before him; and whoever answered his outrages he would perhaps impale, flay, kill with some unimaginably crude savagery. The red-plumed turban on the grand vizier's right, which until now had sat motionless as a tombstone, stirred. It turned slowly to the left:

"I know a man just right for this embassy," it said. "His father was my comrade, but he does not accept state office."

"Who?"

"Muhsin Çelebi."

The grand vizier did not know this man. He asked:

"Does he live here?"

"Yes."

"What does he do?"

"He is rather rich. He spends his time reading. You wouldn't know him, sir. He never keeps company with the great. He wants no advancement."

"Why?"

"I don't know, but perhaps because 'it does not last.'"

"Strange..."

"But he is very brave. He never strays from what is right. He does not shrink from death. He has fought in holy war many times. His face bears sword scars."

"Couldn't he be our envoy?"

"I don't know."

"If we could see him once..."

"I don't know whether he would come if you summoned him."

"How could he not come?"

"He just wouldn't... He owes the world nothing. In his eyes the Shah and the beggar are one."

"Doesn't he love his state?"

"I believe he does."

"Then we will call him not for ourselves but to serve his state."

"Try it, sir."

That evening the grand vizier sent his steward to Muhsin Çelebi's house in Üsküdar. He wrote that he wished to speak with him about a matter concerning the state and the nation, and that he should come tomorrow without fail and without hesitation.

After the morning prayer, as the grand vizier was reading the papers his secretary had left, in a small, dim room with heavy curtains of Indian cloth in the men's quarters of his palace, they announced that Muhsin Çelebi had arrived.

"Bring him here," he said.

Before two minutes had passed, a big, strapping, cheerful man with a sweeping moustache came in through the mother-of-pearl-inlaid walnut door of the room. His large eyes shone beneath thin black brows. The weapon belt at his waist was empty. The grand vizier, used to the bowing and prostration of all his servants, waited for a moment for the man to throw himself at the hem of his robe. The tassel on the heavy gold fringe of the purple-cloth sofa he sat on, which was always kissed, hung there bewildered like a small hollow golden head. The grand vizier could find nothing to say. For the first time in his life he was seeing a man like this, chest thrust forward, head held high. Even the viziers of the Dome stood bent double in his presence. Muhsin Çelebi asked in a perfectly natural voice:

"You sent for me; what would you tell me, sir?"

"Well..."

"Please, sir."

"Please, my son, sit down here..."

Muhsin Çelebi, without hesitation, without embarrassment, without cringing, sat down with a perfectly natural movement on the cushion shown to him. The grand vizier, still looking at the curled papers in his hands, was saying to himself: "What sort of man is this? Is he mad?" And yet... No. This çelebi was a very intelligent man! He had wealth enough not to need anyone, worthy or unworthy. He worked the large dairy and the large farm behind the Çamlıca forest, lived honorably and bowed to no one. He looked after the poor, the weak, the strangers; his table never lacked guests. He was devout, but not a fanatic. He was one of those who felt in their hearts the love of faith, nation and padishah. He understood the greatness and sacredness of his state. His sole ideal was: "Not to bow before anyone but God, not to be the servant of a servant"... His learning and accomplishment were known to all. Ibn Kemal, speaking of him, would say, "He could teach me!" He was a poet. But he had never yet written a single ode of praise in his life. He didn't even read such panegyrics... He was past forty. He had not yet turned onto any of the roads of fortune that opened before him. He knew that at the end of these radiant, paradise-like roads, paved with gold and flowered with enamel, there always stood "the prayer niche of a filthy hem." Humanity, in his eyes, was very high, very great. Man was God's vicegerent on earth. God had wished to give man His own character. Man was above every created thing. Fawning well suited the dog that licks its master's shoes, wagging its tail; but for a man... Muhsin Çelebi loathed the clownish climbers who swallowed every humiliation to crawl bent double up the hills of fortune, the slaves without self-respect, the filthy captives crawling on the ground like reptiles. He had even become a recluse so as not to see them. Only in times of war did he come forward, to command the Guraba companies. His free, natural way of sitting in the presence of the grand vizier astonished him greatly. But it did not anger him:

"We want to send an envoy to Tabriz. Will you go on our behalf, my son?"

"I?"

"Yes."

"Whatever for?"

"We cannot find the kind of man we are looking for..."

"Until now I have never entered state office."

"Why haven't you?"

Muhsin Çelebi paused a little. He swallowed. He smiled:

"Because I do not bow my head, I do not kiss hands and hems," he said; "whereas the dignitaries of our time, having all risen to their positions by bowing their heads, kissing hands and hems and even feet, with a thousand kinds of fawning, hypocrisy and groveling, always gather around them those who repeat the ugly deeds of their own base past. Their favorites, their companions, their protégés are all vile hypocrites, immoral flatterers, dishonorable clowns, toadies without dignity. When they see a man who is manly, honest, self-respecting, free, who listens to the voice of his conscience, they at once bear him a grudge and work for his ruin. Why was Gedik Ahmed Pasha stabbed, my pasha?"

"...."

The grand vizier slowly clenched his teeth. He narrowed his eyes. He crumpled the paper he held. He could not get angry. But a trembling came to his cheeks, as it did when he was angry. Not when he was vizier, not even when he was still a governor-general, had any of his peers been able to speak so bluntly to his face. Again he thought, "Is he mad?" If he was not mad... What insolence this was! Wasn't such insolence contrary to "the order of the world"? He narrowed his eyes even more. Inwardly he said, "If I had this fellow's head cut off..." He was about to open his mouth to shout for the doormen. Suddenly he heard the deep voice of his conscience, coming from some place no one knows: "There, you too, like those who rose by fawning, hypocrisy and groveling, cannot bear a free, straight word! You too want before you not a manly human being but a dog that licks your feet, a clown bent double under his own baseness, a wretch!" He opened his narrowed eyes. He set down beside him the paper he had been crushing in his palm. He looked again at Muhsin Çelebi. The high forehead with the scar of a broad sword wound shining in its middle... the red cheeks... the freshly shaven, white, thick neck... the somewhat large, hooked nose... the slim turban... he looked exactly like the pictures of the old heroes seen in the pages of the Shahnameh. Yes, this was a living hero whom the sword, whose wound could be seen on his forehead, had not been able to bring down. The fair-minded grand vizier did not smother with the darkness of his pride the voice that echoed in his soul. "Here is exactly the man we're looking for..." he said. So fearless a man could not bear an insult to his state and nation either, nor, out of fear of death, could he say "so be it" to the insults he would meet. He nodded his turban slightly:

"We are going to send you as envoy to Tabriz."

Muhsin Çelebi asked:

"You have so many chancellors, scribes and scholars around you. Why don't you choose from them?"

"Do you know who this vile creature called Shah Ismail is?"

"I know."

"Do you love your state?"

"I do."

The wise grand vizier sat up. He leaned back:

"Very well then," he said. "This vile creature does not accept the rule that 'no harm may come to an envoy.' He claims to be our rival. What he could not do to us on the field of battle he wants to do to the envoy we send. Perhaps he will execute him under torture. For he has no fear of God. Yet an insult to our envoy is an insult to our state. We need a man who, when insulted, does not fear for his head... who pays back that insult in kind to that vile creature... If you love your state, you will accept this sacrifice!"

Muhsin Çelebi did not think at all:

"I accept, sir, but on one condition," he said.

"What kind?"

"Since this is a sacrifice, a sacrifice is not made for pay. It is made freely. A sacrifice made for the state in exchange for pay, whatever it may be, is in truth nothing but personal gain. I want no salary, office, fee or anything of the kind. I will perform this service as an honorary duty. That is my condition!"

"But my son, how can that be? His envoy was very richly dressed. His horses and attendants were perfect. Our envoy's horses, attendants and clothes must be even more magnificent, even richer. For these we must certainly give you a few thousand gold pieces from the treasury."

Muhsin Çelebi turned. He looked down. Then he raised his head:

"No," he said, "I will not take a single coin from the treasury. The magnificently harnessed horses and finely dressed attendants that are needed, I will provide with my own money. Even..."

"....."

The grand vizier opened his eyes wide.

"... Even on my back I will wear something precious such as Shah Ismail has never seen in his life."

"What will you wear?"

"I will buy the 'Pink Pearl Kaftan' at Toroğlu the gold-embroiderer's, whose brocade comes from India and whose trimming comes from Venice."

"What... Where will you find so much money, my son?"

The grand vizier had every right to be astonished. There was no one in Istanbul who had not heard of this kaftan, finished a month earlier and embroidered all over with the rarest pink pearls. Every time viziers and envoys went to Toroğlu to buy it as a gift for the padishah, he raised its price. Muhsin Çelebi explained how he would buy this famous kaftan:

"I will pledge my farm, my dairy and my house; I will raise a loan of ten thousand gold pieces from the merchants. Two thousand gold I will spend on horses and attendants. With the remaining eight thousand gold I will buy this kaftan."

The grand vizier did not find this sensible:

"After you come back, this kaftan will be of no use to you. It is only an instrument of pomp. You will lose your property. You will fall into poverty."

"No. Six months later Toroğlu will buy back from me for seven thousand gold the kaftan I buy for eight thousand. With seven thousand gold I will redeem my farm. If I cannot pay my remaining debts, then let the dairy my father left me be sacrificed for the state... One cannot always take from the state... One must give a little too!"

"......"

The more he spoke with Muhsin Çelebi, the greater the grand vizier's amazement grew. His heart was eased. Here at last was the very man to send to put an insolent upstart ruler in his place. He was laughing, nodding his heavy turban. The refined, timid, calculating gentlemen of the Divan loved their lives and their property dearly. Had one of them been sent as envoy, he would have accepted every insult deemed fit for him, thinking more of the reward he would receive than of the dignity of his state. The grand vizier wanted to keep Muhsin Çelebi for a meal too. He did not succeed; when he left, he saw him off all the way to the hall.

......Within six months Muhsin Çelebi pledged his great farm, his dairy, his house, his shop, his garden and his vegetable plot. He raised money from the merchants. He fitted out his horses and attendants. All of them were truly magnificent beyond compare. He also bought the famous Pink Pearl Kaftan from Toroğlu, on condition of returning it for seven thousand on his way back. He left his young wife and two small children at the house of a relative. He gave them six months' maintenance. Then, placing the padishah's letter in his bosom, he set out on the road. As he advanced from stage to stage, the pomp and splendor of this new envoy, and above all the fame of his pearl kaftan, crossed all of Anatolia and spilled over into Shah Ismail's land. One day Muhsin Çelebi entered the fortress of Tabriz with great magnificence. The people of this little capital, infatuated with finery, splendor, color and ornament, were astonished when they saw the kaftan of the Istanbul envoy. The city, the palace, all the councils filled with the story of the kaftan. Shah Ismail had heard of "the Pink Pearl" only in fairy tales and had never yet seen what such a thing was like. He felt a deep grudge in his soul against this rich envoy who possessed something he himself had not yet seen. He decided to crush him under humiliation. Before receiving him, he had his executioners stationed behind his throne. He had the brocade cushions and silk prayer rugs in front of the throne removed. His viziers stood on his right, his warriors on his left.

...Muhsin Çelebi entered with free strides through the open door with its wide porphyry arch. He walked on. His head was high as always, his chest thrust forward as always. He kissed the imperial letter he took from his bosom. He touched it to his head. Then he held it out to the Shah, who was perched on the golden throne with the strange calm of a bird of prey — as if wrapped in heaps of red, green, blue and purple silk, bound with gold thread, plumes and banners. The Shah, whose foot had not been kissed, turned deathly pale with fury. The whites of his eyes vanished. He took the letter. Muhsin Çelebi, stepping back from before the throne, looked around him. There was nothing to sit on. He smiled. Inwardly he said: "It seems they want to keep me standing, forced into a posture of reverence..." He thought for a moment. How should he answer this insult? At once he took the Pink Pearl Kaftan off his back. He spread it on the ground before the throne. Shah Ismail, his viziers and his commanders were dumbfounded, staring in amazement. Then he sat cross-legged on this precious kaftan. With a booming voice that made the pointed dome, painted with slender giants and dragons, and the gilded arches ring, he cried out:

"The great padishah whose letter I have delivered is of the line of Oğuz Kara Han!" he shouted. "Since the world was created, no one of his forefathers has ever been a servant. All were padishahs, all were khans. The envoy of a padishah whose forefathers have been sovereigns since creation does not stand humbly before any foreign padishah. For there is no padishah in the world as noble as his own padishah.

For..."
As Muhsin Çelebi shouted his blunt Turkish speech, the Shah, who knew no Persian, went red, yellow, purple, and the letter in his hand, which he could not open for agitation, shook and shook. The executioners behind his throne had drawn their swords. Muhsin Çelebi shouted and thundered. The courtiers, viziers, executioners and warriors were amazed at their ruler's patience and forbearance. Some of them even began to mutter. When Muhsin Çelebi finished his speech, he asked no one's leave; he stood up. He walked toward the door. Shah Ismail had frozen, turned to stone. His pride, which would be broken at Chaldiran, had melted today under the fiery gaze of this single Turk. As Muhsin Çelebi went out, he said to the courtiers, who were frozen with amazement like their master:

"Give that man his kaftan," he said.

One of the warriors ran. He gathered up the kaftan spread before the throne. He caught up with the Turkish envoy:

"Here, sir. You are forgetting your kaftan."

Muhsin Çelebi stopped and laughed. Turning toward the door he had come out of, he said in a loud voice the Shah would hear:

"No, I am not forgetting it. I am leaving it to you. In your palace you have no prayer rug or cushion on which to seat the envoy of a great padishah... Besides, a Turk never puts back on his back what he has once spread on the ground... Don't you know that?" he said.

...He galloped back day and night along the roads he had come. When he entered Üsküdar, not a single coin was left in Muhsin Çelebi's pocket. He said to his finely dressed attendants:

"My children! The horses you ride, their saddlecloths, their harness, the clothes on your backs, the jeweled daggers at your waists — I give them all to you. Do you release me from any claim you have on me?"

"We do."

"We do."

"As freely as our mother's milk."

When he had their answer, he sent them away. He took a deep breath. Without stopping at his house, he ran to the seashore. He jumped into a boat. He went to the grand vizier's mansion. He said he had given the letter to the Shah, that he had suffered no insult, that without deigning to ask the Shah's leave he had risen unannounced and returned to Istanbul. The grand vizier had in any case been utterly certain he would carry out his duty properly. He asked some things about the roads, the feudal lords, the tribes. When the çelebi rose to withdraw:

"I would like to buy it, my son; is your kaftan here?" he said.

"No, I didn't bring it."

"Did you sell it in Persia?"

"No, I didn't sell it."

"Was it stolen from you?"

"No."

"Then what did you do with it?"

"Nothing!"

The grand vizier insisted, asked again and again. He could not for the life of him understand what had become of the kaftan. Muhsin Çelebi was not so small-souled as to boast of what he had done. That evening he returned to Üsküdar. The next day he did not tell Toroğlu the gold-embroiderer, who came looking for him to buy it back for seven thousand gold, what he had done with the kaftan either. In curious Istanbul, no one ever learned "how, where and why" the famous Pink Pearl Kaftan had been left behind. The adventure in the palace of Tabriz sank into the darkness of history and became a secret. But the once-rich Muhsin Çelebi could not pay the debts he had taken on for this kaftan, nor redeem his farm, his dairy and his rents. Selling the horse and jeweled harness left over from the embassy, he bought a tiny garden in Kuzguncuk. He sowed it and reaped it. He earned his family's bread. Until he died he sold vegetables in the Üsküdar market. He lived a very poor, very bitter, very deprived life. But still he never bowed to anyone, nor did he let himself be flattered in vain by chattering about the sacrifice he had shown by throwing his whole fortune on the ground in a single moment!$kitap$, 1704) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 2, $kitap$Blood Money$kitap$, $kitap$Koca Ali, working alone day and night, scattering sparks in his shop that had no opening to let in light other than its narrow door, looked just like a tamed lion put in a cage. He was a tall wrestler of a man, with huge paws, thick arms and broad shoulders. For ten years the sword blades he had forged from raw iron in this dark den had won great fame all over Anatolia, all over Rumelia, along the frontier marches. Even in Istanbul the Janissaries looked for the stamp "Work of Master Ali" on the daggers, dirks and yataghans they were going to buy. He knew how to give steel a "double temper." Not only his long swords but even the little knives he made could be bent double and still not break. "Giving a double temper" was a secret of his craft that belonged to him alone. He took no apprentice, spoke little with anyone, never left his shop, and toiled ceaselessly. He was a bachelor. He had no kin, no relatives. He was a stranger to the town. He knew no talk but of swords, iron, steel and fire; he did not haggle, and took whatever his customers gave. Only in times of war did he put out his forge, lock the door of his shop and vanish; after the war he would reappear. Many stories were told about him in the town. Some said "a gentleman who escaped from the executioner's hands," others "a lonely soul who left the world before his time because his beloved died." From the lofty gaze of his splendid black eyes, his refined manner, his proud calm and his well-chosen words, it was clear he was no ordinary man... But who was he? Where was he from? Where had he come from? No one knew. The people loved him. Having such a famous master in the town was a special pride for everyone.

"Our Ali..."

"Our great master..."

"There's no one like him in the world..."

"He holds the secret of Zulfiqar!..." they would say.

Koca Ali had learned from no one the art of thinning the thickest, hardest iron like a corn leaf and softening it like paper; he had discovered it by himself. When he was only twelve, his father, a stern governor-general, had been beheaded, and he had been left an orphan. His uncle was very rich. He was a vizier full of pomp. He took him in. He wanted to have him educated. Perhaps he would raise him in the ranks of the state and lift him to high positions. But in Ali's nature the possibility of "being indebted to someone else" stirred a deep ache. "I will bow to no one," he said. One night he ran away from his uncle's mansion. Like a nameless vagabond he crossed mountains, hills and valleys. He wandered through lands whose names he did not know. At last in Erzurum he went to work for an old blacksmith. Until he was thirty there was no town in Anatolia he did not pass through. He bowed to no one. He was indebted to no one. He wrung his bread from stone. He earned it with the sweat of his brow. He worked hard. He produced work without equal. He was content with very little gain. Like every inventor in whom burns a spark of the "sacred fire," he worked not for money but for his art, for the joy of his art. "Giving steel a double temper" was his passion. When he went off to the wars like a volunteer and heard among the Janissaries, the sipahis and the sekbans the praise of "Master Ali's" work, he felt a spiritual delight beyond words. If he worked like this without ever stopping until he died, he would make unbreakable swords, steel yataghans that shattered shields, heavy dirks that cut through armor for several thousand more warriors of the faith. Whenever he thought of this he would smile, his heart would beat sweetly, and with a surge that tore from his soul he would kindle millions of sparks on his anvil.

"Tak!"

"Tak, tak!..."

"Tak, tak!"

And today too he had worked ten hours without stopping since the morning prayer. He plunged the curved blade he had been forging into the water barrel beside his anvil. He looked at the fire of his forge, which was beginning to die down. With the hand that had let go of the hammer he wiped away his sweat. He turned toward the door. In the little mosque opposite, the evening call to prayer was being chanted mournfully; in the nest on top of his chimney the storks were clattering endlessly. He still had his afternoon ablution. He only washed his hands. He dried them. He rolled down his sleeves. He threw his jacket over his shoulder. He went out. He pulled his door firmly shut. He saw no need to lock it. He walked across the long square toward the mosque... Only the poor came to this modest place of worship at the edge of the town. Its minaret was a little window that looked onto the street. The muezzin would put his head out of it and chant the call to prayer.

When Koca Ali entered the mosque he saw a bigger crowd than ever. Though three oil lamps were always lit, this evening all the lamps were burning, as in Ramadan. The rows for prayer had not yet formed. He crouched down beside the door. Reluctantly he listened to the words of those speaking in low voices beside him. He heard that two wandering dervishes had come from Konya and would recite the Masnavi until the night prayer.

After the evening prayer was over, some of the congregation left.

Koca Ali did not move from his place. In any case his head ached a little. "I'll listen to the Masnavi and feel better!" he said. In a great ease of heart he was enraptured by the soul-stirring melodies of the two wandering dervishes. Like every lover, his heart too had a boundless capacity for ecstasy, excitement and rapture. The smallest occasion would set it overflowing. The otherworldly harmony of this language whose meaning he did not understand made his calm blood boil like a deep whirlpool hidden under the waters. His whole body trembled with a causeless shudder, and it was as if an unloosable sob were stuck in his throat. When he came out of the mosque after the night prayer, he could not go straight into his shop. He walked. He was not sleepy. It was a warm, starry summer night. The Milky Way stretched from one side of the sky to the other like an endless cloud of yellow gold dust. He walked and walked. He stopped on the wooden bridge over which the road from the town to the dairy farms passed. He leaned on the rail. The stars reflected on the bed of the wide stream shone and murmured like pebbles of light. In the dark round willows along the banks nightingales were singing. He sank into reverie and was gone. For hours he did not stir. He heard the harmonies of the melodies he had listened to, left echoing in his soul, and was enraptured just as in the mosque. Suddenly a voice behind him:

"Who's there?..."

it shouted.

"...."

He woke from the sweet world he had sunk into. He turned. Two or three dark shapes were advancing from the other end of the bridge. Without thinking he answered:

"No stranger!"

"Who are you?"

"Ali..."

"Which Ali?"

"....."

The shadows came closer. When they were a step away they recognized him by his clothes:

"Koca Ali... It's Koca Ali, man!"

"...."

"Is that you, Master Ali?"

"It's me!"

"What are you doing around here at this hour?"

"Nothing..."

"What do you mean, nothing? Did you drop your hammer in the water or something!..."

"!...."

These were the men of the town's police chief, the watchmen. They were on patrol. He did not know what to answer. In the eyes of decent people, these vagabonds who swallowed opium at night were more frightening than thieves and ne'er-do-wells. Whenever they caught anyone but themselves wandering about outside, they would beat the life out of him. But they did not treat him badly. The chief watchman:

"Master Ali, have you gone mad?" he said.

"No..."

"Don't you know that our agha does not allow anyone to wander in the street — not just near midnight, but even after the night prayer — especially here at the edge of town?"

"I know."

"Well, what are you looking for around here?"

"Nothing..."

"What do you mean, nothing?.."

"....."

Again Koca Ali did not answer. The watchmen knew he was an honest man. They did not rough him up. They only said:

"Go on, go home, don't wander about..."

Koca Ali, returning quickly the way he had come, was repeating in his soul the harmony he had heard earlier.
The nightingales were singing piercingly; in the distance the dogs of the dairy farms were barking. He met no one in the street. When he reached the front of his shop he stopped. The stork on his chimney had not gone to sleep; it stood upright like a ghost in a shroud. His door was ajar. He remembered shutting it tight when he went out:

"Strange, the wind must have opened it!..."

he said. In his shop he had nothing of value but his anvil and his hammer. And those were not worth stealing. They were of no use to anyone that a thief should take the trouble to carry them off...

He bolted the door from inside. The interference of the watchmen had upset him. So living in a town was a kind of captivity too. And yet up in the mountains, in a village, his craft would be of no use. Suddenly he felt a heavy weariness. He couldn't be bothered to light his lamp. Feeling his way, he climbed onto the low platform to the left of the forge. He stretched out on his little bed, which was nothing but a big bearskin.

He woke with a start. Someone was knocking at his door. Dazed with sleep:

"Who's there?" he shouted.

"Open up, quick."

It was morning. Bright white lines of light shone through the cracks of the door. He never slept on like this; he always woke before sunrise. He sat up. He jumped down from the platform. He walked without finding his shoes. He drew back the bolt sharply. In the light that filled the shop as the door suddenly opened, he saw the chief watchman with his sweeping moustache and tall turban. Behind him stood his young assistants in felt caps, each with a pair of daggers. He looked at their faces as if to say "What is it?" The chief watchman:

"Master Ali, we're going to search the shop!" he said.

Koca Ali asked in bewilderment:

"Why?..."

"Last night there was a theft at Budak Bey's dairy farm."

"Well, what's that to me?..."

"That's exactly why we're going to search the shop."

"What has that theft to do with me?"

"The thieves slaughtered a lamb they stole under the bridge. They took the money from the leather purses and left one of them there."

"What's that to me?..."

"And this morning we found one of those purses in front of your shop. And then... Look at this threshold. There are bloodstains!"

Koca Ali, his eyes dazzled, looked at the clean threshold of his door. Indeed a bloodstain the size of a hand had been smeared there. While he was staring absently at this red stain, the watchman with the sweeping moustache:

"Besides, last night, late, I saw you on the bridge. What were you doing there?" he said.

"..."

Again Koca Ali could find no answer to give. He looked down:

"Search..."

he said, and drew back. The watchman and his assistants entered the shop. One of the assistants, passing beside the anvil, cried out:

"Hey! Here it is, here..."

"!.."

Koca Ali involuntarily turned his eyes in the direction the watchman was looking. He saw a freshly flayed skin. He was astounded. The assistants at once lifted the skin from the floor. They spread it open. It was still wet. They looked now at their agha, now at the culprit. The chief watchman, growing angry, asked:

"Where did you hide the money you stole?"

"I didn't steal any money."

"Don't deny it; here's the lamb's skin, found in your shop."

"I didn't put this skin here."

"Then who did?"

"I don't know."

Koca Ali could never say much anyway. When he was brought before the police chief, he could not explain what he had been doing on the bridge late at night either. All the evidence the watchmen found went against him. The price of five hundred sheep that Budak Bey had just sold had also been stolen from the dairy farm. Two strong thieves had tied up the shepherd on guard tightly. Then they had beaten him half to death, and had even broken one of his arms to torture him. The next day, before the judge, this shepherd said that one of the thieves looked like Koca Ali. His not having come to his shop until late at night, the skin being found in the shop and one of the purses in front of his door, were enough to convict Koca Ali. However much he denied it, the theft admitted no other explanation. Besides, the authorities did not even know where he came from, where he was from.

It was decided that his left arm should be cut off.

When Koca Ali heard this verdict, he turned pale for the first time in his life. He bit his lips. There was no choice but to accept the verdict... Staggering, he stood up. In a firm voice he said to the judge:

"Leave my arm, cut off my head!"

he begged. It was the first request of his life. But the old judge was very just:

"No, my son," he said, "you didn't kill anyone. If you had killed the shepherd, then your head would go. The punishment fits the crime. You only stole. Your arm will be cut off. Justice demands it. Where the holy law cuts, it does not hurt..."

"..."

Koca Ali's arm was far more precious than his head. It was thanks to these two arms that he gave steel its "double temper," thanks to these two hands that he made, for the thousands of warriors fighting on the frontiers, swords light as feathers that broke steel shields, tore heavy armor and cut iron helmets in two; he worked for next to nothing, for the love of God.

They locked him up beneath the watchmen's room at the Agha's Gate. Here he awaited the day of retribution, never uttering a sound, thinking that once he was one-armed he would not be able to strike with the hammer at his anvil, feeling the grief of a believer whose god has died. He had not a penny to pay the blood money for his arm... Until now he had never worked for money.

...The whole town grieved that the arm of such a skillful master as Koca Ali was going to be cut off. Even the most unfeeling consciences could not bear that so handsome, manly, hardworking, strong, fine a man should drag himself about crippled until he died.

So everyone loved him.

The sipahis agreed among themselves to save this man who forged swords for them so cheaply. They went to Hacı Mehmed, the richest man in the town; though this man owned as much property as Croesus, he was extremely stingy. He still worked as a butcher in a little shop in the town's marketplace. He thought and pondered; he made a fuss. He soured his face. He shook his head. But one had to keep on good terms with the sipahis.

"Since you want it," he said, "I'll pay the blood money for his arm. But on one condition..."

"What kind?" they asked.

"Go and tell him. If he agrees to serve me as servant and apprentice for free until I die..."

"Very well, very well..."

...The sipahis ran to the Agha's Gate. They told Koca Ali of Hacı the Butcher's offer. At first he objected that "he knew nothing of butchery." He did not want to accept. The sipahis insisted: "Come on, man! Is butchery a job? You've seen so many wars. You've swung a sword. Can't you lay a tied sheep on the ground and slaughter it?" "To be a servant of a servant," to "be indebted to someone" in this passing world, was the heaviest of torments.

When he was still very young he had not been able to bear even the kindness of his vizier uncle; he had fled the family hearth so as not to be indebted, and thrown himself into foreign lands. Now look whose slave his blind fate was going to make him!

The sipahis were saying: "Hacı is past seventy... How much longer can he live anyway... When he dies you'll be free again and make swords for us. Come on, master, don't think, don't think!"

On the day Hacı the Butcher counted out to the judge the blood money for the arm that was to be cut off, he took Koca Ali in tow. He brought him to the shop. This man was an extremely fussy, extremely ill-tempered, extremely nasty old man. He grumbled endlessly without stopping. Because of his stinginess he had never been able to keep a servant or an apprentice. As soon as he got Koca Ali into his hands he set up a bench in the corner of his shop. He put a cushion on it. He went and sat there. He began to make him do everything. But everything... Five hours before the morning prayer he had him bring from his dairy farm, two hours outside the town, the sheep to be sold that day, had him slaughter them, flay them, cut them up, sell them... Until the evening prayer he gave orders without stopping. All he gave the poor man was bulgur soup. Sometimes he threw his own leftovers before him as one would to a dog. At night he had him wash the shop from top to bottom, and without letting him go to sleep sent him to the dairy farm to bring sheep for the next morning. He even had him cut his firewood in the forest, carry his water, do every job, every one of his jobs. He even had him clean out the cesspit in the garden of his house.

Koca Ali could have endured such hardships for years on plain-water bulgur soup. But he could not bear Hacı the Butcher's repeating at every turn the kindness he had done him:

"Hey, Ali!... I paid the blood money for your arm. Otherwise you'd have been one-armed!..."

One day, two days, three days he gritted his teeth. He worked without stopping. He didn't sleep at night. He ran about all day. He stood before his master with folded hands. Again:

"I paid the blood money for your arm."

"..."

"You'd be one-armed now, eh..."

"..."

"Thanks to me you have an arm."

"..."

Hacı the Butcher had made these words his constant refrain, almost as a kind of "well done." After every order was carried out, souring his ugly, scrawny, grey-bearded face, he would look him over from head to toe with his sunken blue eyes and remind him of the blood money he had paid, as if to say "Remember, you are my slave!" Koca Ali would keep silent, and feel his heart tearing, something hot spreading through his chest, his locked jaws grinding, his temples throbbing. He could not sleep at night; by day, as he worked, as he went to and from the dairy farm, as he flayed sheep in the slaughterhouse, as he cut meat for customers, he thought "What shall I do, what shall I do?" and could decide on nothing. What was this calamity that had befallen him, when he had wanted to live content, bowing to no one in the world, for the happiness of his pride?

His honor would not let him run away.

Then he would truly have committed a theft.

But to endure this fellow's throwing what he had done in his face at every turn... was much harder than death, much more bitter than death, much heavier than death...

It was exactly a week since he had become Hacı the Butcher's slave. It was a Friday. Again he had gone early to the dairy farm, brought the sheep, flayed them in the slaughterhouse and hung them on the hooks in the shop. He was sharpening the cleavers on the big, greasy black stone to the left of the counter, still thinking "What shall I do, what shall I do?" and biting his lips. His master had not yet come. When he finished the cleavers, he began to sharpen the big knives. He was so lost in the dream of "What shall I do, what shall I do?"... that he did not hear the butcher arrive. Suddenly the wretch's hoarse voice made his heart leap into his mouth:

"What are you doing, man?..."

He turned. His master was sitting in his corner, puffing at his pipe:

"I'm sharpening the knives," he said.

"Oh, you lazy good-for-nothing!... What have you done since morning?"

He did not answer. Without blinking he looked and looked into those small, treacherous, snake-like eyes with rotting lids. The old man grew angry at this bitter look he had not expected. He asked:

"What are you staring at?"

"..."

Koca Ali could not make a sound; he looked with a crushing gaze at this wicked man who, though in a single week he had done perhaps five years' service without rest, was not ashamed to insult him still as "lazy, good-for-nothing." Again his heart felt as if it were tearing, something hot spread through his chest, his jaws locked, his temples pounded. In an instant this trembling stopped. Koca Ali opened his eyes. How had he endured this for a week? He was astonished. Hacı the Butcher laid his pipe aside. As if he had suddenly freed himself from his servant's heavy gaze, he grumbled:

"You seem to forget that I paid the blood money for your arm," he said; "if not for me, you'd be one-armed now..."

Again Koca Ali did not answer. He smiled bitterly. He flushed. Then suddenly he went pale. He turned quickly. He seized the largest of the cleavers he had sharpened. He laid his bared arm on the tall chopping block. He brought the heavy cleaver he had raised down so hard... At that moment he grabbed his severed arm. Before Hacı the Butcher, whose eyes were bulging out of his head with the horror of what he saw:

"Here, take it — this thing you paid the blood money for!" he cried, and hurled it down before him. Then he tied the empty sleeve of his clothes into a tight knot. He walked out of the shop.

Just as no one in the town had ever learned where he had come from long ago, no one learned now where he went.$kitap$, 1568) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 3, $kitap$The Bastinado$kitap$, $kitap$From my childhood memories

Every morning we passed, chirping like a flock of sparrows, in front of the ruined gendarmerie stables behind the Bazaar Mosque. The school was a little farther on, in the middle of a rather large yard with low walls. It was one storey high, and the dark, intertwined shadows of the big chestnut trees rising around it covered its whole roof. Before we even went through the gate of the yard, we would take a quick look and know whether Hoca Efendi was there or not:

"Has Abdurrahman Çelebi come, then?"

"He has, he has..."

Abdurrahman Çelebi was Hoca Efendi's old donkey. A black, bad-tempered, stubborn animal... Every morning he came to school early, like us, and stayed until evening; in summer under the trees, in winter under the ablution shed on the left, he slowly ate the armfuls of grass we brought from our homes by turns. Giving him water and grooming him was a privilege at school. Whoever pleased Hoca Efendi won this reward. A narrow stone staircase led up to the school door. On entering, Hoca Efendi's reading stand stood right opposite. In front of the stand hung the heavy bastinado with its black strap, like a little cannon, like a terrible, strange gun. There were forty of us children. A few months earlier they had separated the girls from us and moved them elsewhere. There was no division into classes or anything. We read the alphabet, the Amme, everything in one voice, counted numbers in one voice, sang hymns in one voice. All our lessons were the words of a monotonous common tune whose meanings we never understood.

Hoca Efendi was a tall, loud old man with a white beard. Summer and winter he always sat in his place without his robe, his sleeves and trouser legs bare and rolled up as if he were getting ready for ablution. The assistant, who went off in the afternoons to sweep the Bazaar Mosque and never came back, was younger. He also served as muezzin. He sold us sweets, roasted chickpeas, carob, jujubes, oleaster and so on.

I had been attending this school since the day we came from Gönen. But I knew nothing whatsoever about lessons and such. Whenever we started reading in one voice, whatever it was, I would join in and start shouting. My greatest delight was holding the bastinado!.. But one day the Judge came with a sullen-faced man in a frock coat and trousers.

"The District Governor! The District Governor!" they said.

A beardless, dark, tall, cross-grained man. As soon as he came through the door, at Hoca Efendi's signal, we all stood up. Waving his hand and his head as if he were calling someone, he made us sit down. He looked us over one by one. He wanted some of us to read. But we couldn't read singly, without the chorus. He screwed up his face. Looking at the floor, he shook his head. Then he fixed his eyes on the bastinado hanging at Hoca Efendi's head. He looked and looked... He looked attentively, as if he were seeing a bastinado for the first time in his life. He turned, and as he went out without saying goodbye:

"Would you step outside for a moment, Hoca Efendi?" he said.

Hoca Efendi walked out trembling, his arms folded in front of him as if standing at attention before a court. He went out into the garden after the Judge and the District Governor. We didn't know what they talked about outside. But the next day the bastinado was no longer in its place.

"The bastinado has been banned..." they were saying. Supposedly the District Governor had banned it!..

Once the fear of beatings was gone, we forty children ran so wild, went so mad that... We didn't know what we were doing; we no longer listened to the teacher at all; we threw roasted chickpeas in his face, put pins on his cushion, hid his shoes and made him search for them for hours, made him beg. Realizing he could not teach us without beatings,
Hoca Efendi finally brought out the bastinado again one day. But he didn't hang it at his head; he hid it behind the cushion he sat on. But now whoever did something wrong got a worse beating than before.

I remember it well: forty children, all of us allies. There was no tattletale among us; we acted against Hoca Efendi like a single body. One day in the garden we made a pact. Inside, we all began to yawn at once. Hoca Efendi began to yawn too. The poor old man dozed off. Then we got up, took the snuffbox from the reading stand, and all of us took a pinch. The whole school burst into a storm of sneezing... When Hoca Efendi woke up at the noise he understood what had happened. He asked who had stolen his snuff. In one voice, in tune, we said:

"We don't know, we don't know!"

"I'll put you all on the bastinado."

"We don't know, we don't know!"

"Won't anyone tell?"

"But we don't know, we don't know..."

"You don't know, very well! Necip, go and call the assistant from the mosque, quick."

Five minutes later the assistant came. A terrible scene began. The stick passed from one hand to another. We took turns holding the bastinado. They gave all of us a beating one after another. From that day on, Hoca Efendi considered yawning and sneezing the greatest of offenses. Sneezing above all... Anyone who sneezed by accident, of their own accord, he would throw to the floor crying "Are you making fun of me?" and beat until they fainted. As luck would have it, I kept wanting to yawn and to sneeze. I was beaten for it several times. When Hoca Efendi finished a beating, he would strike his reading stand with all his strength:

"Whoever sneezes — on my marriage, I'll beat him till he dies!" he would cry.

"On my marriage, whoever sneezes..."

"On my marriage!" What kind of oath was this? At home I asked my mother. She shook her head. She opened her eyes wide:

"A very great oath!" she said.

"Does someone who swears it falsely get struck down?"

"No."

"Then what happens?"

"Worse."

"How?"

"His wife is divorced from him."

I didn't quite understand. But I told the children at school all about the horror of this oath. From then on, like married men, true or false, we too began swearing "On my marriage!" "By God, by God!" was forgotten. Hoca Efendi too, every morning as he knelt at his stand, never forgot:
"Whoever sneezes — on my marriage, I'll kill him!" he would repeat.

One day after the noon break we went inside. The usual deep hum... I looked: Hoca Efendi had nodded off and was asleep! At once I stood up. Putting my index finger to my lips, I signaled the children: "Quiet!" Every sound stopped. They were all watching to see what I would do. My eye had fallen on the snuffbox, as big as a tobacco case, lying open on the reading stand. I walked over, approached on tiptoe, took the box. I emptied the snuff inside it between the pages of my Koran section. I put the box back in its place, still open. The children gathered around me to take a pinch.

"No, we won't take any," I said. "Then we'll sneeze. He'll wake up."

"Then what are you going to do?"

"You'll see..."

"What are you going to do, what are you going to do?"

"I'm not telling, I said. We're going to laugh a lot."

I had cooked up such a piece of devilry that I was laughing, doubled up, before I'd even done it. The children were laughing too, looking at me. At the noise of laughter Hoca Efendi woke up. At once he looked at the box. No snuff in it... He flew into a rage:

"Whoever took it, let him say so — on my marriage, I'll kill him."

All in one voice, in tune, we said:

"On our marriage, we know nothing about it!"

"Who took it? Tell me."

"We don't know, we don't know!"

"Very well, I'll show you. When he sneezes now, whoever took it will be found out. On my marriage, I'll put him on the bastinado. I'll beat him till he drops dead."

We were all scared to death that we might sneeze by accident.

"On my marriage... Ah, if one of you sneezes today... On my marriage, I'll kill him..."

"Ah, on my marriage, if one of you sneezes..."

Hoca Efendi's anger would not go away. Under the reading stand I was rolling two pages I had torn from my Koran section into tubes and filling them with the snuff.

Evening drew near. Hoca Efendi rolled down his sleeves. He put on his socks and his slippers. He took his robe onto his shoulder. After chanting the multiplication table in one voice, we began the hymn. Toward the end I nudged the boy next to me and stood up. He stood up too. We raised our hands. Hoca Efendi shouted:

"What is it?"

"Shall we get Abdurrahman Çelebi ready?"

"Go on, all right, quick!"

We went out the door. Every evening two children whom Hoca Efendi allowed went out first and put on the donkey's halter and saddle. We ran down the stone steps. Abdurrahman Çelebi was lying stretched out on the grass he had not been able to finish. We kicked him to his feet. We put on his halter and saddle. The sound of the hymn had stopped by now. I took out of my satchel the paper tubes full of snuff. I bent down slowly. Abdurrahman Çelebi didn't understand anything yet. With all my strength I blew one of these tubes into his nose. As if a pistol had been fired into his nostrils he reared up; I couldn't blow the second tube. I held him by his halter. I led him, jumping and bucking, toward the foot of the stone staircase. The other boy was walking beside me, holding his hand over his mouth to keep from laughing. Hoca Efendi had put on his robe and was coming slowly and solemnly down the stairs. All the children were coming down behind him like a line of cranes. The donkey was rearing.

"What's the matter with this animal?"

"I don't know, sir, he was asleep..."

"You've put his bit on wrong."

"No."

"Bring him here, let me see."

All the children were watching too. I brought the donkey close to the stone step. Just at that moment Abdurrahman Çelebi, like a person who has caught a cold, shook his head going "Pishih, pishih..." and all the children began to laugh.

Hoca Efendi was bewildered. Abdurrahman Çelebi, who was beginning to feel the effect of the snuff, was sneezing nonstop. As if I knew nothing at all, I said:

"He's making fun of you, sir."

"How dare he..."

I grew even more impudent:

"You must put him on the bastinado too."

"He's an animal, he..."

The children, doubled up with laughter, were shouting:

"Bastinado, bastinado..." I took courage from them. I said:

"Hoca Efendi, today at school you said, 'Whoever sneezes — on my marriage, I'll put him on the bastinado.' If you forgive Abdurrahman Çelebi, your wife will be divorced from you."

The children, in one voice and in tune as if it were a lesson, were shouting:

"Your wife will be divorced! Your wife will be divorced!.."

For a moment Hoca Efendi was at a loss. He looked in horror at his donkey, which he used to stroke lovingly whenever he mounted it, saying "Oh my Abdurrahman Çelebi, oh my Abdurrahman Çelebi!" A child had run inside from beside the door and brought out the bastinado and the stick. Little Abdurrahman Çelebi was sneezing at irregular intervals and trying to rub his nose on the ground.

The bastinado and the stick passed from hand to hand right up to Hoca Efendi. The children were splitting their sides laughing and repeating in one voice:

"Your wife will be divorced! Your wife will be divorced!.." Hoca Efendi, not knowing whether he was angry at the children, at the donkey, or at what, involuntarily

gave the order: "Throw him down!"

Perhaps twenty children swarmed around Abdurrahman Çelebi. After a long struggle we laid him on the ground. We fixed his hind legs in the bastinado. Hoca Efendi took the stick in his hand. He began to strike, "tak tak," like someone shoeing a horse. The donkey was thrashing, the children were shouting, laughing, whooping. A tremendous din... Suddenly a child at the back

shouted: "The District Governor!"

We all fell silent. We turned our faces to the gate of the yard: a sour-faced man in a black frock coat and trousers and a red fez... On his right and left a gendarme stood bolt upright.

"What's going on, Hoca Efendi?" he asked.

Hoca Efendi was badly flustered. He looked down. The stick fell from his hand. Those holding the bastinado let go. The frightened donkey, freed, ran off under the chestnut trees kicking with both hind legs and braying at the top of his voice. The District Governor entered the yard. He walked slowly. He came up to the front of the school. His brows were knit. He asked again, angrily:

"What were you doing?"

"Well... Sir..."

Hoca Efendi was stammering.

"What?"

"I had sworn on my marriage."

"Meaning?"

"For whoever sneezed..."

"Whoever sneezed?"

"The donkey sneezed."

"The donkey sneezed?"

"! ! !"

The children were sneezing and laughing at the same time. The District Governor grew angry at this impudence that touched his dignity. Baring his teeth as if he were going to bite:

"Get out of here, you ill-mannered brats!" he said.

We were frightened and fell silent at once. Then he turned to Hoca Efendi, who stood bewildered, wretched, looking at the ground:

"Come along with me."

The District Governor in front, the gendarmes and Hoca Efendi behind, they went out and left.

After that we never saw the bastinado at school again, nor... Hoca Efendi!..

Now, whenever I see someone sneeze, I remember this strange prank I played when I was very small. I smile. A vague pain aches in my heart. The pitiful image of this poor, white-bearded old man, driven out of his post as teacher because of me, perhaps left hungry, rises before me. Instead of lightening as time passes, I feel a remorse that grows ever heavier.

But...

But isn't there, beneath every funny thing in life like this one, an invisible tragedy?$kitap$, 985) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 4, $kitap$The Galley Slave$kitap$, $kitap$The little hill looking out over the endless horizons of the Mediterranean, that cradle of legends, was like a tiny forest of flowers. The dappled shadows of the slender, long-branched almond trees fell on the goat path that went down to the shore, and the gulls, drunk with the sweet winds of spring, made the air ring with their wild cries. Beside the almond orchard was a wide vineyard. Beyond a low wall of white stones, the olive grove went all the way down to the valley. From the doorless entrance of the ruined hut in the middle of the vineyard an old man came out. His hair and beard were snow-white. He stretched as if trying to straighten his hunched back. His hands and feet were trembling. He looked and looked at the sea, which lay as empty as the sky, as calm as the sky.

"Let it be good, God willing!" he said.

He sank down on the heaps of stones at the foot of the wall. He took his head between his hands. On his back was a torn sack. His bare feet looked as if they were kneaded out of earth. His thin arms were the color of dirty bronze. He raised his head again. He looked carefully at the smoky line where the sky and the sea met. But there was nothing in sight.

This was a poor old Turkish galley slave who every night in his sleep saw many ships coming under full sail to rescue him. More than forty years had passed since he was taken captive. At thirty, when he was a vigorous, strapping, strong hero, he had fallen into the hands of the Maltese corsairs. For twenty years he pulled an oar in their galleys. For twenty years he lived chained by both feet with two chains to the bottom of a damp ship. The summers, winters, winds, storms and suns of twenty years could not melt his granite body. His chains rusted, rotted, broke. Several times in those twenty years they changed his rings and his rivets. But nothing happened to his legs, whose muscles were harder than steel. He only grieved that he could not perform his ablutions. Always keeping the side where the sun rose a little ahead on his left, turning his eyes toward Mecca, he performed his five daily prayers secretly, by signs. When he reached fifty, the corsairs took him off, saying "He can't row well anymore!", and sold him on an island. His master was a farmer. For ten years he worked for him on dry bread. He thanked God a great deal. For his legs were no longer nailed down. He could perform his ablutions, stand facing Mecca exactly, pray with the verses he had not forgotten, and say his supplications. All his hope was to return to his homeland, to Edremit. In thirty years he never for a moment gave up hope. "Just as I believe I will rise again after death, so I believe I will return to my homeland after fifty years of captivity!" he used to say. He had been one of the most glorious, most famous Turkish seamen. At only twenty he had passed through the Strait of Gibraltar, sailed north for weeks, for months, without sighting any coast or shore, taken tribute from the remote islands he came across, and wrecked fleets large and small single-handed with his light ship. In those days his name was a legend on every tongue in the land of the Turks. Even the padishah had summoned him to the palace and listened to his adventures. For he had wandered the lands where Hızır, peace be upon him, had gone. He had gone to seas on which floated pieces of ice bigger than mountains and islands. Those places were a wholly different world. There was day for six months and night for six months! It was from this other world, whose year consisted of one great day and one great night, that he had taken his wife. As his ship returned to the homeland full of gold, silver, pearls, diamonds and captives, he had married her in the middle of the shoreless sea, and his son Turgut had been born as they passed through the Dardanelles. He must be forty-five now. Was he still alive? Was his wife, whiter than the snows, whose image he had forgotten, still alive? For forty years only the horizon of minarets of the throne city, Istanbul, had never been erased from his imagination. "If I had a ship, I could shut my eyes and drop anchor off Kabataş," he used to think. After he passed sixty, his master supposedly set him free. This was not setting him free; it was throwing him into the street, into hunger, into misery. The old captive found this ruined hut in this abandoned vineyard. He went inside. No one said anything. Now and then he went down to the town and came back with the bits of bread given him by those who pitied his old age. Another ten years passed. He no longer had any strength left. Besides, the owner of the vineyard no longer wanted him there. Where would he go?

But there — he had begun to see again the dreams he had always seen. A forty-year dream... The coming of the Turks, of Turkish ships...

He rubbed his eyes hard with his bony hands. He looked again at the place where the sea met the sky. Yes, they would surely come. He was so sure of it that...

"A dream seen for forty years cannot be a lie!"

he would say. He stretched out at the foot of the hut wall. Slowly he closed his eyes. Spring was making everything shine like a flood of hope. Listening and listening to the sweet voices of the gulls, which he heard as if saying:

"They're coming, they're coming, they're coming to save you!"

he drifted off. Lizards coming out from between the stones of the wall roamed over him, slipped inside his sackcloth garment, played on his thick white beard. The old captive was seeing in his dream a heavy Turkish fleet entering the harbor. They had landed several companies of soldiers on the road to the town. From afar he recognized the red flag. Yataghans and shields gleamed in the reflection of the sun.

"Our people! Our people!"

he woke up shouting. He sat up. The lizards on him scattered. He looked at the harbor. Truly a fleet had come opposite the fortress. He studied the shape of the galleys, the sails, the oars. He went pale. He opened his eyes wide. His heart began to beat fast. He put his hands on his chest. These were Turkish ships. They were drawing near the shore. He could not believe his eyes. He fell into doubt: "Is my dream still going on?" But could one dream while awake? To convince himself he bit his hand. He picked up a sharp piece of stone from the ground. He struck his forehead with it. Yes, there, he could feel it. He was awake. What he saw was not a dream. While he slept, the fleet must have suddenly appeared from behind the cape. His knees gave way from joy and amazement. At once he sank down. The companies that had landed were advancing toward the fortress, the red flag in their hands. He moved with the last resolve of a forty-year wait. Suddenly his bones creaked. He walked down the path covered with the flowering shadows of the almond trees. He ran toward the shore. He ran. He ran. The soldiers who had landed, seeing a white-bearded old man running toward them:

"Halt!"

they shouted. The old man did not stop; he shouted:

"I'm a Turk, my sons, I'm a Turk."

"..."

The soldiers waited for him to come near. When the old man reached the Turks, he seized the first one in front of him and began to kiss him. Tears were streaming from his eyes. All who saw him were moved. When his excitement had calmed a little, they asked him:

"How many years have you been a captive?"

"Forty!"

"Where are you from?"

"From Edremit."

"What's your name?"

"Kara Memiş."

"Were you a captain?"

"Yes..."

The soldiers around the old man were thrown into confusion. A cry went up. "Tell the Bey!... Tell the Bey!" they were shouting. They took the old man by the arms. They flew him like a bird to the water's edge. They put him in a boat. They took him up onto a large galley. There was no one among the soldiers who did not know the tales of him, who had not heard of his fame. He stood a while on deck. With joy, at seeing the compatriots he had longed for for forty years, he was bewildered, dazed. They pulled a pair of breeches onto his legs. They threw a kaftan over his back. They put a turban on his head.

"Come on, to the Bey!"

they said. Together with the soldiers who had brought him to the galley, he walked toward the stern of the great ship. He stood before a big man with a black, sweeping moustache, wearing iron and steel armor over his gold-embroidered clothes.

"Are you Captain Kara Memiş?"

"Yes!" he said.

"Are you the one who passed through the places where Hızır, peace be upon him, passed?"

"I am."

"Are you telling the truth?"

"Why would I lie?"

"Bare your right arm, let me see!"

The old man drew his arm out from under the kaftan. He rolled up the sleeve. He held it out to the Bey. On his upper arm was the deep scar of a wound in the shape of a cross. He had received this wound while carrying off his wife from an island whose night lasted six months. The Bey seized his hands. He began to kiss them.

"I am your son!" he said.

"Are you Turgut?"

"Yes."

"..."

The old captive had fainted from joy. When he came to, his son said to him:

"I'm going ashore to fight. You stay on the ship and rest," he said.

The old hero would not accept:

"No. I'll go into battle with you."

"You're very old, father."

"But my heart is strong."

"Rest! Watch us!"

"For forty years I've longed for a fight."

His son:

"You'll be hit! You'll die longing for the homeland!"

he said, wanting to leave him on the ship. Then Kara Memiş drew himself up like a tiger suddenly grown young. He could not keep still. He asked for a shield and a sword. Then, pointing to the banner fluttering at the stern of the ship:

"If I fall a martyr, cover me with this! Isn't the homeland wherever the red flag flies?" he said.$kitap$, 727) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 5, $kitap$The Martyr Who Would Not Give Up His Head$kitap$, $kitap$"...The truth is this: were there not
such warriors among those fighters of the faith,
how could one have stayed and rested so near
to Szigetvár, with infidel fortresses
on all four sides — let alone
ventured into such a battle..."

Peçevi, p. 355

Tomorrow was the eve of the feast. The white sacrificial sheep, made ready for the festival of the day after, were grazing around the little palisade of Grijgal. Opposite... Half a mile away, the fortress of Szigetvár, saved from Toygun Pasha's last siege by the fury of a mad winter, stood pitch black like an extinct volcano. The weather was foul. Heavy masses of cloud the color of mouldy iron crushed the horizon... Flocks of crows passing right over the fortress cawed bitterly, as if they were carrying some secret black news. Kuru Kadı, who had been standing on the rampart to the right of the palisade gate as calm as an ownerless shadow, stirred slowly; since mid-afternoon he had been thinking under the damp wind, looking at the leaden towers far away, gliding in vague mists. All of them were in Turkish hands. Only that Szigetvár...

Like an indestructible dam of death, it blocked the road to the "Red Apple." It was as if these ill-omened crows all poured out of its embrasures, filling everything with din with voices like the ugly curses of an incomprehensible tongue. Kuru Kadı sighed. Then he said "Ah..." He shook his big head with its jutting forehead, which sat on his thin, nervous neck like a stone mace. He pushed back his green turban. He rubbed his wet eyes. Until now, though he was no soldier, he had taken part in every battle. If he had a few thousand Janissaries and four or five cannons... taking that fortress in a single night would be nothing at all! Now, indeed, he was on his own. He could do as he pleased. The commander of the palisade, Ahmed Bey, together with the other frontier lords, had joined Toygun Pasha's army and gone to conquer Kaposvár. After Kaposvár, when the army besieging Szigetvár, forced by the merciless winter, put off the capture till summer and went back to Buda, he had not returned to his palisade with his soldiers either but had stayed with Toygun Pasha. Today he was six miles from Grijgal. Only Kuru Kadı had charge of the palisade; he puckered his dark, thin face: "A palisade, a palisade... But how many men with cannon and musket?" he said. Ahmed Bey had taken all the young fighters with him. Those in the fortress were nothing but the weak, the watchmen, the sick and old sipahis. They were one hundred and thirteen men in all!!! The enemy, it seemed, was wary of the other palisades. Otherwise they would not leave this place alone; they would surely try to take it. He bent over a little. He rested his elbows on the cold, finely mossed rampart. He looked down. Two or three soldiers were walking among the white sheep. One of them was teasing a big ram he stood facing, touching its head and making it butt. The others, hands on their weapons, were watching this game. He shouted:

"Stop playing with that animal..."

The soldiers raised their heads toward the voice coming from above. They were all wary of Kuru Kadı. He was an extremely stern, extremely fussy, extremely nervous man. He was something almost like a madman. From morning till evening he prayed, chanted the names of God, and at night never slept. No one in the fortress had ever yet seen him lie down and sleep. Governor Ahmed Bey called him "our bat." There were even some who took the poor man's illness, called "insomnia," for a sign of saintliness. He shouted again:

"Come on, it's getting dark now, take them inside."

The soldiers began to gather the sheep. Kuru Kadı's elbows hurt. He straightened up. He looked at Szigetvár again. The lake above it covered the ground like a dirty copper plate. The crows passed in a tangle, like a sack of live coals emptied into the air, cawing with sharp, shrill voices that shattered the silence. He felt a heavy grief in his heart. "Let it be for the good, God willing..." he said. He felt so oppressed... Hands behind his back, head bowed, looking with unseeing attention at the black paving stones he trod on, he walked slowly. He disappeared down the narrow steps of the staircase, which looked like a deep well of darkness.

... On the morning of the eve, while everyone was asleep, he, as always, was awake! At the stone trough in front of the prayer room, bent double, he was renewing his ablution. The departing night had not yet gathered its skirts out of the shadows. The oil lamp hanging in the arch of the door that opened onto the garden made the walls tremble with its dim light.

"Hey, sergeant!... Hey!..."

He put down the ewer. He pricked up his ears. It was the voice of the sentry in the tower. Sleeves rolled up, feet bare, a skullcap on his head, he ran upstairs at once. On the stairs he met the sergeant. He pushed him aside. He went on. He rushed up beside the sentry:

"What is it?"

"The enemy is coming out of the fortress."

He looked at Szigetvár, which stood like a black rock in a purplish dusk. Out of this rock a long, still darker shadow was seeping, flowing toward the palisade.

"They're coming for us!.."

he said. He turned to the sergeant:

"Go on, wake the warriors. We'll hold the Feast of Sacrifice today. Run. And send me the gunner quickly."

The sergeant, holding his copper helmet with one hand, ran. He plunged down the stairs. Kuru Kadı looked carefully at the enemy regiment advancing slowly in the distance like a blacker stain on the black earth. He narrowed his eyes, widened them. They were dragging several cannons in front of them too. They were more than a thousand. And the warriors in the fortress? Including himself, one hundred and fourteen men... "But we'll still get the better of them!" he said. Those who woke were running up. He ordered the fortress gate to be barred tightly. He had his turban, his robe, his sword and his musket brought. When the old gunner came, he told him to fire the "warning cannons" at once. This was a custom. A palisade under attack would at once fire a "signal cannon" to call the surrounding towers to its aid.

A little later the enemy was in battle order before the fortress. The cannons, like headless, thick dragon cubs, had turned their black mouths toward the ramparts. They shouted in Turkish:

"We have an offer for you. Will you let our envoy in?"

Kuru Kadı:

"We will. Send him, let him come!"

he answered. The ramparts had filled with warriors bearing shields, muskets and arrows. Two comrades who were the soul, the joy, the good cheer of the palisade were saying odd things as usual, making everyone laugh. Both of them were called "mad":

Mad Mehmed, Mad Hüsrev... These two madmen, who had won an unbelievable fame like heroes of fairy tales through feats beyond imagining in the frontier battles, were Anatolian dervishes who submitted to no order, no rule, no discipline, and had no eye for worldly honor. After every victory, when their commanders tried to give them ranks, robes of honor, jeweled swords and such, they would laugh: "We don't want them; the mortal body needs a shroud. Robes of honor delight the ignorant..." and would accept no wage, reward or praise for their zeal in the cause of the Truth. War was their festival. The moment muskets and arrows began to fly, cannons to roar, swords and shields to clash, they would be carried away, beside themselves; roaring battle cries, they would fall upon the enemy ranks, kindling into living thunderbolts that eyes could not follow.

While Kuru Kadı, smiling, was listening to their arguments and nonsense that made everyone laugh, they brought the envoy to him, and the two madmen fell silent. Everyone was all ears. One envoy knew Turkish. He stated their insolent proposal.

The commander of Szigetvár surrounding the palisade was Kıraçin. He had nearly two thousand fighters with him. He wanted Grijgal surrendered on terms of "quarter." He swore by fire, by light, by the cross, by the Gospel, by the Psalms; he promised that no harm would come to the defenders as they left and went away.
Kuru Kadı:

"Very well!... Go on now. Let us agree among ourselves; we'll let you know our decision in the afternoon!"

he said, and sent the envoy down and had him thrown out through the gate. Then he turned to those around him. He ran his eyes over them. The slight hump of his back drew in:

"You heard, warriors!" he said. "The traitor Kıraçin has realized that we are only one hundred and fourteen men... He has come against us with two thousand. If there are any who want to accept the 'quarter' he offers, let them raise their hands!"

"......."

No one's hand went up.

"Then let us be ready. Come on..."

An uproar broke out:

"We are ready...."

"All of us, all of us..."

"All of us, all of us are ready."

"Our swords and shields are oiled."

"Our arrows are bound."

"Our yataghans are sharp..."

"Today victory is ours."

"Amen, amen..."

Kuru Kadı:

"O Lord of the worlds..."

he said, raising his hands. He was about to begin a prayer. Mad Mehmed planted himself before him with a bare sword. His broad white face, with its sweeping moustache and blue eyes, shone like a newborn moon:

"Leave the prayer, sir," he said; "holy war is better than prayer. Come... Be so kind. Open that gate for us. Cast the fear out of your heart. Here, we are all ready. Let's not miss this chance for holy war that has come right to our feet."

Kuru Kadı's hands fell. Mad Hüsrev too had come up beside his comrade. All the warriors swarmed behind these two madmen. It was as if they had all gone mad at once... All in one voice:

"Open the gate for us, open it..."

they began to shout. Kuru Kadı's large, bulging eyes filled with tears. His face went deathly pale. His long black beard trembled. With a voice as moving as the harmony of a divine elegy, which made even the two madmen tremble and the hair of all the warriors stand on end, he cried out:

"Men of the field! O brave men! For the love of our padishah Süleyman the Warrior, listen to these words of mine. My wish is not to keep you from holy war. Today let life and head be sacrificed... Especially as tomorrow is the Feast of Sacrifice... But see what my purpose is. Today is Friday, and the eve of the feast besides... Today our pilgrims are on Mount Arafat, and the other believers in the mosques are praying for the victory of warriors like us... Does anyone doubt this?"

"No."

"No, never..."

"No."

"Then what is fitting is this: that we too perform our prayers. That we shed the tears of our eyes. That we pray. That we ask one another's forgiveness. Then let us go into battle. Let those of us who remain be ghazis, and those who die be martyrs! Let us be remembered in the world with a good name. Let us gather in the hereafter beneath our Prophet's banner... What do you say?"

"Indeed, indeed."

"Agreed..."

"Very well!"

All the warriors consented. They waited until noon. They performed their ablutions, prayed, cried "God is great," asked one another's forgiveness. Kıraçin's soldiers took the deep hum rising from the palisade they had surrounded for the noise of a debate over the "quarter" they had offered.

Suddenly the "signal cannons" fired from the distant Turkish towers were heard. This meant "We're coming at a gallop!" Kuru Kadı opened the fortress gate with his own hand. The warriors of Grijgal burst out with cries of "Allah, Allah" like a terrible desert storm. The attack came in two columns. Mad Hüsrev led one of the columns, Mad Mehmed the other.

On the plain, a cloud of dust and smoke rose from the roads leading to Grijgal. One would have thought many thousands of horsemen were rushing to the rescue. The enemy, seeing this, was confounded. He realized he was caught between two fires. Yet those approaching in the dust and smoke were only five or ten warriors.

... The rout began.

The bands of Mad Mehmed and Mad Hüsrev were closing tightly around the enemy so that none should escape. Kuru Kadı had thrown off his robe. Sword in hand, he was walking behind the warriors he urged on. Mad Hüsrev had plunged like a drunkard into Kıraçin's regiment, cutting, cutting... With unbelievable speed he caught up with those who fled and cut them in two.

Kuru Kadı's eyes looked for Mad Mehmed.

He looked and looked.

He could not see him.

Was that him? His heart leapt into his mouth. Behind the column that had mingled and seethed in the enemy line, a huge body lay stretched on the ground. It was about fifty or sixty men's length away from him. A knight on a tall black horse was thrusting a long lance into this outstretched body. He did not stop. He went forward. As he ran his foot caught on a stone. He was rolling over. His sword flew ahead. At once he gathered himself. He got up. He picked up the sword that had fallen. He straightened. He looked toward where he would run. The knight had dismounted and severed from the body the head of the martyr he had lanced. In an instant, with the head he had cut off in his hand, he leapt again onto his horse, which reared like a black demon. He was going to flee... As Kuru Kadı ran with all his strength to reach him, he saw that ahead on his left Mad Hüsrev was waving his shield, shouting at the top of his voice:

"Mehmed, Mehmed!.. You gave your life!.. Don't give up your head, Mehmed!.."

This cry was so terrible, so moving, so burning that... Kuru Kadı, crying "Alas, so it's Mad Mehmed!", stood rooted to the spot. The moment he stopped, at that very instant, he saw the beheaded martyr he had come within about forty paces of leap up from the ground. His breath caught. He was astounded. This headless body was running as if flying. It caught up with the armored knight who was carrying off its own head. With its hand it struck such a blow that... The accursed one at once tumbled head over heels from his tall horse. The head he had wanted to carry off fell from his hand to the ground. Mad Mehmed's headless body bent down as if it were alive. It picked up its own severed head from the ground. At once it stretched out right there, like a weary hero. No one but Kuru Kadı had seen this! Everyone was chasing the fleeing enemy. Only Mad Hüsrev

shouted: "Bless you, O hero!" Then, running toward Kuru Kadı, he asked:

"Well, did you see this young man?"

"....."

"Didn't you see?"

"....."

Kuru Kadı could not utter a sound. The marvel he had seen froze him. He remained standing bolt upright where he was. It was as if he had died. Mad Hüsrev shook him hard.

"What are you standing there for, my friend! What's the matter with you, come on, to battle... The enemy is fleeing." Mad Hüsrev's rousing gave Kuru Kadı new life. Crying "Allah, Allah," he rushed forward. He joined the fighters of the faith.

The battle lasted until evening.

As "night spread its black hair" over the bloody face of the battlefield, the crier's

"Warriors, to the fortress!..."

call was heard. Kuru Kadı, his sword dripping blood among the returning warriors, stayed outside with a few sipahis. He had the wounded carried in. He had the martyrs counted. They were exactly nineteen heroes... The enemy had left sixty-four corpses and carried off all their other dead. Kuru Kadı had not eaten since morning, had not drunk water, had not stopped to rest... He had the martyrs he had gathered piled up in the square in front of the fortress. He found the body of the martyr Mad Mehmed himself. It lay calmly, as if asleep, its severed head under its arm. He had it buried right where it lay. Then he sent away those with him. He knelt at the head of this fresh grave. He began to recite "Yasin" from memory. There was no one outside; only, far off, the sentry at the palisade gate was walking about. As Kuru Kadı recited, he saw the grave before him suddenly blaze up with green light. His voice failed. He could not move his lips. His jaws locked. Within this green light, a white-winged angel embracing Mad Mehmed's bloody neck was both stroking him with hands of light and kissing his open forehead. This warm, green light grew. It overflowed. The whole world was left within this light. Kuru Kadı's eyes were dazzled. His soul burned. He lost consciousness.

His comrades, who were seeing him sunk in such deep sleep for the first time, lifted him by force. They took him under the arms:

"Come on, the gate's going to be shut," they said; "go inside."

Kuru Kadı's tongue was tied. He could not answer. Swaying like a drunkard, he entered the fortress. He was still trembling. Inside the palisade, passing Mad Hüsrev's quarters, he stopped. He listened, to see whether he was weeping or moaning... No, the Madman was briskly currying his horse, clink clink, singing a cheerful folk song. He called out:

"Hüsrev!.."

"Sir?"

The door opened. Curry comb in hand, sleeves and trouser legs rolled up, head shaven — Mad Hüsrev... Before Kuru Kadı could ask anything:

"Did you see Mad Mehmed's bliss?" he said.

"Did you see it from here too, as I did?"

"'Nothing is hidden from one who has eyes!'"

He slammed the door shut. He started his song again.

Kuru Kadı could hardly wait for morning in the palisade. Before the sun rose he ran to Mad Mehmed's grave. From then on he spent all his days at the head of this grave. He became its constant visitor. He had a great stone carved. He had it inscribed. He had it set up at its head. He even wanted to lead his congregation in the five daily prayers at the head of this grave. From then on, whatever need he asked for, whatever he wished, he obtained.

In Grijgal and in the neighboring palisades they were saying of Kuru Kadı, "He's gone mad." He lived at every moment in an endless rapture, a boundless longing, a restless excitement, like an eternal drunkard who has drunk the wine of "everlastingness." But just as "the sea will not fit into a bowl," his great secret did not fit into his soul. It overflowed. He began to tell everyone about the marvel he had seen on the day of the sally. He even went further: in the language of the "Mevlid-i Şerif," which he recited very well, he wrote down what he had seen that day. He composed an epic of hundreds of couplets.

But then his former rapture suddenly vanished. A thick darkness filled his soul. A bitter heaviness settled on his heart. He could no longer see the divine bliss that Mad Mehmed enjoyed in his grave of green light. This deprivation drove him mad. He stopped eating and drinking. One day, as he was again wandering in the fields, wretched, he came upon Mad Hüsrev. It turned out he too was out walking. With the bow in his hand he gently touched Kuru Kadı's back.

"Fool," he said, "why did you tell people what you saw? If a man puts into words what he has seen, he loses the state he has gained. If you had kept silent, you would have witnessed the miracle you saw until you died..."

Kuru Kadı fell to his knees and began to weep:

"I am so wretched," he moaned; "be kind. Come, wake me from the sleep of heedlessness. What is the wisdom of those things I saw? What is this awe, this majesty in which I lost my mind? Did anyone but you and me see it?"

"There is one more who saw. That 'soul' is not seen by everyone."

"Who is it?"

"You cannot know..."

"Why did the two of us see it when others did not?"

"It is the glad tidings of martyrdom! We will both surely fall as martyrs!.."

Kuru Kadı became more and more such a vagabond, so wretched, so ruined that... Even Governor Ahmed Bey, who loved him so much, could not bear his state when he came back from Buda. In the end he was forced to send him back, saying, "This is a man possessed. No use can be made of his service in the palisade." A good deal of time passed. Not only on the frontier but even in the fortress of Grijgal, everyone forgot Kuru Kadı. Only the epic he had written was read and never forgotten.

Twelve years later...

On the evening of the capture of Szigetvár, as the wounded were being gathered, beside the body of the famous hero Mad Hüsrev — torn apart by a cannonball — they found a martyr, tall, white-haired, white-bearded, in a green robe. The big green turban of this martyr, who lay face down toward Mecca, was still intact. He had no weapon on him. Where his wound was could not be seen. During the siege, which had lasted for days, no one had seen such a man. A painstaking inquiry was made. It could never be learned who he was.
This martyr, whom many warriors then took for "a saint come to their aid from the army of the unseen" — was he, perhaps, that old possessed judge of the fortress of Grijgal?$kitap$, 1493) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 6, $kitap$The Mace$kitap$, $kitap$First the sheep of Karaman,
Then comes the trick...
Proverb

The tangled streets of the little capital were very crowded today. Just like a festival in spring... All the women had put on their Sunday clothes with wide white sleeves and gold-embroidered waistcoats, and were growing merry drinking the wine the vigorous men in white breeches offered in full jugs. Young, old, women, children... An endless chain of "Hurrah!" passed through the crowd shouting and swaying, and in a living whirlpool wave, turning and turning, gathered in the palace square. The church bells were booming. In front of the palace gate the brave Boyar horsemen stood waiting in ranks. The famous commander, whose head was spinning quite a bit from the wine he had been drinking since morning, pushed back the visor of his helmet. He rose a little in the heavy stirrups of his horse. He looked ahead. To his first officer beside him:

"They're not in sight yet," he said.

"They're late."

"Yes."

"Why, I wonder?"

"The thickheaded Turks, that's why... What do they understand of protocol and ceremony?"

"And they say 'We are worthy of Byzantium' too."

"Where's the refinement in that?"

"Where?.."

"....."

A thick ring of "hurrahs" that suddenly widened in front of them silenced them both. They tightened their bits. They reined in their horses a little. The commander was looking at the mad, drunken joy of the people who had won their independence, and enjoying it. Half-swooning girls in the arms of cheerful young men kept time with the melody of the bagpipes, shouting the refrain "Long live the prince! Long live the prince!", tipping up jugs in honor of their new ruler, dancing and leaping... Mehmed Bey, who had routed at Targoviste the priest who had worn the last crown of Wallachia, had proclaimed himself sanjak bey a year ago. But the Wallachians had not submitted to this ruler and had asked for help from Zápolya, Count of Zips. And so Mehmed Bey, alarmed at this dangerous alliance, had very quickly given them their rights, their privileges, their independence. The light of the sun rising on the clear blue, cloudless horizon gilded the long lances of the heroic Boyar horsemen. The commander, with a sweet emotion that swelled his armored chest, looked now at the people, now at his soldiers, and touched his spurs to his horse to make it rear. The first officer was not big and handsome like him. A skinny, swarthy thing... His long hair was grey. His beardless face was both thin and wrinkled. The cheerful commander, when the hora dancers had passed, urged his horse forward again.

"We have won a bloodless victory!"

he said. The officer, stroking the mane of his black horse:

"There's no such thing as a bloodless victory!"

he said, shaking his head.

"Why not?"

"I don't trust the Turks..."

"There's no need to be suspicious either! Before we had even officially risen in revolt, they sent word: 'Go and appoint a chief,' they said. We had already set our prince on his throne. And now here they are paying us a 'courtesy' as well."

"Is sending a patent, a banner, a drum and a mace a 'courtesy'?"

"What else?"

"Signs of vassalage..."

The fiery commander raised his hand as if he were going to slap an invisible face. With angry vehemence:

"Never!" he shouted. "We are independent now! The patent confirms our independence. The banner, the drum and the mace are the padishah's gifts to our prince..."

"......"

The officer did not answer. Because he had not drunk as much as the commander, he could still remember the truth about the Turks. He rested his hand on his hip. He sank into thought over his horse's black mane. The church bells were ringing in his brain. The noise of the people had overflowed and, like a flood, beat against the eaves of the palace, making the tall horses of the guardsmen restless and stamping. A horseman forcing his way through the dancers saluted the commander:

"The envoy has left his lodging with his retinue," he said.

"Very well... How many are in his retinue?"

"Three hundred horsemen!"

The officer on the commander's left, hearing the soldier's words:

"Three hundred horsemen?"

he said, turning deathly pale.

"Yes..."

The commander in charge of today's ceremony laughed:

"Those Turks... How small they become when they're in a tight spot. Where's their old pride now? The world has changed. They have no strength in Rumelia. Look, they're treating our prince like a great emperor!"

The first officer, going even paler, asked:

"How do you make that out?"

"An envoy's rank corresponds to the number of his retinue. Look, an envoy is bringing the padishah's gifts and patent with three hundred horsemen!"

"It would have been better if the envoy had brought them alone."

"Why?"

"Just because..."

"But we wouldn't have accepted that."

"Why not?"

"Because it wouldn't befit our glory. Like an order, a favor, a handout... Whereas an envoy with three hundred horsemen in his retinue like this... What does it mean? Do you know?"

"What does it mean?"

"The padishah wants to say to our prince: 'You are my equal!'"

"If only he weren't his equal, and these three hundred horsemen had never entered Wallachia!"

"You've gone senile, Dimko..."

The first officer smiled bitterly. He soured his hairless face. With the dim, absent eyes he raised from his horse's mane he looked at his commander:

"I've gone senile, have I?"

he said.

"In the whole of mighty Wallachia you're suspicious of three hundred horsemen. They're an envoy's retinue... Don't be fooled by their embroidered lances, their fine clothes, their golden saddlecloths, their gold-threaded saddles... They dazzle the eye with their brilliance, but they can't do anything."

"Aren't they Turks?"

"Turks... So what?"

"However ornate their swords are, they still cut..."

"You're a coward! What can a handful of horsemen, three hundred men, do inside a whole great state?"

"......."

The commander cast a glance over his horsemen in front of the palace and the infantry with drawn swords standing in close order around them. Then, making his horse prance, he turned to the officer:

"In this square alone we have more than four thousand soldiers! If the Turks commit any rudeness in the ceremony, we'll drown them all in spit."

The bagpipes fell silent. The noise of the square suddenly stopped. The chains of hora dancers broke up. A wide road opened in the middle. The Turk sent by the padishah was coming on a white horse with his tall turban, the skirts of his long kaftan fluttering on either side. His retinue, trotting behind him with gold-threaded harness and jeweled swords, looked laughing at these people they were seeing for the first time. When they were fifty or sixty paces from the palace, the famous commander of the guards made his red horse rear again and rode forward. He came right up to the envoy. He saluted. He stopped like that. He had the interpreter on foot who ran up to him say:

"Here you will dismount. You will go to our prince's palace on foot."

The modest Turk:

"Very well...," he said.

He got down from his horse. He was a broad-shouldered, medium-sized, dark man with a drooping moustache. The splendor of the dark-green, gold-edged clothes and the jeweled belt that showed beneath his shining silk kaftan did not much suit his thick body. In his manner there was no delicate refinement but a calm soldierliness. The crowded square seemed brimful with three hundred Turks. The commander in charge of ceremony, puffing himself up, made one more demand through the interpreter:

"Your retinue will stay here. You will enter the presence alone."

The Turk asked the interpreter:

"How am I to carry alone the things I've brought from the padishah?"

The interpreter told the commander. He repeated in Turkish the answer he received:

"You will take three soldiers from your retinue. They will follow you on foot and carry the gifts into the presence."

"Very well..."

"Come on."

The commander, making his horse rear, was puffing himself up, bowing to the jolly people who applauded him with "Hurrah, hurrah!.." What a victory this was! Here was a great Turkish envoy coming behind him on foot. When he reached the palace gate he jumped down from his horse. Through the interpreter he explained to the envoy and to the three soldiers carrying "a drum in a leather case, a banner placed in a red bag, a heavy mace" how they were to enter the presence behind him, how they were to salute, how they were to stand in attendance. He drew his sword. He climbed the stone steps in a single bound. He crossed the great corridor. The men of the new court were swarming at the doors to see the Turkish envoy. The envoy walked swaying his big turban! His steps were both slow and heavy. He smiled at those around who were looking at him and returned their greetings. His big black eyes were very merry, very bright. His right eyebrow was raised. It touched the edge of his turban. When the commander reached the throne room he stopped and turned. He looked them all over carefully, as if to see whether there was anything in the Turks' attire contrary to protocol. Then with his hand he straightened the envoy's turban, which was tilted far forward. He pushed it back a little. By signs he explained how they were to bow in the prince's presence. Then he drew back the curtain of the high door, on either side of which stood sentries with bare swords. He went in first. He advanced toward the prince sitting on the throne. He bowed to the ground. He drew back. He went out. The envoy and the three Turks were left in the middle... All the Boyar chiefs, the famous warriors, the voivodes were lined up around the high throne. All of them were standing. A raw light coming in through the open windows mingled with this heavy palace silence and gave the crowded hall the air of a deserted temple. The envoy kissed the patent he took from his bosom. He touched it to his head. Then, looking at the floor, he advanced. He held it out to the prince, who sat motionless on the throne like a jeweled statue. In the prince's right hand was a golden scepter. He looked at this paper, which he took with his left hand, as if it were something quite unimportant. Then he handed it to his young chamberlain with a blue plume on his left. The envoy, eyes still on the ground, walked backwards. From the shoulder of the soldier in the middle he took the mace. This was a very heavy, gilded instrument with a shining yellow grip. He walked looking at the floor, smiling. All eyes followed his movement. He came before the throne. Suddenly... with a speed the eye could not see, he raised this terrible mace into the air and brought it down on the prince's diamond crown so hard that...

...No one in the hall could move. They all froze where they stood. They turned to stone. Immediately afterwards the envoy, drawing a great sword from under his kaftan, cried out in Vlach:

"There, you have seen... The rebel who fell for the passion of independence has met his punishment!"

His eyes had flared, his stature had suddenly grown as big as a giant's, his turban had grown pointed, his drooping moustache had bristled. The Boyar chiefs, the armored warriors, the heroic voivodes did not stir, as if lifeless, trembling as they stared at their dead ruler, his head crushed on his throne. The envoy turned to his soldiers in the middle of the hall:

"Hasan," he said, "go and beat the drum at the gate. Mustafa! You give a cry in Vlach. Let the soldiers in the square lay down their arms at once and surrender."

Then to the one holding the banner:

"Come on, run quickly, plant the banner in the square!"

he ordered.

"At your command..."

"At your command..."

they said, and all three ran out.

The people of the palace stood silent, calm, lifeless, like bright, magnificent gilded paintings on dark walls. Still none of them could move.

Before the astonished eyes of those wax-colored faces, this single Turk threw the long skirts of his kaftan over his shoulders. He sheathed his sword. He reached out and took the bloody mace lying on top of the head he had crushed. He put it on the floor. Then he pulled the dead man down from the throne. He sat down in his place.

In very fluent Vlach:

"Come now, obey me in the name of the padishah!"

he said...

The rich Boyar chiefs in wolf furs, the brave warriors with great swords, the voivodes in steel armor, their tongues tied with the bewildering agitation of a fear whose cause they did not know, trampling on the not-yet-cold body of the man who had been their ruler two minutes before, were kissing the hand of this terrible Turk who had seized all of Wallachia in an instant, with a single blow, and could not look him in the face.

The guards outside the palace were as bewildered as those inside. They could not move for fear. They threw their weapons on the ground and surrendered. Only two men... the drunken commander, who raised his sword at the drummer crying "You're breaking protocol!", and the first officer, who tried to flee at full gallop, had their heads cut off! That's all...$kitap$, 912) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 7, $kitap$The Clipped Moustache$kitap$, $kitap$One must believe the word of that man called Darwin. Yes. Human beings are surely descended from the ape! Because whatever we see, we imitate at once: sitting, standing, drinking, walking — in short, in short, everything…

How many men there are who wear the single eyeglass we call a "monocle" with no need at all. Because the pictures in the fashion albums they look at at the tailor's have a single eyeglass.

Anyway… Let's not drag it out. I am one of the imitators too. I follow every fashion. Six or seven years ago, I saw that everyone was clipping their moustaches the American way; you can naturally guess that I had mine clipped at once. Ah yes, I had mine clipped too; truly, as Darwin would have it, I came to resemble my ancestors.

But at first I was so ashamed that I can't describe it to you. On the first day especially, so as not to run into a friend, I came home by the back streets. The foster girl who opened the door, seeing me like this, let out a terrible shriek. With the agitation of a mare that has seen a wolf, she ran off screaming and screaming. I pushed the door and went upstairs. Heaven knows what the wretched girl told my mother. My mother came to my room. I was holding my mouth as if I had toothache, not showing my moustache.

"Ah, traitor, villain! You are no longer my child!" she said.

She was sobbing and sobbing. Her poor bloodless hands were trembling, and from the violent beating of her heart deep hiccups shook her chest and her head.

"Why, mother dear?" I said.

"Why?" she moaned. "Where's your moustache?"

"Why should I be a villain, a traitor, for clipping my moustache?" My mother began to cry even harder, to hiccup even harder:

"Do you think I don't understand?" she said. "They say it's the Freemasons who clip their moustaches. So you're a Freemason too! May the milk I gave you be unlawful to you! Ah, so you're a Freemason too, and we never knew!.."

Though I tried to explain that I had committed this disgrace purely out of imitation, almost without knowing it, it was no use at all. My mother cried even harder. She did not believe my words. Beating her knees:

"Better I had given birth to stones than to you!.." she was wailing.

Just at that moment, didn't my father come home?.. The foster girl had rushed to tell him too about the state of my moustache. When I saw him come upstairs through the half-open door with his thick walking stick, I trembled. I'd be lying if I said I wasn't afraid. I knew I was done for. My father burst into the room. I was still keeping my moustache covered with my hands. Brandishing his stick in the air:

"Take your hands away, let me see!.."

he shouted. Now things had got complicated. I made up a lie at once:

"Father dear, today while lighting my cigarette I accidentally set one side of my moustache on fire… That's why I had it clipped." But our old man was no fool:

"You can't pull the wool over my eyes," he said. "So all the dandies filling the streets had their moustaches burned with matches, did they?"

I fell silent. I didn't answer.

My father let loose without holding back…

Faced with my father's fury I didn't know what to do; I sighed inwardly, "Better I had cut off my head than my moustache!" My father said his last word: he disowned me and drove me out of the house.

"Get out at once! And don't you ever dream of coming here again… Because even if your moustache grows back, your honor won't…"

What could I do? I had no choice but to leave. I had nowhere to go. I thought of a friend of mine in Topkapı. "I may as well go and stay with him," I said.

I walked toward the tram line. At the corner I saw our sporting friends. When they caught sight of me:

"Bonjour, bonjour!" they all shouted. "Now you look like a man… What was that sweeping moustache?.. Like a Janissary agha risen from the grave!.."

I gave neither answer nor greeting. I walked on. These gentlemen found my calamity, to which my mother and my father had each given their own meanings, most suitable, most charming.

I got on the Topkapı tram. It was nearly empty. I perched in a corner like a culprit. A white-bearded hoca efendi in a striped turban came and sat beside me. I bought my ticket. Now and then I looked outside. My eye strayed to the hoca efendi. I paid attention. He was staring hard at me… My heart leapt. "I hope this one isn't going to declare me an infidel because of my moustache too," I was saying. My heart beat faster and faster. I wanted to get up and get off. I was getting ready. The hoca efendi smiled:

"Bless you, my son! May God be with you!" he said. Now amazement was mixed with my agitation:

"Why, sir?" I asked.

"To see smart young men like you following the Prophet's practice — what a great pride it is for us," he said.

The hoca laughed:

"Why, you've had your moustache clipped, my son," he said. "Isn't that the noble practice of the Prophet?"$kitap$, 365) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 8, $kitap$Consolation$kitap$, $kitap$The stone mansion at the very mouth of the great straight road coming from the west was as quiet as a tomb without visitors. A white-bearded, strange, despondent steward leaning in the opening of its green-painted iron gate was thinking as he looked at the ground, at the tangled vagabond tracks. Behind the deserted windows with their shutters closed there seemed to be hidden a deep, inaudible cry of mourning. The wounded from the rout five weeks earlier who filled the city — horses without cruppers, hungry mules, broken carts, limping soldiers, cavalrymen without shields, Janissaries without helmets, sipahis without lances — dragged their sorrowful reflections for a moment across the high white walls like a passing nightmare of shadows, then, trembling, faded away.

The dead man who lay in this tomb was İskender Pasha, the commander of Erzurum. For weeks he had been sitting all alone in his room, dark as the inside of a dusty coffin, bowed over the prayer rug that hurt his knees. The one he awaited with a mechanical calm, reciting "blessings and peace" upon the Prophet, was the Angel of Death, who was late. Exactly thirty days now... He always seemed to hear a footstep in his ear, and would call his young steward:

"Fazıl!"

"Sir."

"Has someone come?"

"No, sir."

"...."

When the loyal young man pulled shut the door he had opened, İskender Pasha would begin his passionless worship again in the coffin silence that suddenly darkened once more. He no longer had any hope concerning the world. All he wanted was salvation for his faith. True, he was not a cowardly man. But to await a certain death every day, every hour, every minute, even every second... had broken his courage and weakened his nerves. Yes, either his head would be cut off or he would be strangled! Whenever he thought of it, he seemed to feel on the nape of his neck the distinct touch of a cold cleaver. As this distinct touch faded, his own strangled image would appear before him: eyes burst, turban rolled to one side, neck squeezed by a greased noose, slippers come off his feet, silk sash loosened, black tongue hanging from his dark, foaming mouth — a corpse... İskender Pasha's dead body dragging on the ground!

He would tremble, rub his eyes, and begin reciting his blessings and peace again. This bodily image of his approaching end was so vivid, so strong that... he could not even think now of the gardens of paradise, the processions of houris and youths, the Tuba tree, the Sırat bridge that had adorned the pure imagination of his childhood... His mind had stopped. His nerves and his brain were very tired. He could not eat. A fist of lead was stuck in his throat. Only now and then he drank water. When he got up to renew his ablution his knees gave way, and dark red spots flew before his eyes. Sometimes, when he stretched out on the sofa and dozed off, he woke with terrible, mocking dreams. What came after death would not fit into his understanding; it went suddenly dark, like the very idea of nothingness. The greatest truth was this: his own strangled image that never left his eyes! Yes, there was no hope, no hope of rescue at all. His fault was very great. While the Süleyman of the age was waving the Turkish flag toward the walls of Vienna... while many of his comrades with whom he had won glory on the fields of battle, fortunate governors-general, were bringing the noblest enemies to their knees, he had fallen into the ambush of a worthless upstart and been ruined. The Shah's son, İsmail Mirza, had entered Erciş by trickery, razed the fortress, had the head cut off of İbrahim, the fortress guard, the world-famous champion whom the padishah loved so much, then deceived the people of Ahlat with a thousand wiles and invited them to leave the city under "quarter." Supposedly the poor wretches would withdraw and go away freely. Yet the traitor İsmail Mirza, as soon as they came out of the fortress gates, had hacked them all to pieces — children, women, old men... all of them, and had spared not a single soul. Instead of punishing this monstrous murderer, he, with the absent-mindedness of a raw recruit, had tumbled into the ambush laid against him. With him the most renowned heroes — the Beys of Trabzon, Malatya, Bozok and Karahisar — had fallen as martyrs. The aghas of the right and left wings, together with so refined, so precious, so poetic a man as Mahmud Bey, the Sanjak Bey of Biga, had been taken captive, and perhaps beheaded... He himself had somehow escaped! It was a miracle. But if only he had not escaped. What could be as insignificant as an unexpected death? But how terrible this death was when it was expected!

İskender Pasha heard footsteps again:

"Fazıl!"

"Sir."

"Has someone come?"

The steward answered through the opening of the door:

"Some officers have come, sir."

"Send them to the treasurer; let them talk to him."

"At your command, sir."

For a month he had left everything to his treasurer, saying, "We no longer have time to occupy ourselves with worldly cares. It is our time for repentance." Yet the treasurer, who could not ensure the provisions, order and discipline of the broken army, was still obliged now and then to send officers to the commander. The household staff, who awaited their master's fate with a despair as clear as his own, no longer troubled him. Everyone had fallen to looking after his own head. No sound disturbed the grave air of this empty mansion in which the Angel of Death was awaited. A cool, angry wind that blew from time to time beat against the walls and slid down from the roofs, and in the deserted halls the jinn played ball.

But one day, on his prayer rug, bent double with the resignation of a dervish who has reached the mystic path, İskender Pasha wanted to forget his certain death. At that moment he remembered his past. His service as armsbearer to Hüsrev Pasha when he was very young, then as head doorkeeper, then as sergeant passed through his imagination. He had married when he was "middle treasurer." His wife, his children... His children were still very small. Where were they now, he wondered? What would become of them! How he had once won the padishah's favor with the feats he showed in the conquest of the fortress of Van! None of the commanders had dared to stay in that dangerous fortress. He had stayed of his own will and routed the enemy many times. Then, in the region of Erzurum where he was commander, didn't his name make his enemies tremble too? But somehow he had committed an imprudence. He had given leave to the Janissaries and the commanders' retinues that the padishah had sent to this frontier, saying "Not many men can be sheltered in the fortress of Erzurum in winter." He had never thought of the appearance of Mirza İsmail. The soldiers under his hand were very few. There were very few soldiers apart from the commanders and the household troops. And then, that dream he had seen the night before encountering the Mirza... There, he remembered it: as he rode on a black horse along a narrow, bushy path, a snake had appeared before him. This snake stuck out its forked tongue at him and slipped away among the bushes. He jumped down from his horse, ran, caught it. But as soon as he caught it, his hands were covered in blood. There was no more snake or anything. In the morning he had told this to the commanders and scholars who came to him, and one

had said: "To catch a snake is to catch poison. It is the image of grief and sorrow."

and an old hoca:

"The Shah's son is probably coming against you. God willing, you will catch him..."

had interpreted it.

And he had believed this auspicious interpretation, and when he saw the two regiments the Mirza put forward to deceive him, he had lost his patience, his judgment, his reason, his discernment, and thrown himself upon them. True, afterwards he put his back to the fortress. He fought for hours. Twelve horses died under him. He fought on the battlefield until night fell, until he was left alone. But was war only courage? What was really needed was foresight. While the far-sighted great padishah had assigned so many soldiers to the frontier, he had not understood the wisdom of this measure and had given many of them leave and sent them home. His fault was great!.. Unforgivably great! Only death could wash away this fault...

Again he began to think of his death. Yes, by now the executioner and the palace guards who had set out from Istanbul must probably be very near. What remedy was there but submission to fate? Slowly he sat up. His eyes were used to the darkness of his room, which he never lit. He could see the wide sofa, the ablution basin and ewer standing in the corner. Thin lines of light shone around the window shutters. He got up. And, trembling, he drank a few sips of water from the little jug on the cupboard shelf... Then he stretched out on the sofa. He called his steward:

"Fazıl!"

"Sir."

"Come in."

The young man in a long, narrow robe and a squat felt cap came in:

"At your service, sir?"

"It has become known to me that those bringing our edict have come very near. Keep watching the road. Wait. When you see the horsemen on the road, come at once and tell me. If I am asleep, wake me, so that I may perform my ablution. So that I may stand to prayer. While I am sitting in the tahiyyat, let the executioner carry out the order he has received. Tell the guards. This is my last wish. Let me see none of them. Do you understand, my son?"

"I understand, sir."

The young man was sobbing. İskender Pasha closed his eyes. When the steward went out, the room's old coffin silence darkened again like a night of calamity with no morning.

One day, toward evening, in this gloomy darkness, as İskender Pasha was repenting and asking forgiveness, the steward came in through the door. He could not open his mouth:

"......"

"What is it, my son?"

"......"

"Say it..."

"... They're coming!"

There was no need to ask who was coming. He knew.

"Very well," he said, "carry out my last wish exactly... Don't let them interrupt my prayer too much. Let them do whatever order they have received. I am with God."

The young man took his benefactor's hands. Weeping, he began to kiss them:

"Forgive me whatever I owe you, sir."

"I forgive you, my son; may you, God willing, attain your wish. Don't make me talk now... Come, open the shutters of these windows."

The weeping steward opened the shutters that had been closed for weeks. Raw light poured in. In the distance, ahead of the dust and smoke they raised, some cavalrymen were galloping. The Pasha already had his ablution. He stood up on his prayer rug spread toward Mecca. He turned his head to the right. He looked at the opened windows. He was seeing this blue sky, these white clouds for the last time. He raised his weak hands to his ears; he forced himself once more to forget whatever was in his mind concerning the world and all that is not God. Inwardly he said, "Let me be with God!" He recited the suras, bowed, prostrated. After praying two rak'ahs he stood to prayer again. While reciting, he heard against his will the sound of hooves and the clanking of swords.

"... They were coming upstairs!"

The slightest patter grew in his brain with noisy echoes. He heard his steward's whispering voice like a roar. He was telling them his last wish:

"Don't interrupt his prayer."

"All right, all right."

"Whatever order you've received, do it at once."

"Very well, very well!"

"He's here! Come..."

The door behind him opened. He felt all his blood, burning his body as it drained swiftly from his veins, pooling in his choked chest. He was going to suffocate. He could not breathe. He was sitting in the tahiyyat. As he said "I bear witness that there is no...", he wanted to raise the index finger of his right hand, which had turned to stone on his knee. He spent the last effort of his consciousness. He could not raise it. He had no strength. He could not recite the rest of the tahiyyat. His jaws locked. His eyes were going dark. His heart stopped. It could not even tremble. But... what's this? With his heart beginning to beat again, a poisonous fire spread through his whole body. He was burning all over. He was going to fall. Before falling, with one last effort, he gave the salutation:

"Peace be upon you and the mercy of God..."

He turned to his left too. Then, looking nowhere, he closed his eyes:

"What are you waiting for, go on!"

he said, breathing out his last breath.

". . . . . . . . ."

"There are favors for you from our padishah, with an imperial rescript, my pasha!"

". . . . . . . ."

A voice he did not know!... Turning his head back, instead of seeing a swarthy demon with a bare sword or a noose in his hand, he saw four sergeants in red clothes, shawl sashes and gold-embroidered caps. One was holding in his arms a big gold-embroidered bundle like swaddling. In the second one's hand, a golden sword... He glanced at the third: a jeweled mace... The fourth sergeant walked forward. He came up beside him. He knelt. He kissed the red bag he held in his hand. He touched it to his head. Then he held it out to him. The pasha, seeing no sword and no noose, was bewildered. He snatched the bag held out to him with a dazed haste. He kissed it quickly. He touched it to his head, broke the wax, opened it. He recognized his padishah's handwriting:

"... May your face be bright in both worlds. The Shah's son and his army were no match for you. You proved your worth. And you did not fall short in valor. Victory and defeat depend on the will of God. Keep your heart at ease..."

He could not believe his eyes. He was going to die of joy. The padishah recounted his former feats of heroism, consoled him for the calamity of defeat he had suffered, and wrote that, so that he should not grieve, he was bestowing on him a robe of honor, a golden sword and a jeweled mace. When he finished this sublime letter of consolation, this just, this great, this sacred imperial rescript, İskender Pasha felt so light that... he rose to his feet like a feather. His tall frame was as straight as a steel column. His yellowed cheeks at once flushed. In his big blue eyes a flame of life was kindled. The sergeant had letters from the other viziers too. He took those as well. He opened them one by one. He ran his eyes over them. All of them, by the padishah's order, were consoling him. He had the gold-embroidered bundle, the golden sword and the jeweled mace laid on the sofa.

To his steward:

"Fazıl, settle the aghas in a room. Let them rest; we'll speak with them tomorrow," he said.

The steward too went out behind the finely dressed sergeants, who saluted him bowing to the ground. The lifeless İskender Pasha of two minutes before had suddenly come back to life. Left alone, he smiled. He stretched. He yawned. Slowly he walked toward the sofa. He opened the bundle. A heavy, gold-embroidered, purple robe of honor with diamond buttons... He reached out and took the sword in his hand. Its hilt and scabbard were of solid gold. He drew it and tested the iron of the blade with the thumb of his left hand. Then he turned his head toward the bright window. On the horizon, at the very end of the road, the half-set sun stood just like the gate of paradise come near. He looked and looked: within this sublime gate he seemed to see, with its slender lances and its banners, the great army whose march the imperial rescript spoke of. This army would shed the lights of justice on arrogant Iran in the midst of manly Turan. All his hair stood on end. His eyes filled with tears of joy and excitement. Yes, tomorrow, without doubt, he too... he too, together with them, would wield this sharp, gold-hilted sword he now held in his hand for the sake of the right, for the sake of the truth!$kitap$, 1145) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 9, $kitap$The Haunted Mansion$kitap$, $kitap$Sermet Bey turned to the watchman behind him:

"Here's another empty mansion..."

he said.

A white, elegant building in front of a small pine wood. It shone so brightly it dazzled the eye, as if it were made of marble. Wild weeds had overrun its flower beds. On the iron gate of its garden hung a big "To Let" sign. The watchman shook his head:

"Pass on, sir, pass on!... That place isn't for you."

"Why, my dear fellow?"

"Take the house I showed you a moment ago. It's small but very lucky. Whoever lives there has a baby boy."

"How can twelve of us fit into five rooms! Let's look at this one, this one... It's just right for us..."

The watchman again, with a decisive gesture:

"You can't live here, sir..."

he said.

Sermet Bey could not take his eyes off the mansion. It had wide balconies on every side. You would think it was leaning on its foundations. It was as broad and low as a white Austrian hen sitting on her eggs. For twenty years, ever since he had had a wife and children, he had always dreamed of a nest like this. With nervous impatience:

"Why can't we live here?" he asked.

"Sir, there's a fairy in this mansion."

"What fairy?"

"A plain fairy! It comes out at night. It gives the people in the house no peace."

Sermet Bey was not one of those who believed what they saw with their eyes and heard with their ears. Unless he grasped something firmly with his hand and felt it, he would not judge that it existed. In his opinion the eye and the ear were each a hollow of lies. Lies always came in to us through these four doors. But the hand... But touch never swallowed a fib. All superstitions and false beliefs ran to the eye and the ear to attack our brains. He laughed.

"The fairy can't do us any harm!"

he said. The watchman looked at Sermet Bey's face as if he had heard a blasphemy.

"Everyone who moves in says that at first, but no one stays a month."

"What's it to you? Come on, let's look round this place."

"The owner has the key."

"Who's the owner?"

"The owner is Hacı Niyazi Efendi. The one who lives in that mansion next door..."

"Come on, let's get the key."

"All right, but..."

They turned. They walked toward an old house painted with red ochre, of which only the roof of the upper floor could be seen among the thick trees.

On the way the old watchman briefly told the history of the white mansion. For ten years those who moved in had not been able to stay more than a month. First the fairy appeared, then it threw big, big stones, and finally it came and broke the windows, and gave the people inside no peace at night. Two of the tenants had had heart attacks, the foster girls of three had been struck down, and the wife of one had miscarried her six-month child from fright. They passed under the flowering almond trees in whose shade sheep were grazing. They knocked at the green door of the red mansion.

Hacı Niyazi Efendi was a former official of the religious endowments. After the Constitution he had retired from the office with a pension and begun to make his living buying and selling houses. But he was a very honest man. Though he sold perhaps a hundred houses a year, he would not palm off his own haunted mansion on some simpleton customer from outside who didn't know Chania from Konya: "I fear God, why should I?" he would say. He never concealed that his mansion was haunted. He opened the door himself. The watchman said that Sermet Bey wanted to look round the house:

"Very well, please come!" he said.

He led the way. They went through the garden. In the street, Hacı Niyazi Efendi took a brass key from the pocket of his yellow homespun robe. He opened the garden gate. To Sermet Bey:

"This key opens the mansion too."

he said. They walked on; the garden was indeed somewhat wild. From neglect it had turned into an untrodden ravine. In the little pine wood behind the mansion there was a wild silence too. The watchman did not go into the mansion. He stayed at the door. Sermet Bey went round with the owner. There was nothing at all to be said against the decoration. The ground floor was all marble. Cistern, bath, well, henhouse, stable... All complete.

"How much is the rent?"

"I'm not asking much. A hundred and eighty lira. But I want three years in advance."

"Why?"

"Look, sir, here's why: my enemies have spread the fairy talk so that the mansion stays without tenants. The moment someone moves in, everyone starts the fairy propaganda for free. In the end the tenants think they've seen the lies they've heard. For instance, in the middle of winter they leave the mansion on my hands and clear off. Worse still, those who leave join the propagandists too. If it goes on like this for two more years I'll neither be able to sell my property nor find a tenant."

Sermet Bey asked:

"How long has your mansion stood empty?"

"Well, so far hardly at all... But whoever moves in gets carried away by the neighbors' talk. Doesn't stay long. Takes fright and runs off."

"I won't take fright."

"God willing."

"But three years in advance, that's a bit steep..."

"What can I do, sir. I've been burned. If you like..."

Sermet Bey had liked the mansion very much. And the rent was cheap too. These days they were asking a hundred and fifty lira a year for three-room hovels.

That very day they drew up the contract. Five hundred and forty lira, the rent for three years, was to be paid in advance. After they left Hacı Niyazi Efendi's house, Sermet Bey took out the watchman and gave him a twenty-five-kuruş note as a tip. The watchman:

"Your money's wasted, sir," he said. "You won't be able to stay three months, let alone three years."

"You'll see."

"We'll see. Hacı Efendi takes three years in advance like this from everyone who moves in, but not one of them can stay a single summer. And the money they paid is lost too."

A week later Sermet Bey moved into the mansion with his large family. He was a true man of pleasure. Every night music and merrymaking, eating, drinking, enjoyment and fun went on in abundance. There were always four or five guests from among his relatives, men and women. Sermet Bey was from Turkey. But he had adopted the Europeans' maxim of "Toil by day, pleasure by night." His children went to school. He had placed his daughters as clerks in big commercial houses. His wife gave piano lessons at girls' schools. The only one in the house who didn't work was his seventy-five-year-old mother. She looked after the kitchen, the servants and so on. They ate dinner close to midnight, never sat up after dinner, and went straight to bed. Not fifteen days had passed. One night a scream broke out from the ground floor. The maid Artemisia ran upstairs shrieking at the top of her lungs. She announced that something white was walking about among the pines at the back.

"It just looked like that to your eyes!"

he said. They didn't believe the other servants who had seen it either. Children and all, they went out onto the balcony of the back room. They saw the white ghost that Artemisia pointed out with her finger. It was standing under the trees as if looking at the mansion. Sermet Bey rubbed his eyes:

"Well, I'll be blowed!" he said. "Look at the power of suggestion!"

His wife, his daughters and his children went deathly pale with fear. His eldest daughter:

"What suggestion, father dear! There it is in front of us, don't you see?"

she said.

"I see it."

"Well then, what do you mean by suggestion?"

"Ever since we moved in here, have we heard anything but fairy tales? Everyone who came said something. Now, under that influence, all of us together are seeing something that doesn't exist."

"That's impossible."

"How is it impossible?"

Sermet Bey told how the conjurer Casanova had shown a whole theater audience the time on the watches in their pockets wrong, and so on. "Our eyes see the lies that come in through our ears," he said, "but we don't lay our hands on the thing we see. It vanishes at once." Then he stood up. He paid no attention to his wife forbidding him and so on. He dashed into the garden to lay his hand on the apparition. He went toward the pines. But the apparition fled. It vanished. That night no one in the house but Sermet Bey could sleep.

... Now they saw this apparition every night. When Sermet Bey went out to touch it, the apparition fled. They seemed to get somewhat used to it. But one night while they were all asleep a terrible jolt shook the mansion. They ran to the balconies. They could see nothing. In the morning they found an enormous stone at the foot of the dining room. Sermet Bey's mother began to say to him: "If you don't get us out of this mansion, I won't forgive you what I'm owed." Living two months for five hundred and forty lira... That was not something that suited Sermet Bey. But every other night big, big stones gave the household no sleep and left them all in agitation. Every time, Sermet Bey went after the apparition, and could never manage to lay his hand on it. The neighbors who heard that the stones had begun were saying: "If you don't leave soon, it'll break your windows too." Sermet Bey, remembering the clause in the contract that "On leaving, all repairs are the responsibility of the tenant," was even more annoyed and thought of doing something before the window-breaking period set in. Slowly his own conviction began to waver too. At last they decided to leave. But they couldn't find another house. They began to hear a thousand more stories about the mansion. Supposedly this place had been a cemetery long ago. Where the kitchen was, a five-hundred-year-old saint lay buried... Sermet Bey, in spite of the stones thrown and the windows broken, still did not believe in the fairy. This fairy always fled into the pine wood and vanished there. One day Sermet Bey thought of hiding in the pine wood and suddenly confronting the fairy, or of going quietly up behind it and touching it. No one in the house agreed to this: "It'll strike you down on the spot!" they said. But Sermet Bey, in spite of his troubled heart, could not for the life of him believe in fairies, jinn and the like. The next evening he went to the grove. He climbed onto one of the lower branches of a big pine. He waited and waited. Midnight came. Those in the mansion couldn't sleep either for curiosity. He could see the poor things walking about on the balconies. Suddenly his heart leapt. The apparition had appeared.

Though he knew for certain that when he touched it with his hand it would fly off like a shadow and vanish, Sermet Bey's knees began to tremble all the same. Inwardly he said: "I'm not afraid, but my body is afraid!" He jumped down quietly. He walked behind the apparition. The lines of its shape could be seen very distinctly. The ghost didn't hear him coming at all. He slowly stretched out his hand. He touched the white body. The apparition suddenly took a terrible fright. But it did not vanish. It turned, and seeing Sermet Bey, began to run away as fast as it could.

Sermet Bey had understood at once that this apparition was no fairy or anything, since it did not vanish when touched. He did not let it go. He chased it. He caught it as it was climbing a plank leaning against the low wall at the end of the pine wood. He was very strong. The apparition, realizing there was no resisting, gave up struggling. Sermet Bey:

"I'll show you how to make fun of people!"

he cried, hoisting the poor apparition onto his back. He dragged it toward the mansion. He shouted:

"Bring a lamp, let's see its face."

"..."

The people of the mansion had come down to the garden gate.

"It's a man, the rascal! Didn't I always say there are no jinn or anything in the world?"

The apparition would not let the white sheet go from its head for anything. Sermet Bey pulled it off by force. They were astounded to see Hacı Niyazi Efendi, his beard tangled with his moustache. The poor wretch was covering his face with his hands so as not to show it. The Damascus-cloth nightgown he wore underneath was torn at the back.

Sermet Bey burst out laughing.

The girls, the children and the servants were dumbfounded.

The old lady

"Why do you frighten the people of Muhammad out of their wits, sir?..."

said. Sermet Bey:

"I know the reason for that!"

he answered. Then he told his eldest daughter to quickly fetch the inkwell and pen and the contract paper from the desk. Hacı Niyazi Efendi, as if frozen, gave no answer to what he was asked and kept his face turned to the darkness. When the contract paper, inkwell and pen came, Sermet Bey:

"Come on now, take the pen in your hand!... If you don't want to be punished for the heart attacks you caused and the children you made women miscarry, write what I tell you and sign it!"

he said. Hacı Niyazi Efendi seized the pen with a mechanical movement. He wrote without hesitation what Sermet Bey dictated word by word:

"I have received in advance from my tenant Sermet Bey one thousand and eighty lira, the rent of the mansion for six years."

"There, that's it!"

"..."

He signed it. This time half wrapped in his white sheet, he went off toward where he vanished every night.

Everyone was amazed that Sermet Bey had been able to live in the mansion for two years. Whenever the neighbors said to Hacı Niyazi Efendi:

"It seems the jinn of your house have migrated to another house. Your new tenant doesn't look as if he'll ever leave!", he would first go pale, then red, and grumble this answer:

"No ablutions, no fasting, no prayer, no supplication... Women and men, children and all, drunk from evening till morning! Good grief, not even the devil could appear to them, let alone jinn!"$kitap$, 996) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 10, $kitap$Spring and Butterflies$kitap$, $kitap$Through the window of the little drawing room, with its thick, heavy curtains the color of a fez, the outside looked like a magnificent, bright watercolor. A pure blue sky. Trees in bloom... Chirping birds... The sea lying still as if asleep... On the far shore, under purple, barely visible mists, the mountains, the groves, the white waterside mansions... And above all of it, flocks of gulls flying like the airy truth of a mythical dream! In the plump armchair before the window sat a very thin, very sallow, very old woman. She had turned her back on the outside as if she were offended with spring and with life. Her dim eyes merged with the shadows in the corners. Opposite her, stretched out on a chaise longue, a beautiful dark-haired girl was reading a book bound in black morocco; through the window came a sweet April breeze bringing the scents of flowers and fields, the whispers of the sea and its waves. For an hour both had been silent, just sitting like that. This old great-grandmother was a full ninety-seven years old. Now and then she turned her eyes, which sometimes left the faint darkness of the corners as if waking, to the young girl reading opposite her, this grandchild of her grandchild... Suddenly she opened her wrinkled mouth, in which three teeth were left. She yawned. She raised to her head a hand as yellowed and stiff as a mummy's limb. She touched her hair, which looked whiter under her coffee-colored kerchief. She thought for a moment. She yawned again. It seemed she was about to wake up. The stirring breeze coming through the open window behind her excited her; the sunny chirping of the birds, the scents of flowers and grass awoke in her imagination a distant, eternal dawn, an endless, many-colored morning. Slowly she leaned her hunched back against the chair. She put her hands on her knees and raised her head. She sat up a little. To her grandchild's grandchild:

"My little one, why are you so quiet?" she said. "Let's talk a little."

The young dark girl, without lifting from her book her black eyes, clouded with that eternal sorrow of separation which can never be satisfied in the last Turkish women of the new generation:

"I'm reading, Granny dear."

she said. She was only eighteen. Her careless way of lying on the chaise longue gave her an exceptional grace; her hips, outlined with an artistic clarity under the thin petticoat, looked fuller and wider, her knees more delicate and better proportioned, her legs, so lively and awake among the pink and white shadows of her skirts, plumper and lovelier, her feet smaller. Her bright, elegant, slender hands, shining with a white radiance on the black morocco binding she held, rested on her breasts, which swelled as if they wanted to leap out of her bosom with rebellious haste, as though holding them back. Her thick black hair seemed to give her sad and sorrowful face a delightful, thought-provoking charm. The great-grandmother asked:

"What are you reading, my girl?"

"A novel."

"What is it about?"

"Nothing."

The great-grandmother sank into thought again. She was looking at this beautiful, this fresh grandchild of the grandchild who had grown old and died years ago. This body was the very spring of life. Why did it stand so estranged from the noisy, fragrant spring outside that window behind her, which she herself did not want to see? This April breeze, which excited her, which gave her an irresistible longing for youth, which was as delicious and stirring as the kiss of a seventeen-year-old lover, why did it not cover the girl's unknown griefs, why did it not wake a little smile on her lips, a little flame in her eyes? She asked again:

"Tell me, my little one. What does that novel say?"

The young girl raised her large eyes. She lowered the book onto her knees. In a gentle tone:

"Granny dear, it's just a French novel..."

she said. But the great-grandmother was curious; she absolutely wanted to understand:

"What is its name?"

"Désenchantées..."

"What does that mean?"

"It means 'Women deprived of joy and happiness.'"

"And who are they?"

"Us... Turkish women..."

The great-grandmother thought. She was now looking with great sorrow at her grandchild's grandchild, who was smoothing her black, shining hair with her left hand; this girl was just like some poor wretch who had been through great mournings and seen disasters.
She never laughed, she was always melancholy. Ah, it was these books that poisoned them, that made them wither. That left them strangers to spring and to happiness. Suddenly she felt a pang in her heart. She pitied this young, this beautiful girl. She pressed her trembling, withered hands on the arms of her chair. She rose a little, as if angered:

"Women deprived of joy and happiness, Turkish women?" she said. "No, no! Turkish women were never deprived of joy and happiness. The ones deprived of joy and happiness are you. The women of today... You've been spoiled. You haven't taken after your grandmothers. Ah, we!... How happy we were when we were young. Spring, this spring behind me, used to drive us mad with joy. Now you don't see these things; you fall upon these poisonous books, you darken, you wither, wither, and become peevish, wretched, unbearable creatures."

The young girl smiled. She always listened to her great-grandmother's angry reproaches like this, and sometimes argued with her.

"Didn't you ever read, Granny dear?" she asked.

"We read. Noble and rich gentlemen taught their daughters Persian and had them take lessons from Jami. They had them read the 'Tuhfe-i Vehbi.' We learned the ghazals of Fuzuli and Baki by heart. We understood the Masnavi. We made perfect rhymed prose and rhymes, held verse contests with our husbands, and made them marvel at our memory, our wit, our quips. In those days the greatest praise for a woman was: 'Learned, cultured, a poet, wise....' Now you grow up in the hands of European governesses, you don't know the beauties of your own language, you learn other countries' other things. The more you try to resemble them, the further you move from your own selves, you come to hate everything around you, and you truly remain deprived of joy and happiness. Ah... Throw that book away!"

The beautiful dark girl smiled again:

"All right, Granny dear," she said, "suppose I throw this book away. Suppose I don't read. Then shall I go mad in this dreary house, which is a perpetual, indestructible prison for us, in the loneliness of this confinement? I read, I amuse myself, I find a little consolation."

"No, my girl, you read, but you can't amuse yourself. If you could see your eyes... As if in a cloud, in a mist! You're getting worse and worse. These books are all poison, all grief..."

"All right, tell me then, if I don't read, what shall I do?"

The great-grandmother began to think; yes, what should she do? Now everywhere had truly turned into a prison. She suddenly remembered her life of eighty years ago; in those days there was a world of women apart from men, which had now completely scattered. That world was very wide. Thousands of women talked with one another, visited one another, enjoyed themselves. They had amusements and pleasures all their own. There was no fashion. Daughters wore their mothers' clothes, granddaughters wore their great-grandmothers' jewels. Gold-embroidered slippers, red cloaks... ah, above all the red cloaks... On the green grass of spring, at the promenades, women shone just like poppies. There was not an ugly one among them, that is, none thin or sickly. Men knew only their own women; after their work they came home early. They created for their wives endless scenes of love and affection. There were no reading rooms, casinos, beer halls, clubs, theaters, café-chantants, bachelor lodgings, none of those places of calamity that separate all these Turkish men from their wives and leave the poor Turkish women in lonely houses like a forgotten watchman. Women lived with their men without fretting; and then they gathered in the great halls of the big ochre-painted houses of those days, in the gardens with their pools and arbors, in orchards, by the seaside, in vast, rare waterside mansions; they enjoyed themselves and were happy. What games, what customs, what pleasures there were, which today are all completely forgotten.

Today there was nothing but the madness and coldness of reading French, of constantly changing clothes, of following fashion, nothing but empty arrogance and a senseless, unseemly claim to superiority. Western ways had entered us like a plague, wiped the blush from our cheeks and the smile from our lips, torn up our cloaks, thrown away our slippers, done away even with our henna, which beautified our fingers by making them shine like delicate coral. While changing our things and our clothes, it had changed our souls too; everything became a lie, everything false, everything imitation. Our traditions died. Happiness turned into a distant fancy, an unreachable daydream. Along with our customs, our joys went out too. Now a bewildered and suffering generation!... A generation that hates everything, sees everything as bad, sees it dark, wretched, sick, beyond any possibility of cure... Ah, the morbid and consumptive surroundings of today...

The great-grandmother's eyes were closing. The swift and sudden comparison of the happiness of eighty years ago with the sufferings of today produced a severe weariness in her mind and made her sorry she was still alive. The young dark girl, gazing absently at this mother of her mother's mother's mother, who was a few steps away from turning a hundred, this great-great-grandmother many times over, was trying to imagine what the happiness of the women of her time could have been. But she couldn't find it:

"You've gone quiet, Granny dear..." she said.

The old woman opened her wrinkled eyes:

"Ah!... I'm thinking of the old days, the old happiness."

"In the old days, in your time, what was there more than today, Granny dear?"

"Much... many, many things..."

The great-grandmother sat fully upright. She thought for a moment as if gathering in her mind what she was going to say. Then she began again. The young girl was looking into the deep, pointed darkness inside her broken-toothed mouth, as if watching the words that came out of it all the more.

"Yes, my little one, there were many things. Everything was pleasure and amusement for us. Everything! Childhood, starting school, putting on the cloak, getting married, giving birth, even growing old... All of these had their ceremonies. Each of these stages in a woman's life became an occasion of pleasure and amusement for many other women. Our whole life passed in merriment. Not a week went by without our seeing a school-starting, a circumcision, a wedding, or a gathering for a new mother. Even our clothes and our henna were occasions for fun. We had our folk quatrains, our songs. We would gather, hold verse contests among ourselves, and on winter nights tell our fortunes from the divans of the poets; even the seasons were a festivity. Each season had its own custom, its own amusement, its own tradition. In the evening we would put white jars at the foot of one-year-old rose bushes that had never yet bloomed, drop our rings and thimbles into them, and the next morning at sunrise take them out again, singing quatrains. There were women who knew a thousand quatrains, none like another, who all winter long found thousands of rhymes for whatever anyone said, without ever repeating one they had already said."

The great-grandmother went on with that untiring activity peculiar only to the jaws of old people who have grown a little senile, drawing out her talk. At that moment a flock of birds had alighted on the branches of a tree near the window. They chirped violently, mixing their sharp cries with the old woman's faint and quavering voice:

"Yes, my little one, we didn't wonder like you, 'What shall we do?' There was no need. We didn't know what boredom was. In short, everything was an occasion for laughter and fun. Spring, for example... Ah, you sit shut up in rooms. When spring came, we all poured out into the gardens. Spring had amusements and traditions all its own."

"Such as what, Granny dear?"

"Such as what? Spring, like every season, was an occasion for merriment. In spring we told the fortune of our whole year, we laughed, we had fun, we played. Ah, that fortune-telling... It was so poetic, so lovely, so delicate. It always came true. We all believed in it."

"How?"

"When spring came and the trees began to blossom, the leaves to turn green, the grass to show its head, our eyes could no longer stay in the rooms. We ran to the garden and wandered about in the middle of spring. The first butterfly we saw was our fortune for the year. We searched for it, we waited for it. We sang quatrains so that the first butterfly would be white or pink, and threw scraps of white and pink cloth onto the branches. We were afraid we would see a yellow or a black butterfly, and oh, what excitement we went through!"

"Why?"

"Because butterflies each had a meaning. Ah, you don't know these things, you don't believe in them. A white butterfly meant happiness and good luck... A pink butterfly, health and well-being... A yellow butterfly, grief and illness... A black butterfly signified disaster, mourning and death. When we saw a white butterfly we were convinced that our luck was bright that year, that we would be happy... Under the spring blossoms we would sing songs in honor of the white butterfly..."

The great-grandmother went on, explaining also the general meanings of butterflies seen in flocks for the first time; she said that flocks of white butterflies foretold wealth, flocks of pink butterflies abundance, flocks of yellow butterflies famine; that the ill-omened flocks made up of red butterflies, which were very rarely seen, were a sure sign of a bloody war, and flocks of black butterflies of an interregnum, of the sultan's death; she drew it out, telling how before great events the women of that time always observed these flocks and gave word to their men. The young dark girl was no longer listening; she had fixed her large black eyes on the blue and white brightness of the April sky seen through the window behind her great-grandmother, and was dreaming. It was true that eighty years ago the women must have been happy. As they themselves, the new generation, read more, understood more, drew closer to men, they moved further from their primitive womanhood, from femaleness; a rebellion, a revolution was kindling in their souls, and the bonds of femaleness that the old womanhood had counted as occasions for pleasure and happiness felt to them like a chain of fire and iron. They looked on their houses, silent and unknown as a private temple, as prisons, and regarded the thick veils of their black çarşafs as crushing, withering, savage, merciless shrouds of slavery. But were they wrong? Since there was no avoiding "progress," and progress meant necessarily changing, necessarily not resembling the old, then the Turkish womanhood of centuries ago could not remain in its primitive, rudimentary state either. It would come out of being a puppet, a doll, out of innocence, in short out of mere femaleness; it would become real woman, would be, if not superior to men, at least equal to them, would become human, human in the fullest sense... She no longer heard her great-grandmother's words, which stretched on among strange fancies like the tales of "sacred history." Through her imagination passed the proclamation of the Constitution a year ago, with its noise, its joys, its speeches, its theaters, its lectures; she seemed still to hear the endless clapping of hands, the nightmare of applause. How happy those days had been for them. For a moment they had hoped they would be freed from this black, tight slavery and attain the rights of human beings. Ah, how quickly this hope had died out, been put out; how, in what a tragic way, this dream had been broken... She thought, she wanted to cry, she trembled. But... But could they not hope for something from the future? Would Turkish womanhood not one day, with its high understanding, with the beauty that had become a marvel through a chance, natural selection of six centuries, with its intelligence, step onto the stage of humanity like a European woman and rise before reverence and adoration?... How much longer could today's resignation go on? The great-grandmother continued her endless tale; the young dark girl dreamed, unable to answer the grim questions mingling with vague fancies in her mind. Suddenly she smiled. Telling fortunes by butterflies... That would be very amusing. What verdict would the beliefs of the old Turkish womanhood pass on the fortune of the new Turkish womanhood? She was curious. She sat up from the chaise longue where she lay. She stood up. The great-grandmother had fallen silent. She was looking with astonishment at her grandchild's sudden rising. She asked:

"What is it, my girl, why did you get up?"

The beautiful dark girl, laughing:

"I haven't seen a single butterfly this spring either. I'll look, not for myself, but for those like me, for Turkish girls, for the fortune of all Turkish girls."

she said, and went up to the window. The great-grandmother rose trembling from her chair.

"My eyes don't see so well," she was saying, "but let me look too, for you all..."

Both were at the edge of the window. On the right the young girl rose up with her magnificent, tall, slender figure; on the left the tiny, hunchbacked great-grandmother stood silent and lifeless like a rotted lump of wax. They were looking outside. All of nature shone with a sweet, warm light that dazzled the eyes. The sun was reflected on the sea and made it look like an eternal, endless river of silver flowing away to other worlds. The small, dark green leaves of the trees trembled with delight, with life, and white blossoms fell onto the paths. The far shore, with its pale green mountains, its purple groves, its white waterside mansions, recalled a land of mirage, a fairy capital. They were silent, looking. They had not yet seen a butterfly. Small swarms of flies appeared over the flower beds and suddenly vanished. A single gull passed swiftly, crying out, as if fleeing a near danger, some unknown evil omen. Birds whose whereabouts could not be seen sang continuously; their chirping seemed to fall from the sky like a lively, ringing rain of light. Suddenly the young girl put her hand to her heart and in a low voice:

"Ah, there..."

she said. Near the window, under the blossoming branches of the tree, a black butterfly was fluttering. She pointed. The great-grandmother, with her dreadful, skeletal finger:

"But I saw that white one before you did."

she said, pointing to a butterfly hovering over the marble pool. The young girl, with one last effort, looked at that one too:

"Ah, Granny dear, you can't see well," she said. "That's not white, it's a yellow butterfly..."

...Suddenly an unknown grief assailed her soul; her eyes went dark. This bright, fresh nature now looked despairing to her; the marble pool resembled the tomb of a young captive queen, the flower beds of the garden the abandoned, flowered graves of consumptive, imprisoned girls. She drew back. She lay down again on the chaise longue. The great-grandmother, too, startled by this spring of yellow and black butterflies that warned her of death, had turned her back again. She sat curled up in her armchair, her hump standing out sharply. The young girl opened the black-morocco-bound book she had never let go of; this book now covered her face completely like a black, huge, dead butterfly. She was not reading; with an inherited, contagious superstition she was almost coming to believe that the butterflies did not lie; that the fortune of the poor new generation, of today's Turkish womanhood, was only disaster, grief and death; that it would never be able to tear its black shroud, never escape the veil; that between the empty, lonely walls of houses it would wither without blooming, like unknown flowers, would die before being born... The past, the false beliefs, were so strong, so terrible, that they prevailed over all understanding, all knowledge, all science, all truth, and broke at its root the imagined theoretical power of the law of change. She was thinking; but these false beliefs, this harsh, stubborn, murderous, violent domination of the past, were not peculiar to the Turks alone, to Turkey alone. A few weeks ago her brother, who was studying in Paris, had written that at the table d'hôte of the house where he lodged there was no meat or butter on account of the fast, and that it would be impossible to find the like of the Catholic madness, the religious fanaticism among families in Paris, even in the Sudan, in the deserts, in the sandy, boundless land of cannibals... Suddenly she remembered that the novelist of deprived women who, like herself, dreamed of other horizons, other happiness, other lives, after speaking of how everything has a limit, had said to the disciple of a great Western writer: "...But there is no end to human brutishness!"

Through the window came a breeze as sad and gentle as the last farewell kiss of a young consumptive lover who dies without being united with his beloved; it brought the scent of fresh wreaths laid on fresh graves, and in the shadows of the room invisible, mournful phantoms rippled...

The great-grandmother's eyes were closing. The weariness that this ill-omened fortune-telling had produced in her old brain had acted on her like a sleeping draught. The young girl... The young dark girl had fixed her eyes on the book; she was not reading; pressing the lily hands that held the book to her rebellious, anarchist breast, she was trying to hold back the revolt of the heart rising from within to her lips, this violent, causeless sob. In the drowsy, shadowy stillness of the room, these two bodies seemed to be two despairing, inconsolable symbols of old and new Turkish womanhood. One, the last specimen of a generation of a century ago, a memory belonging more to death and oblivion than to life... The other, a delicate and insatiable flower of today's century of compulsory and ill-omened progress, of change. In the end, the fortune of both was this closed, lonely room, this magnificent, ornate tomb. The flock of birds that came near the window sometimes burst into a violent chirping, a bright din, then fell silent. The great-grandmother fell asleep. She was snoring now with a faint, feeble death rattle. Her grandchild's grandchild, the young girl, the beautiful girl, the dark girl, was still holding back her sob, lying on her chaise longue as if frozen. The current of the fragrant, flowery spring breeze coming in at irregular intervals through the wide window suddenly brought the black butterfly they had seen a little while before! This black butterfly, in the paradise of bright, magnificent nature, of flowery, tender spring, recalled the black soul of hell, the agent of darkness and ignorance. Now this black soul had come with the scents of grass and flowers and was fluttering before this wide window. Watching these living dead within, whom the despotic surroundings, the treacherous past, the cruel beliefs had murdered before they were born, watching their perpetual stillness, it seemed to take delight and relish; and the birds, whose whereabouts could not be seen, as if they had suffered a merciless and burning attack, suddenly began to chirp with all their strength, crying out bitterly with violent, tragic chirping that overran all of nature.$kitap$, 1613) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 11, $kitap$The First Prayer$kitap$, $kitap$Oh, how cold it was this morning! When I left the warmth of my bed, while the wild storms howled and the threatening winds beat against the panes, and I slipped my bare feet into the cold slippers that had soaked up all the chill of the night before, I felt a shiver, a leftover of the night, trembling inside me. My servant was of course asleep; I could not bring myself to get him out of his warm bed in this biting cold. I opened the door of my room. Outside, the predatory cold of the cutting, tearing winter slapped my face and my hands. Under these merciless slaps I rolled up my sleeves. I performed my ablutions. When I came back to my room, a false warmth, like a breath of consolation, touched my arms, my face, my wet hair from under the towel. The true dawn had not yet woken. The dull red stillness of the false dawn was growing and spreading, tearing apart the cold tent of darkness of the night. I leaned against the window. Before me, all the houses at my feet stood motionless and lifeless, as if they were finishing the unwakeable nightmares of an eternal sleep. The sea slept in a boundless navy-blue stiffness, and with its white waves drew an endless dividing line along the distant, misty shores trembling in the fading shadows of the dawn.

Among the houses, the small old minaret of the Old Mosque, poor and humble, yet rising toward the sky with a spiritual majesty, was still empty. Then... At this eternal moment, while all those squirrel-gray darknesses at the end of the night were dripping away like a blue, reddish transparency, the faint shadow of the young muezzin moved on the balcony of the minaret. I wrapped myself completely in my robe. Shrunk with cold and lost in thought, as I listened to the call to prayer, which echoed from deep within against this weary, dusky universe like the memory of an unforgettable divine address and set my soul trembling with awe, I was thinking of the first of these great mornings, steeped in spirituality, that I have been able to get up for these fifteen years. Ah, fifteen years ago...

My mother, from whose consoling presence I am now so far away, the one I love most in the world, this revered being, the only one in the world I worship, yes, I remember it, fifteen years ago she had woken me for my first morning prayer. I think it was a winter like this one too. As I slept in my little bed in my little room next to hers, she stroked my forehead with her gentle hand like a captive, warm kiss, and combing my hair with her gentle, slender fingers:

"Come, my little Ömer, get up," she had said, "get up, come, my little one."

I had opened my eyes. The little night lamp burning on my little writing desk in the corner (ah, I cannot forget it, it was a cat's head) lit up the dusk of the white oilcloth curtains of my two-windowed room and looked at me with its green glass eyes.

"But Mother dear," I had said, "it's still night..."

Kissing me again on the tip of my left eyebrow, the place where she always kissed me:

"No, my little one, it's twelve o'clock; later the time will pass..."

she said, and lifted me up by my armpits. Putting on my little flannel-lined slippers and rubbing my eyes with my fists, I followed her. Crossing the dark hall in an instant, we went into her room. The black, low stove, which looked like a cross-legged African, was burning with a roar.

"Oh... Pervin is up too..."

Pervin (she was our maid) was lifting the yellow ewer off the stove. I could never have imagined she would get up. My mother had said:

"Pervin gets up every morning."

Though I myself never got up, I was amazed that she got up every morning. They took off my robe, rolled up my sleeves, and I squatted beside the ablution basin. My mother dear:

"You'll get tired like that."

she said, and put a little stool under me; I sat on it:

"Come, say the bismillah!.."

Pervin pours the lukewarm water over my hands, my mother stands at my head.

"Your face... Your arms, three times again..."

she whispers, and whenever I forget:

"Oh, what about wiping your head?"

with reminders like this she made me redo my mistakes. When the ablution was over, my mother and I dried my arms and face while softly reciting the prayers, and Pervin dried my feet. And put on my socks. I had gone in front of the stove to warm up. When I turned round, I saw my mother spreading the prayer rug... Then, covering her head with her green head scarf, she had called me:

"Come..."

I went. Tiny as I was, I stood on one prayer rug with her, beside that dear, tender mother's body, with the sincerity and happiness of a little one. In a couple of words she repeated to me what I was to do, what she had taught me before:

"Two rakats of sunnah... Add what you learned last night; you haven't forgotten, have you?"

"No..."

"Come on..."

As she made the opening takbir like a woman, raising her hands to her shoulders, I too had involuntarily imitated her. After we finished the sunnah, she said to me, laughing with a sweet, penetrating smile in her eyes:

"My little one," she had said, "are you a woman? Women begin like that; you are a man, you must raise your hands to your ears."

And raising my little hands to my ears with her warm hands:

"Like this..."

she said, and taught me the man's opening. I, too, took the takbir like that and finished the prayer thinking about how I was different from my mother, why I was a man, what being a man was, and that being a man must mean something more than just beating little girls and lording it over them.

While praying, I asked:

"How shall I pray, Mother?"

She was praying, and as her lips moved her head scarf seemed to quiver too. She nodded; after she had finished her prayer she said, I still remember it:

"First say: O Lord, whose existence is necessary, I praise You because I am a Muslim... Then say: I beseech You to scatter the enemies of our homeland... Then say: I implore You for the safety and health of all the Muslims who suffer, who are sick, who are in calamity, who are poor... And for yourself, pray that you may be good and not be deceived by Satan's lies!"

she had said. Remembering the worn-out Arabic books with their vowel marks, stacked one on top of another in my mother's cupboard, which I was always forbidden to rummage through with the warning "Those are prayer books, don't you dare touch them!", I said this simple Turkish prayer inside myself, and the Fatiha...

My mother, folding up the prayer rug, asked me whether I would go back to sleep or not; was I sleepy? I didn't know... I didn't answer.

"Come on then, go and fetch your book, let's hear your lesson."

"All right."

I crossed quickly through the hall, now lit by a dusky, smoky light. The curtains of my room had grown a little white, the green eyes of the little night lamp had gone out and remained like two black dots; as if this cat's head, at which I gazed as I fell asleep at night, had died, had left this life. I snatched up my book lying open on my writing desk and ran to my mother; I didn't make a single mistake. At night my mother used to say:

"Read your lesson three times before you go to bed, my little one; while you sleep, the angels will teach it to you."

Those angels had taught me my lesson in my sleep that night too. My mother stroked my hair with tender words of praise. And:

"There's still plenty of time before school."

she said, and put me into her own bed. I wasn't sleepy; I was looking at my mother. With her green head scarf on her head, moving like a vision in this luminous darkness, she took her Koran, sat on the wide divan by the window and began to recite in her quivering, tender voice. Listening to this beautiful voice, which left in my soul a poetic echo of moaning... Seeing her beautiful, chaste face under the large green head scarf, so like a sister of mine who had died... And watching the faint harmony of supplication in the slow swaying of her head, I drifted off. The smoky sky seen beneath the curtains was growing lighter and lighter; a few belated stars shone like rare blue diamonds dropped on a dark navy satin, shining as they gave out their last blue gleams. I compared my mother to an angel. With this fancy, thinking of the angels... Imagining that I was watching the angels who must now be gathering around my mother as she read the Koran, I drifted off. On my face, at the tip of my left eyebrow, where roses would grow in the hereafter and which would never burn if I went to hell, I felt a sweet shiver; then, looking at the movement of my mother's lips, which shone with the luminous light of a lily.... I almost felt those invisible angels' wings touching my hair, my thick fair hair, which my mother stroked with the slender fingers that were now holding the Koran, and I drifted off.

Ah, the childhood of fifteen years ago, and the me of now... A tiresome life in this world, passing without taste, without joy, without affection, without love and without excitement, without anything, emptier than an empty nothing... Now my soul, my heart and my inner being, wounded by filthy ambitions, by greed, by far-off desires that are in truth worthless, in short by those causeless and unbearable restlessnesses that are a stunned summary of all these... Now, in this fleeting life, which is itself a tumultuous and loss-bringing dream, the childhood and its memories, the only thing that is not a nightmare, whose happiness I cannot forget, like a precious spiritual dream seen as if only tonight, fifteen seconds ago... Now I think: what a strange nothingness, what a decay-loving and fanciful futility, what a vague, what a mysterious speed there is in life, arising from the passing into nonexistence of these anxious and pitiless pasts!...$kitap$, 716) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 12, $kitap$The Frog Prayer$kitap$, $kitap$The provinces... I mean, life outside Istanbul, how pleasant it is! Only those who have lived it know. On one side the notables, the religious scholars and so on! On the other side the officials, the officers, the teachers... Then the town's native people with their fields and herds... Every class, every group has its own coffeehouse, its own entertainment, its own pleasures. The only man who could be called "between the classes" is the district's municipal doctor. He always talks with everyone, mixes with everyone. He goes into the coffeehouses where the teachers, the officials and the officers sit. The pharmacy, meanwhile, is the notables' club. The high-ranking officials drop in there too. The lawyers' offices also resemble the pharmacy to some degree.

In short, the provinces are a very pleasant world in themselves. It is seven, eight, maybe nine years ago now; I was a teacher at a secondary school in a town not very far from Istanbul. In the provinces, which are a world in themselves, the school is another world. Practically a world within a world! Twenty different men, old, young, clever, stupid, chatty, silent, turned out by four or five schools whose programs and aims were opposed to one another: the principal, the deputy, the teachers, the assistants... The administrative staff... Boarding pupils from the remotest corners of our old, huge empire, left over from former times, the one on which the sun set on one side while it rose on the other... A crowd of children of every race, of every kind, in whom nothing but their language had become Turkish... But among such glaring contrasts, what a sincere harmony there was! Fanatics, reactionaries, liberals, and then those with no particular profession or outlook got along with one another like brothers. There was a mathematics teacher who was extremely open-minded. The natural science teacher was a serious young man who looked on all of us as utter ignoramuses and pitied us inwardly. I was the literature teacher. The French teacher was a Jew. When he was on duty, during the evening study hour, he would write in Latin letters in his little pocket notebook the words the children asked him, and the next day learn their meanings from me. Once they asked the poor fellow what "cezbe-i Rahman," the rapture of the Merciful, meant. He didn't catch it right and wrote "cezve-i Rahman," the coffee pot of the Merciful, in his notebook. He caught me in the teachers' room:

"What does 'coffee pot of the Merciful' mean?"

he said.

"There's no such thing!"

I laughed; he insisted. He had the pupil who had asked him found. We opened the book. When it came out that he had misunderstood, it became a running joke among us. The poor man was stuck with the name "Coffee Pot of the Merciful" for good.

And the Principal... I have never in the world seen a man so devoted to order, to the rules, to procedure. For one thing, he had no private dealings with any of his subordinates; outside the school staff he lived apart, just like a god of mythology. Among us his nickname was "regarding." On council days, to which he attached the greatest importance, when we gathered in his office, he let none of us say a word; he had each of us write separate memoranda, "regarding, regarding, regarding," and whatever the matter, once he had had something put in writing with the same words, hanging that famous "regarding" on the end of the same sentences, he thought he had settled it.

Of my colleagues, the one I liked best was Bahir Efendi, the teacher of religious sciences. After the medrese he had also completed the university. He was nearing fifty. He was a man who stuck to his opinions, eloquent, sharp-eyed, funny and cheerful. The reason for his friendship with me was that our ideas about education were the same. For although I am a nationalist liberal, I believe that "education" must always be "conservative." The place for social revolution is not the school but life. The duty of teachers is to confirm the children in the upbringing of the old life. Since he thought as I did, at the council meetings the two of us and our supporters formed a force and didn't let the liberals, the supporters of new modern education, open their mouths. The things about Bahir Hoca that charmed me most were his liveliness and expressions like "the thing built upon, the thing built with, the thing built for." He spoke as if he were quarreling, and swung his right arm, with the nimbleness of Karagöz, as if he wanted to give his words bodies in the shape of fists. His only fault was his water pipe. He was so addicted to it that he couldn't do without smoking ten a day, in the coffeehouse, at school. A water pipe, after all... It's not something like a cigarette. It's cumbersome... It has to be hidden from the principal, from the inspectors... One day we were sitting in our coffeehouse, thinking up a portable water pipe design. For instance, once you'd smoked it and taken the top off, it should look like a carafe, the bowl should fit in your pocket... Bahir Hoca:

"And the hose?"

he was saying.

"You wrap it round your waist under your robe."

"It'll break."

"Coil it up inside your fez..."

"It won't fit..."

As we talked like this, we saw the municipal doctor come in. He came over to us; we greeted each other. He sat down. On Friday they were going to the Bektashi Lodge. There would be lamb, music, and a little wine too. He invited us as well.

I:

"We can't go!..."

I said. We were teachers. We couldn't attend gatherings like that, with music and song and drink. The doctor insisted: "You won't drink. You'll stop your ears. You'll blindfold your eyes," he was saying. Anyway, several of our colleagues had already agreed... Bahir Hoca:

"If you take my water pipe, I'll come."

he said. The doctor:

"We'll take it. By God, I'll carry it myself, Hoca!"

he swore.

What a cheerful, what a hearty young fellow he was. He was practically the living merriment of the town. The sick were healed more by his words than by his medicines.

On Friday the whole crowd of us went to the Bektashi Lodge. The place was like the vision of a paradise that had stayed fresh since the old happy times. It was as if the winds of the storm called history had never passed between these centuries-old plane trees, over the calm roof of the white, secluded building. The pool, so big that without its embankments one would have taken it for a natural lake, lay asleep in emerald shadows, having opened its water-lily dreams. We lounged on the mats the dervishes had spread. The telegraph clerk took up his oud, the land registry official his kanun. Aleko the violinist had come too. The music began. The doctor, crying "I'm the cupbearer!", offered drinks to everyone, and stopped and stood in front of Bahir Hoca:

"I've got my water pipe, there you are?"

"One sip?"

"I've never put a drop in my mouth in my life."

"Take one sip, gargle, then spit it out."

"What's the use?"

"By God, it's an antiseptic."

Bahir Hoca did not want to appear a black fanatic at gatherings like this. He took a glass of rakı into his mouth. But the doctor tickled the hoca. Made him swallow a few drops. Though he denied having swallowed, those few drops gave him a few barrels' worth of merriment. We were laughing. We were having fun. But our heads were like cauldrons! In this green paradise there was an incessant infernal din: in the huge pool, maybe a million frogs... They were shrieking at the tops of their voices. So much that we practically couldn't hear what we were saying to each other.

The doctor:

"Good grief!..." he said. "How do we shut these up? Our ears are going to burst."

The dervishes:

"Whatever you do, you can't shut them up."

they were saying. All of us except Bahir Hoca got up. Because it was not a din one could stand. We began to throw stones, earth, whatever came to hand into the pool. The frogs, as if enraged by our assault, began to bawl even worse. The doctor set newspapers alight. Threw them at them so they'd take fright and flee. No, no... Whatever we did they wouldn't stop; they only went wilder. It was impossible to hear the music. One of us:

"There's no way out but to run away from here!"

he said.

"Where shall we go?"

"Somewhere far from the pool..."

While we were deliberating on our emigration like this, Bahir Hoca, whom we had forgotten by his water pipe:

"If I want, I can shut them up in an instant."

we heard him say.

"How?"

"I'll breathe a prayer on them."

"Well?.."

"They'll stop at once."

Though the din had spoiled our mood, we all laughed again. The doctor was saying: "These frogs aren't a migraine, to stop with one breath of prayer; they're a plague!" But Bahir Hoca, again with the eagerness of an angry Karagöz, was shaking his fist and cursing all of us for our lack of faith. His shouting on one side, the doomsday the million frogs were raising on the other... In short, it was a pandemonium. The gathering had lost its merriment. Bahir Hoca:

"Everyone sit down in his place," he said. "I'll go to the edge of the pool and breathe a prayer. If they don't stop, spit in my face..."

"Go on, go on then, Hoca..."

"......"

We didn't believe it, but in the hope that "there'll be some fun in it" we sat down in our places. The hoca got up. He took his water pipe in his hand. He went to the edge of the pool. He had turned his back toward us. We saw him blowing toward the water. Not a minute had passed. The frogs had suddenly fallen silent. Not a peep came from the huge pool. We were astonished. Clenching his fist, he turned back triumphantly and came over.

"What did you do, for God's sake!"

To those who said this:

"Didn't you see? Don't you trust even your eyes? I breathed a prayer."

he answered.

When half an hour had passed, the frogs began to croak again. We weren't worried anymore. Bahir Hoca would get up and go to the edge of the pool, and with one breath of prayer silence them all again. When he went, he never left his beloved water pipe with us, saying, "You're drunk, you'll break it." We had fun till evening. Even Aleko the violinist believed in Bahir Hoca's prayer. The doctor couldn't believe it, but neither did he dare to deny the result he had seen with his own eyes. The local officials were so amazed they couldn't even keep on with their rakı. The Bektashi dervishes gazed absently at the man of the holy breath, and who knows what went through their minds.

The next evening we were sitting side by side with Bahir Hoca in the coffeehouse, reading the Istanbul newspapers. I didn't understand what I was reading; I was thinking about how he had silenced the frogs at the Bektashi Lodge as if giving an order. If I asked him directly, I was sure he would again say, "Don't you trust even your eyes! I breathed a prayer, were you blind?" and silence me too, like the frogs. But I was no fool. In my mind I laid a scientific ambush for him. First I got him to put down the newspapers. I opened a very pleasant discussion on psychology. He was very keen on things like that. I was explaining that animals have no soul, that creatures live outside the spiritual realm, just like plants.

"I'm of this opinion too."

he said.

"No, you're lying."

I said.

"By God..."

"No, it's a lie..."

"How do you know?"

"Because you breathed a prayer on the frogs. That means you don't know that animals live outside the spiritual realm."

He drew his arms back from the table. He leaned back and stayed still. He stared hard into my eyes. He was caught between the devil and the deep blue sea. I had put him in such a position... He knitted his thick eyebrows:

"I didn't breathe a prayer on the frogs!"

he said.

"Then how did you shut them up?"

"...."

He couldn't open his mouth. He was badly cornered. To his mind, he would either have to admit ignorance or tell the truth.

"Tell me then, what did you do to make the frogs stop?"

"Well, my dear... Are you a fool? Is there any such thing as a prayer breath?.. I did, er..."

"What did you do?"

"I let the hose of the water pipe dangle down..."

"Well?.."

"The frogs took it for a snake. They fled to the bottom at once."

...But one of the qualities of provincial life is keeping secrets.

Bahir Hoca said: "One mustn't spoil the beliefs of simple people. They have no need of scientific truths. Don't you dare tell anyone that I showed the hose to the frogs! Let them think I breathed a prayer."

I never let this secret slip from my mouth. The whole town heard of the hoca's miracle of the holy breath. Even the Bektashis were witnesses to it. Even the doctor's doubts slowly loosened and melted away. When there was talk of Bahir Hoca silencing the frogs with one puff, the poor man would bow his head:

"How many unknowns there are in the world. Our science isn't even one hundred-millionth of these unknowns!.."

he would say, and couldn't let out his usual merry laugh...$kitap$, 932) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 13, $kitap$The Lone Efe$kitap$, $kitap$We had been walking since morning. The steep goat paths we stumbled along sometimes vanished into gullies cut by floods, sometimes left the thick scrub and turned off into dark hollows at whose bottom the pointed tops of pines could be seen. We were going bear hunting. My guide was one of the most famous marksmen of the village of Kumdere. We were still very far from the high wooded mountains we were to climb together. Now and then a fine rain sprinkled down. There was no sun. From the misty sky, which resembled an endless purple dome, came the mournful calls of the cuckoo, recalling the past hours of eternity. I was thoroughly tired by now. The Martini rifle on my shoulder grew heavier and heavier.

"Let's rest a little," I said.

My guide laughed. His cheerful face, with its gray, rounded beard, turned pink:

"Are you worn out?" he asked.

I didn't admit my tiredness to this sturdy villager, who carried on his back, besides his double-barreled gun and three days' food for us, my felt cloak as well.

"Come on, a little effort! Let's get up to the top of the cliff; from there on to Akkovuk the path is good," he said.

"..."

We climbed for another half hour. Small stones and chalky earth crumbled away from under our feet.

When we came to a very big pine tree, my guide said:

"Here's the top of the cliff!"

The ground was mud. The drops of the drizzling rain striking the branches made a deep whisper. I sat down at once. I leaned my back against the thick trunk of the pine. I took my packet out of my pocket. I held it out to the old hunter, who had lowered his load from his back:

"Come on, light a cigarette!"

In a grave manner:

"Tobacco isn't smoked here," he said.

I asked:

"Why? Is this a prayer place?"

"No!"

"Then what?..."

He shook his head. Slowly, as if he were telling a secret:

"This is the place where the Lone Efe 'became a mystery,'" he said.

A cool wind was blowing, increasing the whisper of the rain, and shaking the pine branches spread above us like a black tent. This side of Anatolia, with its sheer horizons, so empty, so rocky, so fearsome, this desolate road going to Bozdağ, had long been a haunt of bandits; I hadn't known that. I was born in a little village sleeping in a hidden corner of a lonely pass. I grew up among the legends of Ger Ali, of Köroğlu, of Develi, of Cellav. I don't know whether that's why, but I love to listen to bandit stories.
I put my packet back in my pocket.

"Tell me, father, who is this Lone Efe? How did he become a mystery?" I said.

The old hunter sat cross-legged beside his bag, laid his double-barreled gun across his lap, and with his large hazel eyes looked and looked at the sharp edge of the steep cliff, at the deep granite precipices opposite that had turned a dark blood color, wet with the rain. Then he turned to me:

"I'll tell you. I'm past fifty now. At that time I was very small. I heard it from the women who saw her. She never showed herself to a man."

"Why didn't he show himself?"

"Because she was a girl."

"A girl?"

"Yes."

My astonishment was wasted. Like every old villager who loves the past, who thinks all marvels lie in the past, who holds the past sacred, he went on with his tale with innocent eagerness:

"When she took to the mountains she was only sixteen. Her father had moved to our village in his youth; he had no one but his daughter.

"One day this man somehow passes by the farm of Eseoğlu. He had a debt to collect from one of the foreign guards there; he asks for it. They don't give it. He probably says some harsh word. At once they kill the poor man. When his daughter hears, she goes to her father's body. She doesn't weep or wail. She finds out who shot him. Then she comes to the district town and runs to the government. 'The one who shot my father is so-and-so, arrest him!' she says. No one pays attention. The girl doesn't go back to the village. At that time there was a drunken gendarmerie lieutenant, no one knew where he came from or where he was from, a friend of Eseoğlu's. Every day the girl stops him and asks, 'Aren't you ever going to arrest the man who shot my father?' One day this drunkard loses his temper with the poor girl, swears at her, says, 'You slut, if you come here again I'll smash your head!' The girl isn't afraid; in front of the gendarmes she says to him, 'Let these be witnesses: if you don't arrest the man who shot my father today, I'll kill you!' The gendarmerie lieutenant flies into a complete rage at these words, jumps up, beats the Yörük's daughter soundly and has the gendarmes throw her into the street.
For a while the girl is not seen...

"One day, as the drunken lieutenant is going to a feast given by Eseoğlu, he takes a bullet in the head and dies on the spot. They look for the one who shot him and can't find him. Talk goes round that 'the Yörük's daughter shot him.' But nobody believes it. Everyone thinks she has gone to Izmir as a foster daughter to someone. But before a week has passed, the guard who killed the Yörük is shot too. A little later they find the body of the farm owner Eseoğlu, who had the government bury the Yörük's case, with his throat cut, in his bed in the vineyard. All the strangers who had come to the farms of the town's aghas as guards, horse herders, shepherds and the like, and who walked about with rifles among the unarmed people, one by one begin to be shot. Things come to such a pass that the strangers can no longer go out into the country alone. In the end they leave these parts in groups and go back to their own homelands. For a time no one can make out who this efe is who kills, without ever being seen, the cruel gendarmes, the officials who rob the villagers, the swindlers who cheat the farmhands.

"This efe is alone. Takes no henchmen or anything with her. Turns away those who come to join. That's why the villagers call her the 'Lone Efe.' For a full fifteen years no one but women could see the Lone Efe's face. When she met a man in the mountains, she would shout from afar, 'Shut your eyes!' and then come up to him. Whoever opened his eyes she would kill at once; the man who didn't open his eyes she would ask, 'Who is oppressing you? Is there an official among you who takes bribes?' For fear of her, no one in the district could do evil. She would send word to the rich, to the women, giving orders like: 'Help such-and-such a poor man. Marry off such-and-such an orphan. Build such-and-such a bridge. Set up a school in such-and-such a village.' And she was very devout. My aunt saw her one day as she was coming back from gathering wood. She used to tell of it. She had a green prayer cloth wound round her head. She wore men's clothes, she was praying on the slope, she was as beautiful as a fairy...

"Yes, for a time, for fear of her, no one could wrong anyone. Someone who had been wronged would frighten his enemy, saying, 'I'll go and tell the Lone Efe!' For fifteen years no strangers, no plunderers came to our village or our district. The tithe collectors, the sheep-tax collectors, the tax gatherers, the gendarmes went about the villages as honest as lambs. Not to speak of bribes, no one dared even accept a piece of fruit that was offered.

"No one had any complaint of the Lone Efe. She never carried anyone off to the mountains or asked for ransom. All she asked was for the poor, the friendless, the widows, the orphans. To a village that didn't look after its mosque she would send word: 'If they don't repair the mosques by next Ramadan, I'll burn their haylofts.' Thanks to her the mosques came alive, the villagers were freed from oppression, the orphans and the poor smiled again. In the grove of every village a saddlebag hung on a secret tree. Whenever this saddlebag was emptied, the village people would put sausage and sugar in it. The Lone Efe had saddlebags on perhaps fifty branches in the district. She was a burden on no one, pressed no one, lived on what came from everyone's heart.

"Let's not drag it out... Just then, over Söke way, a very wild band of Greek bandits springs up. The state sends out a regular battalion against these brigands. Going round and round, this battalion comes our way too; they can't find any trace of the Greeks. In the town they hear the Lone Efe's name. So as not to sit idle, they set out to catch her. The local gendarmes refuse to act as guides. The Lone Efe gets word of it. She wants to cross over to Bozdağ. A company of soldiers moves before her, goes round behind and holds Akkovuk. Another company of soldiers begins to climb up from below. They corner the Lone Efe right here. 'Surrender!' they say. The Lone Efe says: 'You are soldiers, you are my brothers, I don't want to hurt you. Stand aside, let me go my way!' They don't listen. They fire at her. The Lone Efe lightly wounds a few soldiers in the hand, the arm, the ear. Again she shouts: 'Soldier brothers, let me go, I don't want to hurt you!' Again they don't listen. The company that came from Akkovuk and closed the pass starts firing too. When she is caught between the two fires she shouts: 'Soldier brothers, because of me you are going to shoot each other; I'm going, I'm gone now, stop firing, march on and meet each other!' They keep up volleys for a while longer. At last, when the Lone Efe's voice falls silent, they think she has been shot. Slowly they advance. They search step by step in front of and behind the steep path. Here, at the foot of this pine, they find nothing but the Lone Efe's Martini, her deerskin prayer rug and her green prayer cloth.
"Since then no one has come across the Lone Efe. The Yörüks who drive their animals on these slopes in summer swear that they see light coming down here every night."

We had to get moving to reach Akkovuk a little early. The rain had stopped. I got up and slung the strap of my Martini over my shoulder. The old man was shouldering the food bag and the felt cloak. I walked on. I came to the edge of the cliff. Below was a precipice deep enough to make one's head spin. Shreds of mist, like the dreadful dreams left over from a nightmare night just past, covered the pines and rocks mingled together. To the guide, who came up beside me:

"The Lone Efe must have thrown herself down from here so as not to fall into the soldiers' hands..." I said.

"God forbid! Heaven forbid! She feared God. Her faith was whole," he objected.

"Well, she didn't fly into the air!"

"She became a mystery!"

Laughing, I asked:

"How do you know?"

He blinked his large hazel eyes. With the pure faith of simple people who are sure of their proofs:

"How could I not know? If she hadn't become a mystery, would light come down here every night?" he said.$kitap$, 803) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 14, $kitap$The Headbutt$kitap$, $kitap$Fatma Hanım, who for two hours had been reciting "Salat and salam" on her old deerskin prayer rug, rose to her feet with the air of a brooding hen coming down from her perch, and suddenly flew into a rage. Her eye had somehow strayed through the window to the garden.

"There is no power and no strength save in God..." she said.

She shook her head. She belched out, "God forgive me, God forgive me." There was her husband again, fooling about with her sacrificial ram, provoking this blessed animal, making the poor thing butt.

All seven generations of Fatma Hanım's forebears had been pilgrims and hocas. She had been born among turbaned men and grown up among turbaned men. She was very devout. She was very rich. From her mother, the daughter of an estate judge, and her father, the son of a sheikh-ul-Islam, she had inherited what the people of Erenköy called "a fortune beyond counting." In her little mansion, like an ornate white tomb in the middle of a huge garden of ten dönüms, she lived quietly, worshipped day and night, and gave away her money to the dervish lodges, the dervishes, the poor, the mullahs, the orphans. She never went out:

"I'm afraid I'll see infidel ways and fall into sin," she would say.

In her eyes every woman who uncovered her face, who wore a light overcoat, who went to the cinema, the bazaar, the theater, was an infidel.

Only her devout friends and old women who had been her mother's friends came to her house; they attended the feasts she gave for the souls of her dead on the nights of Ramadan, the Kandil nights and the Night of Power, and listened to the mevlids she had the famous sweet-voiced Hafız Saime recite at five lira apiece. Though she was nearing forty, God had not yet granted her a child. She always remembered her husband:

"Surely there is some divine wisdom in this!"

she would say, and never despaired. In her prayers she always asked for a good, pious child. But, but her husband... Ah, that was her one and only trouble. This man, who was also her maternal uncle's son, was not something one could easily put up with. But "obedience to one's spouse is the greatest of worships." What could she do?.. She bore with all his unseemliness. It was almost twenty years now since she had married him, and he had never yet put his hand to any work. Wait today, wait tomorrow... He always ate and drank what was ready; every day he drew money from Fatma Hanım on a thousand pretexts; dealing with the tenants who lived in the poor woman's rental properties, there was no trick he didn't play, no scheme he didn't run. Fatma Hanım was well aware of everything he did.

But she gave no sign; knowing that patience and endurance were a form of worship too, she kept silent, rejoicing, as if she were doing a great good deed. Her heart was so pure, so charitable, so devout, that those who knew her near and far would say, "This is not a human being, but an angel!" Even inside her house she never took off her prayer cloth, never let her husband into bed without his ablutions, did nothing without the "bismillah" and finished no task without "Thank God!" Indeed, at the time of the Balkan rout, the old women of the old genteel set of Erenköy had appealed to her. They knew that whatever she asked, God would give at once...

"Fatma Hanım, pray that our soldiers rout the infidels!" they said.

But she was afraid. Could one meddle in God's business? For whatever God did, He did well. Women were going out into the streets uncovered now. The mosques were ringing empty for lack of congregations. Little children were being put in hats. Tomorrow, perhaps, they wouldn't even have these poor little ones circumcised. God, angered by all these evils, was teaching us our lesson through His infidels. Earthquake, fire, famine, oppression, war, cholera, plague were God's most famous punishments.

In the Four Books He sent us, didn't He say that He always chastised with these punishments the nations that rebelled against Him and didn't heed His commands? Hadn't He sunk the people of "Lot" into the earth for that disgraceful assault they made on the angels who passed through their land in disguise? Thank God, the angels no longer came down to earth as in former times. Otherwise the winds would now be blowing where Istanbul stands; not such tiny lakes but endless oceans would be surging there.

Fatma Hanım believed that even her husband was a special affliction "sent upon her head by God to test her." With the ambition of getting full marks in this divine examination, she bore with everything he did. But there were two things... when she remembered them her chest tightened: "God forgive me, God forgive me, God forgive me!" she would say, resting the tassel of her prayer beads against her chin, closing her eyes, and feeling the torments of a hell without fire, which kindles but does not burn. In her house, besides an old, long-serving Arab cook left from her mother and father, there was a plump, fair, frisky foster girl of seventeen. Her husband did not look on this girl, whom she made perform her ablutions five times a day, never let stray from her knee, kept praying without pause and had read the Koran, with a good eye. She saw this, she understood this. Whenever the girl was left alone with him, she would turn crimson and purple at once. And one day the old cook Nuruşeb:

"I have something to tell you, madam. This morning, under the pine trees at the far end of the garden, when I saw the master squeezing and squeezing Makbule until he'd turned her into a lemon..."

As she began a story like this:

"Hush, hush..."

she had cried out. Never in her life had her ears heard anything so dreadful. She silenced the cook. But she also no longer let Makbule out of her sight, so that she wouldn't be turned into a lemon again. At night when she went to bed she locked her in, unlocked her when she rose for the morning prayer, and had her do every task before her eyes.

Whatever filth her husband got up to outside, it would not have hurt her so much. But inside the house, what a dreadful scandal this was! Whenever it came to her mind her heart began to pound; "My God, how terribly You are testing me!" she would say, clenching her teeth, pursing her lips, and still not shedding a tear. After the girl, her husband had set upon the sacrificial ram too. This also distressed her very much. Four or five years before, while listening to a sermon in a mosque, she had heard of the merit of buying the sheep to be sacrificed while it was still a lamb and raising it at home, and at once she had a lamb of the finest breed bought. For three years she fed it in the garden with her own hands. She fed it hazelnuts, grapes, chestnuts. Every other day she washed it with fragrant soaps. She put collars with little mirrors round its neck. The sacrificial sheep practically took the place of her child. It grew, it fattened, it became a huge ram.

Every Feast of the Sacrifice she couldn't bring herself to slaughter it: "God willing, next year..." she would say, and have other sacrificial animals bought from the market. But one day, somehow, she would slaughter it. For this was to be a gift to God. Abraham, peace be upon him, had not withheld from his God even his own beloved son. In the old days she would go every morning, stroke the ram, smell it, kiss it, and imagine how comfortably she would cross the Sırat bridge on its soft back, clean and white as snow. But now she was deprived of this happiness. For no one could go near the ram. Her ill-tempered, unseemly husband had spoiled the character of this animal, gentle as an angel, and got it used to butting. Whenever someone went out into the garden, the ram would at once go for them; it would start drawing back and butting them in the belly, the head, wherever it happened to strike, and even when it had knocked them down it couldn't satisfy its fury, but bit at the fallen one's skirts and hair like a dog. Now they tied it with a chain to a corner of the garden by day, and could only let it loose in the garden at night, after everyone had gone in.

So it was that Fatma Hanım, rising from her prayer rug after the afternoon prayer beads, had seen through the window her husband once again making the ram butt. The unseemly man had gathered up the skirts of his nightgown and, touching the ram's head, was jumping backward and backward:

"Butt, butt, come on, butt..."

he was saying, driving the poor animal mad. Whenever she saw her husband fooling about with the ram like this, there came to her mind heaps of yellow lemons, squeezed and crushed to pulp, like poisonous, filthy fruits of hell; and whenever she saw a lemon at the table, in the kitchen, at the greengrocer's, on the peddler's tray, her heart began to pound, and she seemed to hear her husband shamelessly saying, "Butt, butt, come on, butt..."

She could in no way stomach what he did to Makbule and to the ram. She was sure that if she uttered a curse God would grant it at once. But her heart was so good that she wanted no one to come to harm through her:

"God forgive me; God forgive me..."

she would keep murmuring. But today... It is not known how it happened; she suddenly became fearfully angry. So much that she didn't even speak. Was it fitting for a portly gentleman of forty-five to drive this blessed animal wild? And then...

Again there tumbled into her imagination basketfuls of squeezed, rotten lemon peels: ah yes, this above all was not to be borne. What a hard test this was! Fatma Hanım sank down again on the deerskin prayer rug she had risen from a minute before. Tears were flowing from her eyes. She raised her hands. She fixed her eyes on high. Anger had so bewildered her that she didn't even think she would be meddling in God's business.

"Great God, put this man terribly to shame for the things he does. I ask for nothing else!" she said.

She did not get up; until the sun set, until the time of the evening prayer came, she went on with her "Salat and salam."

Not a week passed...

It was a Kandil night again. Fatma Hanım was giving a mevlid feast for her devout friends. The food had been eaten, the coffee drunk, the evening prayer said. It was a moonlit summer night, bright as a purple day. From afar came the songs of nightingales. In the wide hall on the ground floor of the mansion, soft cushions of shawl pattern had been spread, and right opposite the big glass-paned door that opened onto the garden, Hafız Saime Molla's mother-of-pearl walnut lectern had been set up. The guests, apart from the devout neighbor girls in head scarves who were serving, were twenty-seven ladies. All were the wives of pilgrims, hocas, ulema. On all their kerchiefed heads were green head scarves. Nothing resembling Western ways, no fancy toilette caught the eye. In front of the glass door a fairly large table covered with white linen had been placed too. On this table stood carafes upon carafes of sherbet, glasses large and small, plates upon plates of candies and sweets. Saime Molla took her place at her lectern. She opened her book, rubbed her eyes. She coughed. All the guests gathered in a spiritual whisper. The plaques on the walls, written in large gilded letters, "Drowned in the sea of my rebellion / I seek refuge in you, O Messenger of God," "I have put my trust in God" and so on, seemed in the light of the blazing lamps to grow larger still and shine brighter still, giving this plain hall the look of a magnificent temple. The mevlid was just about to be recited. Fatma Hanım quickly cast her eye about. Makbule was nowhere to be seen... She walked toward Nuruşeb, who stood attending by the door, and quietly:

"Where is the girl?" she asked.

"Outside."

"Why doesn't she come in?"

"I don't know..."

But Fatma Hanım knew. A sharp smell of lemon came to her nose. She rushed out at once. She saw Makbule standing there:

"Girl, why don't you come in?" she said. Makbule cringed, shrank, hung her head:

"Nothing..."

"Come inside, I tell you."

"But I can't..."

"Why?"

"....."

"Tell me, I said why?"

The girl cringed still more, shrank, hung her head. In a wet voice, as if crying, covering her face with her arm, turning her back on her mistress for shame:

"I'm unclean!" she said.

"Oh, may God give you what you deserve!"

Now what was Fatma Hanım to do? This unclean girl could not be let into the place where the mevlid was being recited. It was a sin. If she sent her upstairs, the master was there... And if she left Nuruşeb beside the girl like a sentry... She couldn't trust that either. The old Arab woman would fall asleep in no time.

"Go on, quick, get out of here into the garden. Come to the glass door of the hall. Open the door a crack. Put your head in. Listen to the mevlid. Let your body stay outside. Fix your eyes on me. Don't take them off me at all. Don't you dare think of slipping away. I swear I'll make you pay dearly," she said.

She went back into the hall. Slowly she went to her cushion beside the lectern. Saying "God forgive me, God forgive me," she knelt down. A minute later the garden door in the glass panel opposite opened softly. Makbule's head appeared in the gap.

The mevlid began:

Let us first remember the name of God,

For this is a duty on every servant in every task

Saime Molla's voice was so heart-rending, so moving, that everyone was weeping their eyes out. Fatma Hanım too was sobbing. But she didn't take her eyes off the face of Makbule, which hung in the gap of the door like a mask.

The master, who had searched all the rooms upstairs and downstairs and couldn't find Makbule, went out into the garden. He himself had set up this "monthly" plan so that she could stay outside while the mevlid was being recited:

"So our lady didn't swallow it..." he said.

He was annoyed. The full moon was filling everything with white and purple mists. He stopped. He scratched his bare head at great length. A warm coolness, like a pink, invisible hand, was getting inside his loose nightgown, scratching him all over, making him itch. He walked on. Before him his shadow walked too, like a black, round rug. Without realizing it, treading on his shadow, he went again to the sacrificial ram. He felt he would burst with boredom. For a week he had thought of nothing but this mevlid, had waited for nothing but this chance. With a final movement he unfastened the ram's chain. Holding out his hand:

"Butt, butt, come on, butt..."

he began to provoke the poor animal. The bright moon, the warm night, had affected the ram very badly too. It grew angrier than by day, reared up, went back three or four ells and struck terrible butts. The master's hands smarted: "Damn you, you've gone wild tonight too, it seems!" he said, and with great difficulty caught it by the horns. He chained it to its stake again. He turned back. He stretched. He looked up at the sky. The moon was laughing fit to burst, as if saying to him, with the leer of a shameless street urchin, "Got the silver, did you..." He felt he would burst with frustration. A fire spread over his whole body. He turned toward the mansion. He saw someone standing at the glass door. "Who can this be, a guest?" he wondered. But what business could a guest have outside? Slowly he walked over. In his absent-mindedness he had not fastened the ram's chain properly to its stake. The ram began to follow him. He knew nothing of this. He saw a headless body.

"Strange thing! Strange thing!" he was saying.

He came closer still. He recognized Makbule's plump body by her short white dress. He went forward. His heart was pounding; from the gap of the glass door there poured a harmony so lovely, so sacred, as to make souls shiver:

A white bird came with its wing...........

He reached out his hand. This was not the "Headless One," but a living body with its head cut off. He touched it. Makbule nearly died of fright on the spot. She wanted to scream. But her mistress's eyes were right inside her own. She didn't dare. Her breath stopped. She began to tremble. When she heard the master say softly:

"Hush, hush, come on, hush..."

her fear passed in an instant. She was relieved.

But the wild ram behind the master, since it didn't know Turkish well, had understood these words, which relieved Makbule, as:

"Butt, butt, come on, butt..."

It suddenly flew into a dreadful fury. It backed away, backed away. Rearing up from four ells off, it brought down such a tremendous butt on the master's backside that... crash, smash, all the red and green panes of the door shattered. Onto the sherbet and sweets table inside, which toppled over with a clatter, there collapsed first poor Makbule, frightened out of her wits, and on top of her the wretched master, who didn't understand what had happened, his eyes popping out of their sockets, like a lifeless corpse. The guests, whose souls had flown off to unearthly heights under the spiritual influence of the mevlid, at this sudden din, this frightful sight, all at once broke their ablutions and, bewildered and distraught, began to scream at the tops of their voices. Fatma Hanım, seeing that her prayer had been granted so terribly, fainted dead away on the spot. As for the sacrificial ram, enraged even more by the breaking of the glass panes and the women's screams, it still couldn't stop; it had climbed on top of the master and Makbule, whom it had laid on the floor, and letting go of one's skirts to seize the other's hair, it was tearing them both to pieces.$kitap$, 1270) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'en', 15, $kitap$The Fleas$kitap$, $kitap$It wasn't love or anything... You know that vague hand we call "chance," which makes history, creates happiness, builds homes? Well, that is what had brought me together with Rose Mayer. I was barely twenty, if that. I was living with my tiny dog Koton in one of Izmir's second-class hotels. One day a French girl with large blue eyes and fair hair came to the room opposite mine. It was clear from her face that she was grieving. I asked the hotel keeper who she was.

"She followed an Armenian doctor from Paris; the doctor's family wouldn't accept her and threw her out. The poor thing is waiting for a steamer now to go back to her country," he said.

How active a man's heart is at twenty! I magnified this simple adventure in my imagination. I began to live the pains and sorrows of the poor girl with the large blue eyes red from crying. I think she was waiting for money more than for the steamer. Because, as I was secretly following her, I saw that every day she went to the French post office and asked for letters. Whenever we met face to face on the stairs, in the corridors, we began to look at each other attentively... Then to say "bonjour, bonsoir." Finally, within a week, we became friends. Weeping, she told me what had happened to her. I consoled her. I philosophized about life. She was not at all a naive girl. She knew everything. She was a realist. But she set great store by her honor and preferred being a quiet housewife to any imaginary happiness. I, supposedly, loved quiet just as she did. Before a month had passed we came to an understanding. Though money came from her family in Paris, she didn't leave. She joined her life with mine. We rented a small apartment behind the Second Kordon. Ah, these free unions! I had become so happy... I could feel a wild dove of joy, long shut up inside me, cooing and fluttering. Rose really didn't like the street or going out at all. From morning till evening she busied herself with the housework, washing every corner and everything with a zeal that knew no stopping or resting. She had carried her passion for cleanliness almost to the point of madness. She, I, my dog, all three of us bathed three times a day. In the evenings we would go to the Café de Paris or the cinema. On the way back, tired as she was, Rose would wipe the soles of our shoes with water mixed with washing soda, and not content with washing Koton's paws, some nights she would soap the poor little animal from head to toe until he squeaked.

But is happiness anything but a dream? Our happiness didn't last long either. We woke up to a bitter sorrow. Koton fell badly ill. He didn't eat, didn't drink, didn't play, lay down all the time, grew thin, wasted away. Rose was as hopeless as I was.

"The poor thing has got consumption!" she kept saying.

We showed him to every veterinarian there was. They gave him quinine. We couldn't get him to drink it. Purgatives, this and that, nothing did any good. At that time I had a friend called Rahmi. He was the only one I had introduced Rose to. He used to come to our house on Sundays. He saw our misfortune, how upset we were about Koton.

"Have you shown him to a vet at all?" he said.

"We have."

"Which vet?"

I listed all the veterinarians of Izmir. I even went so far as to praise the skill and learning of one of them in particular. Although he was a Muslim, this vet bore the name of some musical instrument (santur or violin or mandolin, I forget now). Rahmi:

"My dear fellow, if you don't want to lose your dog, find a European vet and show him to him," he said.

"What difference could there be between a European vet and an Asian one?" I said.

"A lot..." he laughed.

"Such as?"

"You'll see when you show him your dog."

I took this suggestion for a paradox. But a drowning man clutches at foam! In times of misfortune, in hopelessness, how sweet a consolation it is to build hope on the emptiest, most rotten foundations. Rose, too, began to say:

"We're not boycotting anyone, after all... Let's show him to a European vet; maybe Rahmi Bey is right."

I asked around, made inquiries. There was an old Italian vet at Punta, it seemed. A specialist in cattle plague. I took in my arms the poor body of Koton, who was too weak to open his eyes. I went to his house. He opened the door himself. He was a little old man with a white, forked beard. He seemed to be going out. His hat was on his head, his cane in his hand.

"What want?" he said.

"The dog is sick," I said.

He leaned his thick cane against the side of the door. With his trembling, thin hands he took Koton from my arms. He looked at his eyes, his mouth. Then he sniffed his fur. He parted this white fur with his hands. He looked very, very carefully.

"Put on him handful of fleas, he get well!" he said.

"What do you mean?"

"Fleas, my son, handful of fleas!.."

He held Koton out. I took him. Suddenly I was terribly annoyed. The ill-mannered dotard was making fun of me.

"Aren't you going to give him some medicine?" I said.

Laughing, the old man repeated his impertinent advice again:

"Handful of fleas! You not wash him. Let them stay on him. This is medicine!"

I lost my temper.

"Are you making fun of me?"

"What making fun? I say true. He not need other medicine..."

"Senile old fool!"

"Me, me senile, eh..."

"Yes, you..."

In my exasperation I very nearly hit the old man.

"Me senile, eh?"

"Both senile and ill-mannered! I bring you a sick animal like a decent person, and you talk nonsense."

You know how Europeans have a flat laugh, as if pitying, in the face of appalling ignorance? The old Italian vet looked me up and down with this particular laugh. Then:

"Go on, you brainless man, you understand nothing. Go, do what I say. If he get well, you bring my fee. If he not get well, you come again. You do 'pooh' in my face."

"..."

He didn't wait for an answer, pulled the door shut hard and walked away from me.

Should I try this remedy? On one hand I was angry that the old man had made fun of me, not taking me seriously because I was a "Turk"; on the other I was furious with myself for still half believing this mockery might be true. I came home. I told Rose how ill-mannered the old man had been.

"Maybe it's true; let's try it once," she said.

"Are you a fool?" I laughed.

"It's a hope."

"All right."

But where were we to find fleas? In a house washed twice a day there wasn't a flea, not even the ghost of one. The next day I again took Koton's motionless body in my arms. I went to the shop of a friend of mine who was a fig merchant. I explained that I needed fleas.

"In our sack storeroom you'll find not a handful but armies of them," he said.

We left Koton in this storeroom with a loaf of bread! We shut the door on him. A day later I went to the shop to see Koton. We opened the storeroom door. Koton had come to life and was on his feet. When he saw me he began to jump about as in his old, happy days. I was so glad... I picked him up and ran straight home. Rose, seeing our beloved dog brought back to life, was even gladder than I was.

"Mind the fleas don't fly off him," I said.

"How do we keep them from flying off?"

"Don't wash him."

"I won't wash him."

Rose was patient for a week. She really didn't wash him. Koton grew so lively, his appetite opened so much... He was no longer satisfied with food equal to his own size. I was sorry I had taken the doctor's advice, whose working we still couldn't understand, for mockery. I had insulted the poor man too. But faults that are confessed are always forgiven. The need both to ask forgiveness of this old man, who had given us back our happiness, and to pay him his fee began to trouble me. One morning I got up and went to his house. This time a young maid opened the door. She showed me into the old man's little room with tulle curtains. He was stretched out in a morocco armchair, smoking a white porcelain pipe. He didn't get up.

"How dog, got well?"

"He did," I said.

"You see, how your head empty! I tell, you think joke!"

I put a lira on the table beside him. As I was leaving I couldn't help myself; I turned back.

"But monsieur," I said, "our vets gave him so many medicines and they had no effect. How did the fleas work so that the dog came to life?"

"Your mind not reach this."

"Why, monsieur, am I not a human being?"

"Human, but other human! Ignorant man!"

"But I've studied."

"You study as much as your vets? They give dog medicine to drink! Sacristi!"

I began to speak in French. I was quite determined to understand how the flea had worked. The old European began to laugh. He sat me down opposite him. In his drawling Italian French:

"Open the big ears of that empty head!" he said.

This order shook me so much that I almost felt my ears grow longer and flap. With his right hand he let go of one fork of his beard and took hold of the other. He began to hold forth as if giving a lesson:

"You want amulet... You want blowing of prayers... You want medicine! Whereas first one must find the causes of the illnesses. When this cause is found, it means the cure is found. Your dog is sick. Why? Did your vets think of this? No... But just sick! Medicine needed... No, it is the cause one must find. God created no animal, no organ in the world without a duty. Even the worst animals, the most harmful microbes have duties. Four-footed animals are very lazy. God put fleas on them. Why? So that when they wake up they are disturbed and don't go back to sleep... So that, scratching from the bites of these fleas, they move, that is, do gymnastics... What did you do? You washed this dog. You rubbed cologne on him. Not a flea was left on his body. He began to sleep comfortably. He woke up, slept again. When he woke up there were no creatures on him to keep him from sleeping. Sleeping and sleeping, he lost his appetite. His stomach was upset. He didn't eat, didn't drink, didn't move. His body filled with toxins. He fell ill. If you hadn't put fleas on him for one more month, he would have died of hunger and weakness!.."

The old vet explained one by one all the duties of fleas in life. Then he moved on to flies, mice, gnats, cats. To make little calves run, nature set upon them certain sticky, stinging flies in a place their noses couldn't reach, for instance at the root of their tails. I was listening to the truths of Darwin. The vet then moved on to the duties of the organs. He told the duty of the hair, the moustache, the eyelashes, the eyebrows. When he explained that the beard was a secondary instrument of digestion, I was taken aback.

"Ah, you Turks, you cut off organs so necessary for the body, for life, and spoil their duties!" he said.

"Such as?"

"For instance, you cut off the hair under your armpits."

"What is their duty?"

"Like the hairs inside your nose, inside your ear, it has a duty too. Under the armpit there is no muscle. Only a thin skin. Whereas the tips of the lungs are here. To protect the lungs from cold and heat, nature put a natural fur there..."

Within half an hour I learned in detail about all the natural furs of our body that we pluck out, and the astonishingly important duties of the other organs we cut off without thinking. Truly, the positive secrets of life were not something that could fit into the faith-filled, negative head of an Asian. I conceded that Rahmi was right! Rose gave up washing Koton for good. Our beloved dog's fleas soon spread through the whole apartment. So much so that... They no longer let even us sleep in our bed till noon as before, but forced us to get up early, before the sun even rose, and eat our breakfast.$kitap$, 880) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
