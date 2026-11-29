-- Çeviri paketi: Oz Büyücüsü, Aynanın İçinden, Orman Kitabı, Pinokyo, Grimm Masalları (hepsi kamu malı, tam metin). Tekrar çalıştırılabilir.
-- Dosya 1/3 — dosyaları SIRAYLA çalıştır. Bu dosyada başlayan: wizard-of-oz [en, tr], looking-glass [en, tr], jungle-book [en, tr]
begin;
-- wizard-of-oz [en, tr]
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('wizard-of-oz', $kitap$L. Frank Baum$kitap$, array['klasik', 'fantastik']::text[], '#1E5A3A', '#EAF6EE', null, $kitap${"tr": "Kansaslı küçük Dorothy bir hortumla büyülü Oz ülkesine düşer. Eve dönebilmek için sarı tuğlalı yolda beyin isteyen Korkuluk, kalp isteyen Teneke Adam ve cesaret isteyen Korkak Aslan'la birlikte Zümrüt Şehir'deki büyücüye gider.", "en": "A cyclone carries little Dorothy from Kansas to the magical Land of Oz. To get home she follows the yellow brick road to the Emerald City with the Scarecrow, the Tin Woodman and the Cowardly Lion.", "uz": "Kanzaslik kichkina Doroti dovul bilan sehrli Oz mamlakatiga tushib qoladi. Uyiga qaytish uchun u sariq g‘ishtli yo‘ldan Qo‘rqinchoq, Temir odam va Qo‘rqoq Sher bilan Zumrad shahriga yo‘l oladi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('wizard-of-oz', 'en', $kitap$The Wonderful Wizard of Oz$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'wizard-of-oz' and lang = 'en' and idx >= 24;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 0, $kitap$I. The Cyclone$kitap$, $kitap$Dorothy lived in the midst of the great Kansas prairies, with Uncle Henry, who was a farmer, and Aunt Em, who was the farmer’s wife. Their house was small, for the lumber to build it had to be carried by wagon many miles. There were four walls, a floor and a roof, which made one room; and this room contained a rusty looking cookstove, a cupboard for the dishes, a table, three or four chairs, and the beds. Uncle Henry and Aunt Em had a big bed in one corner, and Dorothy a little bed in another corner. There was no garret at all, and no cellar⁠—except a small hole dug in the ground, called a cyclone cellar, where the family could go in case one of those great whirlwinds arose, mighty enough to crush any building in its path. It was reached by a trap door in the middle of the floor, from which a ladder led down into the small, dark hole.

When Dorothy stood in the doorway and looked around, she could see nothing but the great gray prairie on every side. Not a tree nor a house broke the broad sweep of flat country that reached to the edge of the sky in all directions. The sun had baked the plowed land into a gray mass, with little cracks running through it. Even the grass was not green, for the sun had burned the tops of the long blades until they were the same gray color to be seen everywhere. Once the house had been painted, but the sun blistered the paint and the rains washed it away, and now the house was as dull and gray as everything else.

When Aunt Em came there to live she was a young, pretty wife. The sun and wind had changed her, too. They had taken the sparkle from her eyes and left them a sober gray; they had taken the red from her cheeks and lips, and they were gray also. She was thin and gaunt, and never smiled now. When Dorothy, who was an orphan, first came to her, Aunt Em had been so startled by the child’s laughter that she would scream and press her hand upon her heart whenever Dorothy’s merry voice reached her ears; and she still looked at the little girl with wonder that she could find anything to laugh at.

Uncle Henry never laughed. He worked hard from morning till night and did not know what joy was. He was gray also, from his long beard to his rough boots, and he looked stern and solemn, and rarely spoke.

It was Toto that made Dorothy laugh, and saved her from growing as gray as her other surroundings. Toto was not gray; he was a little black dog, with long silky hair and small black eyes that twinkled merrily on either side of his funny, wee nose. Toto played all day long, and Dorothy played with him, and loved him dearly.

Today, however, they were not playing. Uncle Henry sat upon the doorstep and looked anxiously at the sky, which was even grayer than usual. Dorothy stood in the door with Toto in her arms, and looked at the sky too. Aunt Em was washing the dishes.

From the far north they heard a low wail of the wind, and Uncle Henry and Dorothy could see where the long grass bowed in waves before the coming storm. There now came a sharp whistling in the air from the south, and as they turned their eyes that way they saw ripples in the grass coming from that direction also.

Suddenly Uncle Henry stood up.

“There’s a cyclone coming, Em,” he called to his wife. “I’ll go look after the stock.” Then he ran toward the sheds where the cows and horses were kept.

Aunt Em dropped her work and came to the door. One glance told her of the danger close at hand.

“Quick, Dorothy!” she screamed. “Run for the cellar!”

Toto jumped out of Dorothy’s arms and hid under the bed, and the girl started to get him. Aunt Em, badly frightened, threw open the trap door in the floor and climbed down the ladder into the small, dark hole. Dorothy caught Toto at last and started to follow her aunt. When she was halfway across the room there came a great shriek from the wind, and the house shook so hard that she lost her footing and sat down suddenly upon the floor.

Then a strange thing happened.

The house whirled around two or three times and rose slowly through the air. Dorothy felt as if she were going up in a balloon.

The north and south winds met where the house stood, and made it the exact center of the cyclone. In the middle of a cyclone the air is generally still, but the great pressure of the wind on every side of the house raised it up higher and higher, until it was at the very top of the cyclone; and there it remained and was carried miles and miles away as easily as you could carry a feather.

It was very dark, and the wind howled horribly around her, but Dorothy found she was riding quite easily. After the first few whirls around, and one other time when the house tipped badly, she felt as if she were being rocked gently, like a baby in a cradle.

Toto did not like it. He ran about the room, now here, now there, barking loudly; but Dorothy sat quite still on the floor and waited to see what would happen.

Once Toto got too near the open trap door, and fell in; and at first the little girl thought she had lost him. But soon she saw one of his ears sticking up through the hole, for the strong pressure of the air was keeping him up so that he could not fall. She crept to the hole, caught Toto by the ear, and dragged him into the room again, afterward closing the trap door so that no more accidents could happen.

Hour after hour passed away, and slowly Dorothy got over her fright; but she felt quite lonely, and the wind shrieked so loudly all about her that she nearly became deaf. At first she had wondered if she would be dashed to pieces when the house fell again; but as the hours passed and nothing terrible happened, she stopped worrying and resolved to wait calmly and see what the future would bring. At last she crawled over the swaying floor to her bed, and lay down upon it; and Toto followed and lay down beside her.

In spite of the swaying of the house and the wailing of the wind, Dorothy soon closed her eyes and fell fast asleep.$kitap$, 518) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 1, $kitap$II. The Council with the Munchkins$kitap$, $kitap$She was awakened by a shock, so sudden and severe that if Dorothy had not been lying on the soft bed she might have been hurt. As it was, the jar made her catch her breath and wonder what had happened; and Toto put his cold little nose into her face and whined dismally. Dorothy sat up and noticed that the house was not moving; nor was it dark, for the bright sunshine came in at the window, flooding the little room. She sprang from her bed and with Toto at her heels ran and opened the door.

The little girl gave a cry of amazement and looked about her, her eyes growing bigger and bigger at the wonderful sights she saw.

The cyclone had set the house down very gently⁠—for a cyclone⁠—in the midst of a country of marvelous beauty. There were lovely patches of greensward all about, with stately trees bearing rich and luscious fruits. Banks of gorgeous flowers were on every hand, and birds with rare and brilliant plumage sang and fluttered in the trees and bushes. A little way off was a small brook, rushing and sparkling along between green banks, and murmuring in a voice very grateful to a little girl who had lived so long on the dry, gray prairies.

While she stood looking eagerly at the strange and beautiful sights, she noticed coming toward her a group of the queerest people she had ever seen. They were not as big as the grown folk she had always been used to; but neither were they very small. In fact, they seemed about as tall as Dorothy, who was a well-grown child for her age, although they were, so far as looks go, many years older.

Three were men and one a woman, and all were oddly dressed. They wore round hats that rose to a small point a foot above their heads, with little bells around the brims that tinkled sweetly as they moved. The hats of the men were blue; the little woman’s hat was white, and she wore a white gown that hung in pleats from her shoulders. Over it were sprinkled little stars that glistened in the sun like diamonds. The men were dressed in blue, of the same shade as their hats, and wore well-polished boots with a deep roll of blue at the tops. The men, Dorothy thought, were about as old as Uncle Henry, for two of them had beards. But the little woman was doubtless much older. Her face was covered with wrinkles, her hair was nearly white, and she walked rather stiffly.

When these people drew near the house where Dorothy was standing in the doorway, they paused and whispered among themselves, as if afraid to come farther. But the little old woman walked up to Dorothy, made a low bow and said, in a sweet voice:

“You are welcome, most noble Sorceress, to the land of the Munchkins. We are so grateful to you for having killed the Wicked Witch of the East, and for setting our people free from bondage.”

Dorothy listened to this speech with wonder. What could the little woman possibly mean by calling her a sorceress, and saying she had killed the Wicked Witch of the East? Dorothy was an innocent, harmless little girl, who had been carried by a cyclone many miles from home; and she had never killed anything in all her life.

But the little woman evidently expected her to answer; so Dorothy said, with hesitation, “You are very kind, but there must be some mistake. I have not killed anything.”

“Your house did, anyway,” replied the little old woman, with a laugh, “and that is the same thing. See!” she continued, pointing to the corner of the house. “There are her two feet, still sticking out from under a block of wood.”

Dorothy looked, and gave a little cry of fright. There, indeed, just under the corner of the great beam the house rested on, two feet were sticking out, shod in silver shoes with pointed toes.

“Oh, dear! Oh, dear!” cried Dorothy, clasping her hands together in dismay. “The house must have fallen on her. Whatever shall we do?”

“There is nothing to be done,” said the little woman calmly.

“But who was she?” asked Dorothy.

“She was the Wicked Witch of the East, as I said,” answered the little woman. “She has held all the Munchkins in bondage for many years, making them slave for her night and day. Now they are all set free, and are grateful to you for the favor.”

“Who are the Munchkins?” inquired Dorothy.

“They are the people who live in this land of the East where the Wicked Witch ruled.”

“Are you a Munchkin?” asked Dorothy.

“No, but I am their friend, although I live in the land of the North. When they saw the Witch of the East was dead the Munchkins sent a swift messenger to me, and I came at once. I am the Witch of the North.”

“Oh, gracious!” cried Dorothy. “Are you a real witch?”

“Yes, indeed,” answered the little woman. “But I am a good witch, and the people love me. I am not as powerful as the Wicked Witch was who ruled here, or I should have set the people free myself.”

“But I thought all witches were wicked,” said the girl, who was half frightened at facing a real witch.

“Oh, no; that is a great mistake. There were only four witches in all the Land of Oz, and two of them, those who live in the North and the South, are good witches. I know this is true, for I am one of them myself, and cannot be mistaken. Those who dwelt in the East and the West were, indeed, wicked witches; but now that you have killed one of them, there is but one Wicked Witch in all the Land of Oz⁠—the one who lives in the West.”

“But,” said Dorothy, after a moment’s thought, “Aunt Em has told me that the witches were all dead⁠—years and years ago.”

“Who is Aunt Em?” inquired the little old woman.

“She is my aunt who lives in Kansas, where I came from.”

The Witch of the North seemed to think for a time, with her head bowed and her eyes upon the ground. Then she looked up and said, “I do not know where Kansas is, for I have never heard that country mentioned before. But tell me, is it a civilized country?”

“Oh, yes,” replied Dorothy.

“Then that accounts for it. In the civilized countries I believe there are no witches left, nor wizards, nor sorceresses, nor magicians. But, you see, the Land of Oz has never been civilized, for we are cut off from all the rest of the world. Therefore we still have witches and wizards amongst us.”

“Who are the wizards?” asked Dorothy.

“Oz himself is the Great Wizard,” answered the Witch, sinking her voice to a whisper. “He is more powerful than all the rest of us together. He lives in the City of Emeralds.”

Dorothy was going to ask another question, but just then the Munchkins, who had been standing silently by, gave a loud shout and pointed to the corner of the house where the Wicked Witch had been lying.

“What is it?” asked the little old woman, and looked, and began to laugh. The feet of the dead Witch had disappeared entirely, and nothing was left but the silver shoes.

“She was so old,” explained the Witch of the North, “that she dried up quickly in the sun. That is the end of her. But the silver shoes are yours, and you shall have them to wear.” She reached down and picked up the shoes, and after shaking the dust out of them handed them to Dorothy.

“The Witch of the East was proud of those silver shoes,” said one of the Munchkins, “and there is some charm connected with them; but what it is we never knew.”

Dorothy carried the shoes into the house and placed them on the table. Then she came out again to the Munchkins and said:

“I am anxious to get back to my aunt and uncle, for I am sure they will worry about me. Can you help me find my way?”

The Munchkins and the Witch first looked at one another, and then at Dorothy, and then shook their heads.

“At the East, not far from here,” said one, “there is a great desert, and none could live to cross it.”

“It is the same at the South,” said another, “for I have been there and seen it. The South is the country of the Quadlings.”

“I am told,” said the third man, “that it is the same at the West. And that country, where the Winkies live, is ruled by the Wicked Witch of the West, who would make you her slave if you passed her way.”

“The North is my home,” said the old lady, “and at its edge is the same great desert that surrounds this Land of Oz. I’m afraid, my dear, you will have to live with us.”

Dorothy began to sob at this, for she felt lonely among all these strange people. Her tears seemed to grieve the kindhearted Munchkins, for they immediately took out their handkerchiefs and began to weep also. As for the little old woman, she took off her cap and balanced the point on the end of her nose, while she counted “one, two, three” in a solemn voice. At once the cap changed to a slate, on which was written in big, white chalk marks:

“Let Dorothy go to the City of Emeralds”

The little old woman took the slate from her nose, and having read the words on it, asked, “Is your name Dorothy, my dear?”

“Yes,” answered the child, looking up and drying her tears.

“Then you must go to the City of Emeralds. Perhaps Oz will help you.”

“Where is this city?” asked Dorothy.

“It is exactly in the center of the country, and is ruled by Oz, the Great Wizard I told you of.”

“Is he a good man?” inquired the girl anxiously.

“He is a good wizard. Whether he is a man or not I cannot tell, for I have never seen him.”

“How can I get there?” asked Dorothy.

“You must walk. It is a long journey, through a country that is sometimes pleasant and sometimes dark and terrible. However, I will use all the magic arts I know of to keep you from harm.”

“Won’t you go with me?” pleaded the girl, who had begun to look upon the little old woman as her only friend.

“No, I cannot do that,” she replied, “but I will give you my kiss, and no one will dare injure a person who has been kissed by the Witch of the North.”

She came close to Dorothy and kissed her gently on the forehead. Where her lips touched the girl they left a round, shining mark, as Dorothy found out soon after.

“The road to the City of Emeralds is paved with yellow brick,” said the Witch, “so you cannot miss it. When you get to Oz do not be afraid of him, but tell your story and ask him to help you. Goodbye, my dear.”

The three Munchkins bowed low to her and wished her a pleasant journey, after which they walked away through the trees. The Witch gave Dorothy a friendly little nod, whirled around on her left heel three times, and straightway disappeared, much to the surprise of little Toto, who barked after her loudly enough when she had gone, because he had been afraid even to growl while she stood by.

But Dorothy, knowing her to be a witch, had expected her to disappear in just that way, and was not surprised in the least.$kitap$, 919) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 2, $kitap$III. How Dorothy Saved the Scarecrow$kitap$, $kitap$When Dorothy was left alone she began to feel hungry. So she went to the cupboard and cut herself some bread, which she spread with butter. She gave some to Toto, and taking a pail from the shelf she carried it down to the little brook and filled it with clear, sparkling water. Toto ran over to the trees and began to bark at the birds sitting there. Dorothy went to get him, and saw such delicious fruit hanging from the branches that she gathered some of it, finding it just what she wanted to help out her breakfast.

Then she went back to the house, and having helped herself and Toto to a good drink of the cool, clear water, she set about making ready for the journey to the City of Emeralds.

Dorothy had only one other dress, but that happened to be clean and was hanging on a peg beside her bed. It was gingham, with checks of white and blue; and although the blue was somewhat faded with many washings, it was still a pretty frock. The girl washed herself carefully, dressed herself in the clean gingham, and tied her pink sunbonnet on her head. She took a little basket and filled it with bread from the cupboard, laying a white cloth over the top. Then she looked down at her feet and noticed how old and worn her shoes were.

“They surely will never do for a long journey, Toto,” she said. And Toto looked up into her face with his little black eyes and wagged his tail to show he knew what she meant.

At that moment Dorothy saw lying on the table the silver shoes that had belonged to the Witch of the East.

“I wonder if they will fit me,” she said to Toto. “They would be just the thing to take a long walk in, for they could not wear out.”

She took off her old leather shoes and tried on the silver ones, which fitted her as well as if they had been made for her.

Finally she picked up her basket.

“Come along, Toto,” she said. “We will go to the Emerald City and ask the Great Oz how to get back to Kansas again.”

She closed the door, locked it, and put the key carefully in the pocket of her dress. And so, with Toto trotting along soberly behind her, she started on her journey.

There were several roads nearby, but it did not take her long to find the one paved with yellow bricks. Within a short time she was walking briskly toward the Emerald City, her silver shoes tinkling merrily on the hard, yellow roadbed. The sun shone bright and the birds sang sweetly, and Dorothy did not feel nearly so bad as you might think a little girl would who had been suddenly whisked away from her own country and set down in the midst of a strange land.

She was surprised, as she walked along, to see how pretty the country was about her. There were neat fences at the sides of the road, painted a dainty blue color, and beyond them were fields of grain and vegetables in abundance. Evidently the Munchkins were good farmers and able to raise large crops. Once in a while she would pass a house, and the people came out to look at her and bow low as she went by; for everyone knew she had been the means of destroying the Wicked Witch and setting them free from bondage. The houses of the Munchkins were odd-looking dwellings, for each was round, with a big dome for a roof. All were painted blue, for in this country of the East blue was the favorite color.

Toward evening, when Dorothy was tired with her long walk and began to wonder where she should pass the night, she came to a house rather larger than the rest. On the green lawn before it many men and women were dancing. Five little fiddlers played as loudly as possible, and the people were laughing and singing, while a big table near by was loaded with delicious fruits and nuts, pies and cakes, and many other good things to eat.

The people greeted Dorothy kindly, and invited her to supper and to pass the night with them; for this was the home of one of the richest Munchkins in the land, and his friends were gathered with him to celebrate their freedom from the bondage of the Wicked Witch.

Dorothy ate a hearty supper and was waited upon by the rich Munchkin himself, whose name was Boq. Then she sat upon a settee and watched the people dance.

When Boq saw her silver shoes he said, “You must be a great sorceress.”

“Why?” asked the girl.

“Because you wear silver shoes and have killed the Wicked Witch. Besides, you have white in your frock, and only witches and sorceresses wear white.”

“My dress is blue and white checked,” said Dorothy, smoothing out the wrinkles in it.

“It is kind of you to wear that,” said Boq. “Blue is the color of the Munchkins, and white is the witch color. So we know you are a friendly witch.”

Dorothy did not know what to say to this, for all the people seemed to think her a witch, and she knew very well she was only an ordinary little girl who had come by the chance of a cyclone into a strange land.

When she had tired watching the dancing, Boq led her into the house, where he gave her a room with a pretty bed in it. The sheets were made of blue cloth, and Dorothy slept soundly in them till morning, with Toto curled up on the blue rug beside her.

She ate a hearty breakfast, and watched a wee Munchkin baby, who played with Toto and pulled his tail and crowed and laughed in a way that greatly amused Dorothy. Toto was a fine curiosity to all the people, for they had never seen a dog before.

“How far is it to the Emerald City?” the girl asked.

“I do not know,” answered Boq gravely, “for I have never been there. It is better for people to keep away from Oz, unless they have business with him. But it is a long way to the Emerald City, and it will take you many days. The country here is rich and pleasant, but you must pass through rough and dangerous places before you reach the end of your journey.”

This worried Dorothy a little, but she knew that only the Great Oz could help her get to Kansas again, so she bravely resolved not to turn back.

She bade her friends goodbye, and again started along the road of yellow brick. When she had gone several miles she thought she would stop to rest, and so climbed to the top of the fence beside the road and sat down. There was a great cornfield beyond the fence, and not far away she saw a Scarecrow, placed high on a pole to keep the birds from the ripe corn.

Dorothy leaned her chin upon her hand and gazed thoughtfully at the Scarecrow. Its head was a small sack stuffed with straw, with eyes, nose, and mouth painted on it to represent a face. An old, pointed blue hat, that had belonged to some Munchkin, was perched on his head, and the rest of the figure was a blue suit of clothes, worn and faded, which had also been stuffed with straw. On the feet were some old boots with blue tops, such as every man wore in this country, and the figure was raised above the stalks of corn by means of the pole stuck up its back.

While Dorothy was looking earnestly into the queer, painted face of the Scarecrow, she was surprised to see one of the eyes slowly wink at her. She thought she must have been mistaken at first, for none of the scarecrows in Kansas ever wink; but presently the figure nodded its head to her in a friendly way. Then she climbed down from the fence and walked up to it, while Toto ran around the pole and barked.

“Good day,” said the Scarecrow, in a rather husky voice.

“Did you speak?” asked the girl, in wonder.

“Certainly,” answered the Scarecrow. “How do you do?”

“I’m pretty well, thank you,” replied Dorothy politely. “How do you do?”

“I’m not feeling well,” said the Scarecrow, with a smile, “for it is very tedious being perched up here night and day to scare away crows.”

“Can’t you get down?” asked Dorothy.

“No, for this pole is stuck up my back. If you will please take away the pole I shall be greatly obliged to you.”

Dorothy reached up both arms and lifted the figure off the pole, for, being stuffed with straw, it was quite light.

“Thank you very much,” said the Scarecrow, when he had been set down on the ground. “I feel like a new man.”

Dorothy was puzzled at this, for it sounded queer to hear a stuffed man speak, and to see him bow and walk along beside her.

“Who are you?” asked the Scarecrow when he had stretched himself and yawned. “And where are you going?”

“My name is Dorothy,” said the girl, “and I am going to the Emerald City, to ask the Great Oz to send me back to Kansas.”

“Where is the Emerald City?” he inquired. “And who is Oz?”

“Why, don’t you know?” she returned, in surprise.

“No, indeed. I don’t know anything. You see, I am stuffed, so I have no brains at all,” he answered sadly.

“Oh,” said Dorothy, “I’m awfully sorry for you.”

“Do you think,” he asked, “if I go to the Emerald City with you, that Oz would give me some brains?”

“I cannot tell,” she returned, “but you may come with me, if you like. If Oz will not give you any brains you will be no worse off than you are now.”

“That is true,” said the Scarecrow. “You see,” he continued confidentially, “I don’t mind my legs and arms and body being stuffed, because I cannot get hurt. If anyone treads on my toes or sticks a pin into me, it doesn’t matter, for I can’t feel it. But I do not want people to call me a fool, and if my head stays stuffed with straw instead of with brains, as yours is, how am I ever to know anything?”

“I understand how you feel,” said the little girl, who was truly sorry for him. “If you will come with me I’ll ask Oz to do all he can for you.”

“Thank you,” he answered gratefully.

They walked back to the road. Dorothy helped him over the fence, and they started along the path of yellow brick for the Emerald City.

Toto did not like this addition to the party at first. He smelled around the stuffed man as if he suspected there might be a nest of rats in the straw, and he often growled in an unfriendly way at the Scarecrow.

“Don’t mind Toto,” said Dorothy to her new friend. “He never bites.”

“Oh, I’m not afraid,” replied the Scarecrow. “He can’t hurt the straw. Do let me carry that basket for you. I shall not mind it, for I can’t get tired. I’ll tell you a secret,” he continued, as he walked along. “There is only one thing in the world I am afraid of.”

“What is that?” asked Dorothy; “the Munchkin farmer who made you?”

“No,” answered the Scarecrow; “it’s a lighted match.”$kitap$, 892) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 3, $kitap$IV. The Road Through the Forest$kitap$, $kitap$After a few hours the road began to be rough, and the walking grew so difficult that the Scarecrow often stumbled over the yellow bricks, which were here very uneven. Sometimes, indeed, they were broken or missing altogether, leaving holes that Toto jumped across and Dorothy walked around. As for the Scarecrow, having no brains, he walked straight ahead, and so stepped into the holes and fell at full length on the hard bricks. It never hurt him, however, and Dorothy would pick him up and set him upon his feet again, while he joined her in laughing merrily at his own mishap.

The farms were not nearly so well cared for here as they were farther back. There were fewer houses and fewer fruit trees, and the farther they went the more dismal and lonesome the country became.

At noon they sat down by the roadside, near a little brook, and Dorothy opened her basket and got out some bread. She offered a piece to the Scarecrow, but he refused.

“I am never hungry,” he said, “and it is a lucky thing I am not, for my mouth is only painted, and if I should cut a hole in it so I could eat, the straw I am stuffed with would come out, and that would spoil the shape of my head.”

Dorothy saw at once that this was true, so she only nodded and went on eating her bread.

“Tell me something about yourself and the country you came from,” said the Scarecrow, when she had finished her dinner. So she told him all about Kansas, and how gray everything was there, and how the cyclone had carried her to this queer Land of Oz.

The Scarecrow listened carefully, and said, “I cannot understand why you should wish to leave this beautiful country and go back to the dry, gray place you call Kansas.”

“That is because you have no brains,” answered the girl. “No matter how dreary and gray our homes are, we people of flesh and blood would rather live there than in any other country, be it ever so beautiful. There is no place like home.”

The Scarecrow sighed.

“Of course I cannot understand it,” he said. “If your heads were stuffed with straw, like mine, you would probably all live in the beautiful places, and then Kansas would have no people at all. It is fortunate for Kansas that you have brains.”

“Won’t you tell me a story, while we are resting?” asked the child.

The Scarecrow looked at her reproachfully, and answered:

“My life has been so short that I really know nothing whatever. I was only made day before yesterday. What happened in the world before that time is all unknown to me. Luckily, when the farmer made my head, one of the first things he did was to paint my ears, so that I heard what was going on. There was another Munchkin with him, and the first thing I heard was the farmer saying, ‘How do you like those ears?’

“ ‘They aren’t straight,’ answered the other.

“ ‘Never mind,’ said the farmer. ‘They are ears just the same,’ which was true enough.

“ ‘Now I’ll make the eyes,’ said the farmer. So he painted my right eye, and as soon as it was finished I found myself looking at him and at everything around me with a great deal of curiosity, for this was my first glimpse of the world.

“ ‘That’s a rather pretty eye,’ remarked the Munchkin who was watching the farmer. ‘Blue paint is just the color for eyes.’

“ ‘I think I’ll make the other a little bigger,’ said the farmer. And when the second eye was done I could see much better than before. Then he made my nose and my mouth. But I did not speak, because at that time I didn’t know what a mouth was for. I had the fun of watching them make my body and my arms and legs; and when they fastened on my head, at last, I felt very proud, for I thought I was just as good a man as anyone.

“ ‘This fellow will scare the crows fast enough,’ said the farmer. ‘He looks just like a man.’

“ ‘Why, he is a man,’ said the other, and I quite agreed with him. The farmer carried me under his arm to the cornfield, and set me up on a tall stick, where you found me. He and his friend soon after walked away and left me alone.

“I did not like to be deserted this way. So I tried to walk after them. But my feet would not touch the ground, and I was forced to stay on that pole. It was a lonely life to lead, for I had nothing to think of, having been made such a little while before. Many crows and other birds flew into the cornfield, but as soon as they saw me they flew away again, thinking I was a Munchkin; and this pleased me and made me feel that I was quite an important person. By and by an old crow flew near me, and after looking at me carefully he perched upon my shoulder and said:

“ ‘I wonder if that farmer thought to fool me in this clumsy manner. Any crow of sense could see that you are only stuffed with straw.’ Then he hopped down at my feet and ate all the corn he wanted. The other birds, seeing he was not harmed by me, came to eat the corn too, so in a short time there was a great flock of them about me.

“I felt sad at this, for it showed I was not such a good Scarecrow after all; but the old crow comforted me, saying, ‘If you only had brains in your head you would be as good a man as any of them, and a better man than some of them. Brains are the only things worth having in this world, no matter whether one is a crow or a man.’

“After the crows had gone I thought this over, and decided I would try hard to get some brains. By good luck you came along and pulled me off the stake, and from what you say I am sure the Great Oz will give me brains as soon as we get to the Emerald City.”

“I hope so,” said Dorothy earnestly, “since you seem anxious to have them.”

“Oh, yes; I am anxious,” returned the Scarecrow. “It is such an uncomfortable feeling to know one is a fool.”

“Well,” said the girl, “let us go.” And she handed the basket to the Scarecrow.

There were no fences at all by the roadside now, and the land was rough and untilled. Toward evening they came to a great forest, where the trees grew so big and close together that their branches met over the road of yellow brick. It was almost dark under the trees, for the branches shut out the daylight; but the travelers did not stop, and went on into the forest.

“If this road goes in, it must come out,” said the Scarecrow, “and as the Emerald City is at the other end of the road, we must go wherever it leads us.”

“Anyone would know that,” said Dorothy.

“Certainly; that is why I know it,” returned the Scarecrow. “If it required brains to figure it out, I never should have said it.”

After an hour or so the light faded away, and they found themselves stumbling along in the darkness. Dorothy could not see at all, but Toto could, for some dogs see very well in the dark; and the Scarecrow declared he could see as well as by day. So she took hold of his arm and managed to get along fairly well.

“If you see any house, or any place where we can pass the night,” she said, “you must tell me; for it is very uncomfortable walking in the dark.”

Soon after the Scarecrow stopped.

“I see a little cottage at the right of us,” he said, “built of logs and branches. Shall we go there?”

“Yes, indeed,” answered the child. “I am all tired out.”

So the Scarecrow led her through the trees until they reached the cottage, and Dorothy entered and found a bed of dried leaves in one corner. She lay down at once, and with Toto beside her soon fell into a sound sleep. The Scarecrow, who was never tired, stood up in another corner and waited patiently until morning came.$kitap$, 647) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 4, $kitap$V. The Rescue of the Tin Woodman$kitap$, $kitap$When Dorothy awoke the sun was shining through the trees and Toto had long been out chasing birds around him and squirrels. She sat up and looked around her. There was the Scarecrow, still standing patiently in his corner, waiting for her.

“We must go and search for water,” she said to him.

“Why do you want water?” he asked.

“To wash my face clean after the dust of the road, and to drink, so the dry bread will not stick in my throat.”

“It must be inconvenient to be made of flesh,” said the Scarecrow thoughtfully, “for you must sleep, and eat and drink. However, you have brains, and it is worth a lot of bother to be able to think properly.”

They left the cottage and walked through the trees until they found a little spring of clear water, where Dorothy drank and bathed and ate her breakfast. She saw there was not much bread left in the basket, and the girl was thankful the Scarecrow did not have to eat anything, for there was scarcely enough for herself and Toto for the day.

When she had finished her meal, and was about to go back to the road of yellow brick, she was startled to hear a deep groan near by.

“What was that?” she asked timidly.

“I cannot imagine,” replied the Scarecrow; “but we can go and see.”

Just then another groan reached their ears, and the sound seemed to come from behind them. They turned and walked through the forest a few steps, when Dorothy discovered something shining in a ray of sunshine that fell between the trees. She ran to the place and then stopped short, with a little cry of surprise.

One of the big trees had been partly chopped through, and standing beside it, with an uplifted axe in his hands, was a man made entirely of tin. His head and arms and legs were jointed upon his body, but he stood perfectly motionless, as if he could not stir at all.

Dorothy looked at him in amazement, and so did the Scarecrow, while Toto barked sharply and made a snap at the tin legs, which hurt his teeth.

“Did you groan?” asked Dorothy.

“Yes,” answered the tin man, “I did. I’ve been groaning for more than a year, and no one has ever heard me before or come to help me.”

“What can I do for you?” she inquired softly, for she was moved by the sad voice in which the man spoke.

“Get an oilcan and oil my joints,” he answered. “They are rusted so badly that I cannot move them at all; if I am well oiled I shall soon be all right again. You will find an oilcan on a shelf in my cottage.”

Dorothy at once ran back to the cottage and found the oilcan, and then she returned and asked anxiously, “Where are your joints?”

“Oil my neck, first,” replied the Tin Woodman. So she oiled it, and as it was quite badly rusted the Scarecrow took hold of the tin head and moved it gently from side to side until it worked freely, and then the man could turn it himself.

“Now oil the joints in my arms,” he said. And Dorothy oiled them and the Scarecrow bent them carefully until they were quite free from rust and as good as new.

The Tin Woodman gave a sigh of satisfaction and lowered his axe, which he leaned against the tree.

“This is a great comfort,” he said. “I have been holding that axe in the air ever since I rusted, and I’m glad to be able to put it down at last. Now, if you will oil the joints of my legs, I shall be all right once more.”

So they oiled his legs until he could move them freely; and he thanked them again and again for his release, for he seemed a very polite creature, and very grateful.

“I might have stood there always if you had not come along,” he said; “so you have certainly saved my life. How did you happen to be here?”

“We are on our way to the Emerald City to see the Great Oz,” she answered, “and we stopped at your cottage to pass the night.”

“Why do you wish to see Oz?” he asked.

“I want him to send me back to Kansas, and the Scarecrow wants him to put a few brains into his head,” she replied.

The Tin Woodman appeared to think deeply for a moment. Then he said:

“Do you suppose Oz could give me a heart?”

“Why, I guess so,” Dorothy answered. “It would be as easy as to give the Scarecrow brains.”

“True,” the Tin Woodman returned. “So, if you will allow me to join your party, I will also go to the Emerald City and ask Oz to help me.”

“Come along,” said the Scarecrow heartily, and Dorothy added that she would be pleased to have his company. So the Tin Woodman shouldered his axe and they all passed through the forest until they came to the road that was paved with yellow brick.

The Tin Woodman had asked Dorothy to put the oilcan in her basket. “For,” he said, “if I should get caught in the rain, and rust again, I would need the oilcan badly.”

It was a bit of good luck to have their new comrade join the party, for soon after they had begun their journey again they came to a place where the trees and branches grew so thick over the road that the travelers could not pass. But the Tin Woodman set to work with his axe and chopped so well that soon he cleared a passage for the entire party.

Dorothy was thinking so earnestly as they walked along that she did not notice when the Scarecrow stumbled into a hole and rolled over to the side of the road. Indeed he was obliged to call to her to help him up again.

“Why didn’t you walk around the hole?” asked the Tin Woodman.

“I don’t know enough,” replied the Scarecrow cheerfully. “My head is stuffed with straw, you know, and that is why I am going to Oz to ask him for some brains.”

“Oh, I see,” said the Tin Woodman. “But, after all, brains are not the best things in the world.”

“Have you any?” inquired the Scarecrow.

“No, my head is quite empty,” answered the Woodman. “But once I had brains, and a heart also; so, having tried them both, I should much rather have a heart.”

“And why is that?” asked the Scarecrow.

“I will tell you my story, and then you will know.”

So, while they were walking through the forest, the Tin Woodman told the following story:

“I was born the son of a woodman who chopped down trees in the forest and sold the wood for a living. When I grew up, I too became a woodchopper, and after my father died I took care of my old mother as long as she lived. Then I made up my mind that instead of living alone I would marry, so that I might not become lonely.

“There was one of the Munchkin girls who was so beautiful that I soon grew to love her with all my heart. She, on her part, promised to marry me as soon as I could earn enough money to build a better house for her; so I set to work harder than ever. But the girl lived with an old woman who did not want her to marry anyone, for she was so lazy she wished the girl to remain with her and do the cooking and the housework. So the old woman went to the Wicked Witch of the East, and promised her two sheep and a cow if she would prevent the marriage. Thereupon the Wicked Witch enchanted my axe, and when I was chopping away at my best one day, for I was anxious to get the new house and my wife as soon as possible, the axe slipped all at once and cut off my left leg.

“This at first seemed a great misfortune, for I knew a one-legged man could not do very well as a woodchopper. So I went to a tinsmith and had him make me a new leg out of tin. The leg worked very well, once I was used to it. But my action angered the Wicked Witch of the East, for she had promised the old woman I should not marry the pretty Munchkin girl. When I began chopping again, my axe slipped and cut off my right leg. Again I went to the tinsmith, and again he made me a leg out of tin. After this the enchanted axe cut off my arms, one after the other; but, nothing daunted, I had them replaced with tin ones. The Wicked Witch then made the axe slip and cut off my head, and at first I thought that was the end of me. But the tinsmith happened to come along, and he made me a new head out of tin.

“I thought I had beaten the Wicked Witch then, and I worked harder than ever; but I little knew how cruel my enemy could be. She thought of a new way to kill my love for the beautiful Munchkin maiden, and made my axe slip again, so that it cut right through my body, splitting me into two halves. Once more the tinsmith came to my help and made me a body of tin, fastening my tin arms and legs and head to it, by means of joints, so that I could move around as well as ever. But, alas! I had now no heart, so that I lost all my love for the Munchkin girl, and did not care whether I married her or not. I suppose she is still living with the old woman, waiting for me to come after her.

“My body shone so brightly in the sun that I felt very proud of it and it did not matter now if my axe slipped, for it could not cut me. There was only one danger⁠—that my joints would rust; but I kept an oilcan in my cottage and took care to oil myself whenever I needed it. However, there came a day when I forgot to do this, and, being caught in a rainstorm, before I thought of the danger my joints had rusted, and I was left to stand in the woods until you came to help me. It was a terrible thing to undergo, but during the year I stood there I had time to think that the greatest loss I had known was the loss of my heart. While I was in love I was the happiest man on earth; but no one can love who has not a heart, and so I am resolved to ask Oz to give me one. If he does, I will go back to the Munchkin maiden and marry her.”

Both Dorothy and the Scarecrow had been greatly interested in the story of the Tin Woodman, and now they knew why he was so anxious to get a new heart.

“All the same,” said the Scarecrow, “I shall ask for brains instead of a heart; for a fool would not know what to do with a heart if he had one.”

“I shall take the heart,” returned the Tin Woodman; “for brains do not make one happy, and happiness is the best thing in the world.”

Dorothy did not say anything, for she was puzzled to know which of her two friends was right, and she decided if she could only get back to Kansas and Aunt Em, it did not matter so much whether the Woodman had no brains and the Scarecrow no heart, or each got what he wanted.

What worried her most was that the bread was nearly gone, and another meal for herself and Toto would empty the basket. To be sure, neither the Woodman nor the Scarecrow ever ate anything, but she was not made of tin nor straw, and could not live unless she was fed.$kitap$, 900) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 5, $kitap$VI. The Cowardly Lion$kitap$, $kitap$All this time Dorothy and her companions had been walking through the thick woods. The road was still paved with yellow brick, but these were much covered by dried branches and dead leaves from the trees, and the walking was not at all good.

There were few birds in this part of the forest, for birds love the open country where there is plenty of sunshine. But now and then there came a deep growl from some wild animal hidden among the trees. These sounds made the little girl’s heart beat fast, for she did not know what made them; but Toto knew, and he walked close to Dorothy’s side, and did not even bark in return.

“How long will it be,” the child asked of the Tin Woodman, “before we are out of the forest?”

“I cannot tell,” was the answer, “for I have never been to the Emerald City. But my father went there once, when I was a boy, and he said it was a long journey through a dangerous country, although nearer to the city where Oz dwells the country is beautiful. But I am not afraid so long as I have my oilcan, and nothing can hurt the Scarecrow, while you bear upon your forehead the mark of the Good Witch’s kiss, and that will protect you from harm.”

“But Toto!” said the girl anxiously. “What will protect him?”

“We must protect him ourselves if he is in danger,” replied the Tin Woodman.

Just as he spoke there came from the forest a terrible roar, and the next moment a great Lion bounded into the road. With one blow of his paw he sent the Scarecrow spinning over and over to the edge of the road, and then he struck at the Tin Woodman with his sharp claws. But, to the Lion’s surprise, he could make no impression on the tin, although the Woodman fell over in the road and lay still.

Little Toto, now that he had an enemy to face, ran barking toward the Lion, and the great beast had opened his mouth to bite the dog, when Dorothy, fearing Toto would be killed, and heedless of danger, rushed forward and slapped the Lion upon his nose as hard as she could, while she cried out:

“Don’t you dare to bite Toto! You ought to be ashamed of yourself, a big beast like you, to bite a poor little dog!”

“I didn’t bite him,” said the Lion, as he rubbed his nose with his paw where Dorothy had hit it.

“No, but you tried to,” she retorted. “You are nothing but a big coward.”

“I know it,” said the Lion, hanging his head in shame. “I’ve always known it. But how can I help it?”

“I don’t know, I’m sure. To think of your striking a stuffed man, like the poor Scarecrow!”

“Is he stuffed?” asked the Lion in surprise, as he watched her pick up the Scarecrow and set him upon his feet, while she patted him into shape again.

“Of course he’s stuffed,” replied Dorothy, who was still angry.

“That’s why he went over so easily,” remarked the Lion. “It astonished me to see him whirl around so. Is the other one stuffed also?”

“No,” said Dorothy, “he’s made of tin.” And she helped the Woodman up again.

“That’s why he nearly blunted my claws,” said the Lion. “When they scratched against the tin it made a cold shiver run down my back. What is that little animal you are so tender of?”

“He is my dog, Toto,” answered Dorothy.

“Is he made of tin, or stuffed?” asked the Lion.

“Neither. He’s a⁠—a⁠—a meat dog,” said the girl.

“Oh! He’s a curious animal and seems remarkably small, now that I look at him. No one would think of biting such a little thing, except a coward like me,” continued the Lion sadly.

“What makes you a coward?” asked Dorothy, looking at the great beast in wonder, for he was as big as a small horse.

“It’s a mystery,” replied the Lion. “I suppose I was born that way. All the other animals in the forest naturally expect me to be brave, for the Lion is everywhere thought to be the King of Beasts. I learned that if I roared very loudly every living thing was frightened and got out of my way. Whenever I’ve met a man I’ve been awfully scared; but I just roared at him, and he has always run away as fast as he could go. If the elephants and the tigers and the bears had ever tried to fight me, I should have run myself⁠—I’m such a coward; but just as soon as they hear me roar they all try to get away from me, and of course I let them go.”

“But that isn’t right. The King of Beasts shouldn’t be a coward,” said the Scarecrow.

“I know it,” returned the Lion, wiping a tear from his eye with the tip of his tail. “It is my great sorrow, and makes my life very unhappy. But whenever there is danger, my heart begins to beat fast.”

“Perhaps you have heart disease,” said the Tin Woodman.

“It may be,” said the Lion.

“If you have,” continued the Tin Woodman, “you ought to be glad, for it proves you have a heart. For my part, I have no heart; so I cannot have heart disease.”

“Perhaps,” said the Lion thoughtfully, “if I had no heart I should not be a coward.”

“Have you brains?” asked the Scarecrow.

“I suppose so. I’ve never looked to see,” replied the Lion.

“I am going to the Great Oz to ask him to give me some,” remarked the Scarecrow, “for my head is stuffed with straw.”

“And I am going to ask him to give me a heart,” said the Woodman.

“And I am going to ask him to send Toto and me back to Kansas,” added Dorothy.

“Do you think Oz could give me courage?” asked the Cowardly Lion.

“Just as easily as he could give me brains,” said the Scarecrow.

“Or give me a heart,” said the Tin Woodman.

“Or send me back to Kansas,” said Dorothy.

“Then, if you don’t mind, I’ll go with you,” said the Lion, “for my life is simply unbearable without a bit of courage.”

“You will be very welcome,” answered Dorothy, “for you will help to keep away the other wild beasts. It seems to me they must be more cowardly than you are if they allow you to scare them so easily.”

“They really are,” said the Lion, “but that doesn’t make me any braver, and as long as I know myself to be a coward I shall be unhappy.”

So once more the little company set off upon the journey, the Lion walking with stately strides at Dorothy’s side. Toto did not approve of this new comrade at first, for he could not forget how nearly he had been crushed between the Lion’s great jaws. But after a time he became more at ease, and presently Toto and the Cowardly Lion had grown to be good friends.

During the rest of that day there was no other adventure to mar the peace of their journey. Once, indeed, the Tin Woodman stepped upon a beetle that was crawling along the road, and killed the poor little thing. This made the Tin Woodman very unhappy, for he was always careful not to hurt any living creature; and as he walked along he wept several tears of sorrow and regret. These tears ran slowly down his face and over the hinges of his jaw, and there they rusted. When Dorothy presently asked him a question the Tin Woodman could not open his mouth, for his jaws were tightly rusted together. He became greatly frightened at this and made many motions to Dorothy to relieve him, but she could not understand. The Lion was also puzzled to know what was wrong. But the Scarecrow seized the oilcan from Dorothy’s basket and oiled the Woodman’s jaws, so that after a few moments he could talk as well as before.

“This will serve me a lesson,” said he, “to look where I step. For if I should kill another bug or beetle I should surely cry again, and crying rusts my jaws so that I cannot speak.”

Thereafter he walked very carefully, with his eyes on the road, and when he saw a tiny ant toiling by he would step over it, so as not to harm it. The Tin Woodman knew very well he had no heart, and therefore he took great care never to be cruel or unkind to anything.

“You people with hearts,” he said, “have something to guide you, and need never do wrong; but I have no heart, and so I must be very careful. When Oz gives me a heart of course I needn’t mind so much.”$kitap$, 678) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 6, $kitap$VII. The Journey to the Great Oz$kitap$, $kitap$They were obliged to camp out that night under a large tree in the forest, for there were no houses near. The tree made a good, thick covering to protect them from the dew, and the Tin Woodman chopped a great pile of wood with his axe and Dorothy built a splendid fire that warmed her and made her feel less lonely. She and Toto ate the last of their bread, and now she did not know what they would do for breakfast.

“If you wish,” said the Lion, “I will go into the forest and kill a deer for you. You can roast it by the fire, since your tastes are so peculiar that you prefer cooked food, and then you will have a very good breakfast.”

“Don’t! Please don’t,” begged the Tin Woodman. “I should certainly weep if you killed a poor deer, and then my jaws would rust again.”

But the Lion went away into the forest and found his own supper, and no one ever knew what it was, for he didn’t mention it. And the Scarecrow found a tree full of nuts and filled Dorothy’s basket with them, so that she would not be hungry for a long time. She thought this was very kind and thoughtful of the Scarecrow, but she laughed heartily at the awkward way in which the poor creature picked up the nuts. His padded hands were so clumsy and the nuts were so small that he dropped almost as many as he put in the basket. But the Scarecrow did not mind how long it took him to fill the basket, for it enabled him to keep away from the fire, as he feared a spark might get into his straw and burn him up. So he kept a good distance away from the flames, and only came near to cover Dorothy with dry leaves when she lay down to sleep. These kept her very snug and warm, and she slept soundly until morning.

When it was daylight, the girl bathed her face in a little rippling brook, and soon after they all started toward the Emerald City.

This was to be an eventful day for the travelers. They had hardly been walking an hour when they saw before them a great ditch that crossed the road and divided the forest as far as they could see on either side. It was a very wide ditch, and when they crept up to the edge and looked into it they could see it was also very deep, and there were many big, jagged rocks at the bottom. The sides were so steep that none of them could climb down, and for a moment it seemed that their journey must end.

“What shall we do?” asked Dorothy despairingly.

“I haven’t the faintest idea,” said the Tin Woodman, and the Lion shook his shaggy mane and looked thoughtful.

But the Scarecrow said, “We cannot fly, that is certain. Neither can we climb down into this great ditch. Therefore, if we cannot jump over it, we must stop where we are.”

“I think I could jump over it,” said the Cowardly Lion, after measuring the distance carefully in his mind.

“Then we are all right,” answered the Scarecrow, “for you can carry us all over on your back, one at a time.”

“Well, I’ll try it,” said the Lion. “Who will go first?”

“I will,” declared the Scarecrow, “for, if you found that you could not jump over the gulf, Dorothy would be killed, or the Tin Woodman badly dented on the rocks below. But if I am on your back it will not matter so much, for the fall would not hurt me at all.”

“I am terribly afraid of falling, myself,” said the Cowardly Lion, “but I suppose there is nothing to do but try it. So get on my back and we will make the attempt.”

The Scarecrow sat upon the Lion’s back, and the big beast walked to the edge of the gulf and crouched down.

“Why don’t you run and jump?” asked the Scarecrow.

“Because that isn’t the way we Lions do these things,” he replied. Then giving a great spring, he shot through the air and landed safely on the other side. They were all greatly pleased to see how easily he did it, and after the Scarecrow had got down from his back the Lion sprang across the ditch again.

Dorothy thought she would go next; so she took Toto in her arms and climbed on the Lion’s back, holding tightly to his mane with one hand. The next moment it seemed as if she were flying through the air; and then, before she had time to think about it, she was safe on the other side. The Lion went back a third time and got the Tin Woodman, and then they all sat down for a few moments to give the beast a chance to rest, for his great leaps had made his breath short, and he panted like a big dog that has been running too long.

They found the forest very thick on this side, and it looked dark and gloomy. After the Lion had rested they started along the road of yellow brick, silently wondering, each in his own mind, if ever they would come to the end of the woods and reach the bright sunshine again. To add to their discomfort, they soon heard strange noises in the depths of the forest, and the Lion whispered to them that it was in this part of the country that the Kalidahs lived.

“What are the Kalidahs?” asked the girl.

“They are monstrous beasts with bodies like bears and heads like tigers,” replied the Lion, “and with claws so long and sharp that they could tear me in two as easily as I could kill Toto. I’m terribly afraid of the Kalidahs.”

“I’m not surprised that you are,” returned Dorothy. “They must be dreadful beasts.”

The Lion was about to reply when suddenly they came to another gulf across the road. But this one was so broad and deep that the Lion knew at once he could not leap across it.

So they sat down to consider what they should do, and after serious thought the Scarecrow said:

“Here is a great tree, standing close to the ditch. If the Tin Woodman can chop it down, so that it will fall to the other side, we can walk across it easily.”

“That is a first-rate idea,” said the Lion. “One would almost suspect you had brains in your head, instead of straw.”

The Woodman set to work at once, and so sharp was his axe that the tree was soon chopped nearly through. Then the Lion put his strong front legs against the tree and pushed with all his might, and slowly the big tree tipped and fell with a crash across the ditch, with its top branches on the other side.

They had just started to cross this queer bridge when a sharp growl made them all look up, and to their horror they saw running toward them two great beasts with bodies like bears and heads like tigers.

“They are the Kalidahs!” said the Cowardly Lion, beginning to tremble.

“Quick!” cried the Scarecrow. “Let us cross over.”

So Dorothy went first, holding Toto in her arms, the Tin Woodman followed, and the Scarecrow came next. The Lion, although he was certainly afraid, turned to face the Kalidahs, and then he gave so loud and terrible a roar that Dorothy screamed and the Scarecrow fell over backward, while even the fierce beasts stopped short and looked at him in surprise.

But, seeing they were bigger than the Lion, and remembering that there were two of them and only one of him, the Kalidahs again rushed forward, and the Lion crossed over the tree and turned to see what they would do next. Without stopping an instant the fierce beasts also began to cross the tree. And the Lion said to Dorothy:

“We are lost, for they will surely tear us to pieces with their sharp claws. But stand close behind me, and I will fight them as long as I am alive.”

“Wait a minute!” called the Scarecrow. He had been thinking what was best to be done, and now he asked the Woodman to chop away the end of the tree that rested on their side of the ditch. The Tin Woodman began to use his axe at once, and, just as the two Kalidahs were nearly across, the tree fell with a crash into the gulf, carrying the ugly, snarling brutes with it, and both were dashed to pieces on the sharp rocks at the bottom.

“Well,” said the Cowardly Lion, drawing a long breath of relief, “I see we are going to live a little while longer, and I am glad of it, for it must be a very uncomfortable thing not to be alive. Those creatures frightened me so badly that my heart is beating yet.”

“Ah,” said the Tin Woodman sadly, “I wish I had a heart to beat.”

This adventure made the travelers more anxious than ever to get out of the forest, and they walked so fast that Dorothy became tired, and had to ride on the Lion’s back. To their great joy the trees became thinner the farther they advanced, and in the afternoon they suddenly came upon a broad river, flowing swiftly just before them. On the other side of the water they could see the road of yellow brick running through a beautiful country, with green meadows dotted with bright flowers and all the road bordered with trees hanging full of delicious fruits. They were greatly pleased to see this delightful country before them.

“How shall we cross the river?” asked Dorothy.

“That is easily done,” replied the Scarecrow. “The Tin Woodman must build us a raft, so we can float to the other side.”

So the Woodman took his axe and began to chop down small trees to make a raft, and while he was busy at this the Scarecrow found on the riverbank a tree full of fine fruit. This pleased Dorothy, who had eaten nothing but nuts all day, and she made a hearty meal of the ripe fruit.

But it takes time to make a raft, even when one is as industrious and untiring as the Tin Woodman, and when night came the work was not done. So they found a cozy place under the trees where they slept well until the morning; and Dorothy dreamed of the Emerald City, and of the good Wizard Oz, who would soon send her back to her own home again.$kitap$, 818) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 7, $kitap$VIII. The Deadly Poppy Field$kitap$, $kitap$Our little party of travelers awakened the next morning refreshed and full of hope, and Dorothy breakfasted like a princess off peaches and plums from the trees beside the river. Behind them was the dark forest they had passed safely through, although they had suffered many discouragements; but before them was a lovely, sunny country that seemed to beckon them on to the Emerald City.

To be sure, the broad river now cut them off from this beautiful land. But the raft was nearly done, and after the Tin Woodman had cut a few more logs and fastened them together with wooden pins, they were ready to start. Dorothy sat down in the middle of the raft and held Toto in her arms. When the Cowardly Lion stepped upon the raft it tipped badly, for he was big and heavy; but the Scarecrow and the Tin Woodman stood upon the other end to steady it, and they had long poles in their hands to push the raft through the water.

They got along quite well at first, but when they reached the middle of the river the swift current swept the raft downstream, farther and farther away from the road of yellow brick. And the water grew so deep that the long poles would not touch the bottom.

“This is bad,” said the Tin Woodman, “for if we cannot get to the land we shall be carried into the country of the Wicked Witch of the West, and she will enchant us and make us her slaves.”

“And then I should get no brains,” said the Scarecrow.

“And I should get no courage,” said the Cowardly Lion.

“And I should get no heart,” said the Tin Woodman.

“And I should never get back to Kansas,” said Dorothy.

“We must certainly get to the Emerald City if we can,” the Scarecrow continued, and he pushed so hard on his long pole that it stuck fast in the mud at the bottom of the river. Then, before he could pull it out again⁠—or let go⁠—the raft was swept away, and the poor Scarecrow was left clinging to the pole in the middle of the river.

“Goodbye!” he called after them, and they were very sorry to leave him. Indeed, the Tin Woodman began to cry, but fortunately remembered that he might rust, and so dried his tears on Dorothy’s apron.

Of course this was a bad thing for the Scarecrow.

“I am now worse off than when I first met Dorothy,” he thought. “Then, I was stuck on a pole in a cornfield, where I could make-believe scare the crows, at any rate. But surely there is no use for a Scarecrow stuck on a pole in the middle of a river. I am afraid I shall never have any brains, after all!”

Down the stream the raft floated, and the poor Scarecrow was left far behind. Then the Lion said:

“Something must be done to save us. I think I can swim to the shore and pull the raft after me, if you will only hold fast to the tip of my tail.”

So he sprang into the water, and the Tin Woodman caught fast hold of his tail. Then the Lion began to swim with all his might toward the shore. It was hard work, although he was so big; but by and by they were drawn out of the current, and then Dorothy took the Tin Woodman’s long pole and helped push the raft to the land.

They were all tired out when they reached the shore at last and stepped off upon the pretty green grass, and they also knew that the stream had carried them a long way past the road of yellow brick that led to the Emerald City.

“What shall we do now?” asked the Tin Woodman, as the Lion lay down on the grass to let the sun dry him.

“We must get back to the road, in some way,” said Dorothy.

“The best plan will be to walk along the riverbank until we come to the road again,” remarked the Lion.

So, when they were rested, Dorothy picked up her basket and they started along the grassy bank, to the road from which the river had carried them. It was a lovely country, with plenty of flowers and fruit trees and sunshine to cheer them, and had they not felt so sorry for the poor Scarecrow, they could have been very happy.

They walked along as fast as they could, Dorothy only stopping once to pick a beautiful flower; and after a time the Tin Woodman cried out: “Look!”

Then they all looked at the river and saw the Scarecrow perched upon his pole in the middle of the water, looking very lonely and sad.

“What can we do to save him?” asked Dorothy.

The Lion and the Woodman both shook their heads, for they did not know. So they sat down upon the bank and gazed wistfully at the Scarecrow until a Stork flew by, who, upon seeing them, stopped to rest at the water’s edge.

“Who are you and where are you going?” asked the Stork.

“I am Dorothy,” answered the girl, “and these are my friends, the Tin Woodman and the Cowardly Lion; and we are going to the Emerald City.”

“This isn’t the road,” said the Stork, as she twisted her long neck and looked sharply at the queer party.

“I know it,” returned Dorothy, “but we have lost the Scarecrow, and are wondering how we shall get him again.”

“Where is he?” asked the Stork.

“Over there in the river,” answered the little girl.

“If he wasn’t so big and heavy I would get him for you,” remarked the Stork.

“He isn’t heavy a bit,” said Dorothy eagerly, “for he is stuffed with straw; and if you will bring him back to us, we shall thank you ever and ever so much.”

“Well, I’ll try,” said the Stork, “but if I find he is too heavy to carry I shall have to drop him in the river again.”

So the big bird flew into the air and over the water till she came to where the Scarecrow was perched upon his pole. Then the Stork with her great claws grabbed the Scarecrow by the arm and carried him up into the air and back to the bank, where Dorothy and the Lion and the Tin Woodman and Toto were sitting.

When the Scarecrow found himself among his friends again, he was so happy that he hugged them all, even the Lion and Toto; and as they walked along he sang “Tol-de-ride-oh!” at every step, he felt so gay.

“I was afraid I should have to stay in the river forever,” he said, “but the kind Stork saved me, and if I ever get any brains I shall find the Stork again and do her some kindness in return.”

“That’s all right,” said the Stork, who was flying along beside them. “I always like to help anyone in trouble. But I must go now, for my babies are waiting in the nest for me. I hope you will find the Emerald City and that Oz will help you.”

“Thank you,” replied Dorothy, and then the kind Stork flew into the air and was soon out of sight.

They walked along listening to the singing of the brightly colored birds and looking at the lovely flowers which now became so thick that the ground was carpeted with them. There were big yellow and white and blue and purple blossoms, besides great clusters of scarlet poppies, which were so brilliant in color they almost dazzled Dorothy’s eyes.

“Aren’t they beautiful?” the girl asked, as she breathed in the spicy scent of the bright flowers.

“I suppose so,” answered the Scarecrow. “When I have brains, I shall probably like them better.”

“If I only had a heart, I should love them,” added the Tin Woodman.

“I always did like flowers,” said the Lion. “They seem so helpless and frail. But there are none in the forest so bright as these.”

They now came upon more and more of the big scarlet poppies, and fewer and fewer of the other flowers; and soon they found themselves in the midst of a great meadow of poppies. Now it is well known that when there are many of these flowers together their odor is so powerful that anyone who breathes it falls asleep, and if the sleeper is not carried away from the scent of the flowers, he sleeps on and on forever. But Dorothy did not know this, nor could she get away from the bright red flowers that were everywhere about; so presently her eyes grew heavy and she felt she must sit down to rest and to sleep.

But the Tin Woodman would not let her do this.

“We must hurry and get back to the road of yellow brick before dark,” he said; and the Scarecrow agreed with him. So they kept walking until Dorothy could stand no longer. Her eyes closed in spite of herself and she forgot where she was and fell among the poppies, fast asleep.

“What shall we do?” asked the Tin Woodman.

“If we leave her here she will die,” said the Lion. “The smell of the flowers is killing us all. I myself can scarcely keep my eyes open, and the dog is asleep already.”

It was true; Toto had fallen down beside his little mistress. But the Scarecrow and the Tin Woodman, not being made of flesh, were not troubled by the scent of the flowers.

“Run fast,” said the Scarecrow to the Lion, “and get out of this deadly flower bed as soon as you can. We will bring the little girl with us, but if you should fall asleep you are too big to be carried.”

So the Lion aroused himself and bounded forward as fast as he could go. In a moment he was out of sight.

“Let us make a chair with our hands and carry her,” said the Scarecrow. So they picked up Toto and put the dog in Dorothy’s lap, and then they made a chair with their hands for the seat and their arms for the arms and carried the sleeping girl between them through the flowers.

On and on they walked, and it seemed that the great carpet of deadly flowers that surrounded them would never end. They followed the bend of the river, and at last came upon their friend the Lion, lying fast asleep among the poppies. The flowers had been too strong for the huge beast and he had given up at last, and fallen only a short distance from the end of the poppy bed, where the sweet grass spread in beautiful green fields before them.

“We can do nothing for him,” said the Tin Woodman, sadly; “for he is much too heavy to lift. We must leave him here to sleep on forever, and perhaps he will dream that he has found courage at last.”

“I’m sorry,” said the Scarecrow. “The Lion was a very good comrade for one so cowardly. But let us go on.”

They carried the sleeping girl to a pretty spot beside the river, far enough from the poppy field to prevent her breathing any more of the poison of the flowers, and here they laid her gently on the soft grass and waited for the fresh breeze to waken her.$kitap$, 873) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 8, $kitap$IX. The Queen of the Field Mice$kitap$, $kitap$“We cannot be far from the road of yellow brick, now,” remarked the Scarecrow, as he stood beside the girl, “for we have come nearly as far as the river carried us away.”

The Tin Woodman was about to reply when he heard a low growl, and turning his head (which worked beautifully on hinges) he saw a strange beast come bounding over the grass toward them. It was, indeed, a great yellow Wildcat, and the Woodman thought it must be chasing something, for its ears were lying close to its head and its mouth was wide open, showing two rows of ugly teeth, while its red eyes glowed like balls of fire. As it came nearer the Tin Woodman saw that running before the beast was a little gray field mouse, and although he had no heart he knew it was wrong for the Wildcat to try to kill such a pretty, harmless creature.

So the Woodman raised his axe, and as the Wildcat ran by he gave it a quick blow that cut the beast’s head clean off from its body, and it rolled over at his feet in two pieces.

The field mouse, now that it was freed from its enemy, stopped short; and coming slowly up to the Woodman it said, in a squeaky little voice:

“Oh, thank you! Thank you ever so much for saving my life.”

“Don’t speak of it, I beg of you,” replied the Woodman. “I have no heart, you know, so I am careful to help all those who may need a friend, even if it happens to be only a mouse.”

“Only a mouse!” cried the little animal, indignantly. “Why, I am a Queen⁠—the Queen of all the Field Mice!”

“Oh, indeed,” said the Woodman, making a bow.

“Therefore you have done a great deed, as well as a brave one, in saving my life,” added the Queen.

At that moment several mice were seen running up as fast as their little legs could carry them, and when they saw their Queen they exclaimed:

“Oh, your Majesty, we thought you would be killed! How did you manage to escape the great Wildcat?” They all bowed so low to the little Queen that they almost stood upon their heads.

“This funny tin man,” she answered, “killed the Wildcat and saved my life. So hereafter you must all serve him, and obey his slightest wish.”

“We will!” cried all the mice, in a shrill chorus. And then they scampered in all directions, for Toto had awakened from his sleep, and seeing all these mice around him he gave one bark of delight and jumped right into the middle of the group. Toto had always loved to chase mice when he lived in Kansas, and he saw no harm in it.

But the Tin Woodman caught the dog in his arms and held him tight, while he called to the mice, “Come back! Come back! Toto shall not hurt you.”

At this the Queen of the Mice stuck her head out from underneath a clump of grass and asked, in a timid voice, “Are you sure he will not bite us?”

“I will not let him,” said the Woodman; “so do not be afraid.”

One by one the mice came creeping back, and Toto did not bark again, although he tried to get out of the Woodman’s arms, and would have bitten him had he not known very well he was made of tin. Finally one of the biggest mice spoke.

“Is there anything we can do,” it asked, “to repay you for saving the life of our Queen?”

“Nothing that I know of,” answered the Woodman; but the Scarecrow, who had been trying to think, but could not because his head was stuffed with straw, said, quickly, “Oh, yes; you can save our friend, the Cowardly Lion, who is asleep in the poppy bed.”

“A Lion!” cried the little Queen. “Why, he would eat us all up.”

“Oh, no,” declared the Scarecrow; “this Lion is a coward.”

“Really?” asked the Mouse.

“He says so himself,” answered the Scarecrow, “and he would never hurt anyone who is our friend. If you will help us to save him I promise that he shall treat you all with kindness.”

“Very well,” said the Queen, “we trust you. But what shall we do?”

“Are there many of these mice which call you Queen and are willing to obey you?”

“Oh, yes; there are thousands,” she replied.

“Then send for them all to come here as soon as possible, and let each one bring a long piece of string.”

The Queen turned to the mice that attended her and told them to go at once and get all her people. As soon as they heard her orders they ran away in every direction as fast as possible.

“Now,” said the Scarecrow to the Tin Woodman, “you must go to those trees by the riverside and make a truck that will carry the Lion.”

So the Woodman went at once to the trees and began to work; and he soon made a truck out of the limbs of trees, from which he chopped away all the leaves and branches. He fastened it together with wooden pegs and made the four wheels out of short pieces of a big tree trunk. So fast and so well did he work that by the time the mice began to arrive the truck was all ready for them.

They came from all directions, and there were thousands of them: big mice and little mice and middle-sized mice; and each one brought a piece of string in his mouth. It was about this time that Dorothy woke from her long sleep and opened her eyes. She was greatly astonished to find herself lying upon the grass, with thousands of mice standing around and looking at her timidly. But the Scarecrow told her about everything, and turning to the dignified little mouse, he said:

“Permit me to introduce to you her Majesty, the Queen.”

Dorothy nodded gravely and the Queen made a curtsy, after which she became quite friendly with the little girl.

The Scarecrow and the Woodman now began to fasten the mice to the truck, using the strings they had brought. One end of a string was tied around the neck of each mouse and the other end to the truck. Of course the truck was a thousand times bigger than any of the mice who were to draw it; but when all the mice had been harnessed, they were able to pull it quite easily. Even the Scarecrow and the Tin Woodman could sit on it, and were drawn swiftly by their queer little horses to the place where the Lion lay asleep.

After a great deal of hard work, for the Lion was heavy, they managed to get him up on the truck. Then the Queen hurriedly gave her people the order to start, for she feared if the mice stayed among the poppies too long they also would fall asleep.

At first the little creatures, many though they were, could hardly stir the heavily loaded truck; but the Woodman and the Scarecrow both pushed from behind, and they got along better. Soon they rolled the Lion out of the poppy bed to the green fields, where he could breathe the sweet, fresh air again, instead of the poisonous scent of the flowers.

Dorothy came to meet them and thanked the little mice warmly for saving her companion from death. She had grown so fond of the big Lion she was glad he had been rescued.

Then the mice were unharnessed from the truck and scampered away through the grass to their homes. The Queen of the Mice was the last to leave.

“If ever you need us again,” she said, “come out into the field and call, and we shall hear you and come to your assistance. Goodbye!”

“Goodbye!” they all answered, and away the Queen ran, while Dorothy held Toto tightly lest he should run after her and frighten her.

After this they sat down beside the Lion until he should awaken; and the Scarecrow brought Dorothy some fruit from a tree near by, which she ate for her dinner.$kitap$, 630) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 9, $kitap$X. The Guardian of the Gate$kitap$, $kitap$It was some time before the Cowardly Lion awakened, for he had lain among the poppies a long while, breathing in their deadly fragrance; but when he did open his eyes and roll off the truck he was very glad to find himself still alive.

“I ran as fast as I could,” he said, sitting down and yawning, “but the flowers were too strong for me. How did you get me out?”

Then they told him of the field mice, and how they had generously saved him from death; and the Cowardly Lion laughed, and said:

“I have always thought myself very big and terrible; yet such little things as flowers came near to killing me, and such small animals as mice have saved my life. How strange it all is! But, comrades, what shall we do now?”

“We must journey on until we find the road of yellow brick again,” said Dorothy, “and then we can keep on to the Emerald City.”

So, the Lion being fully refreshed, and feeling quite himself again, they all started upon the journey, greatly enjoying the walk through the soft, fresh grass; and it was not long before they reached the road of yellow brick and turned again toward the Emerald City where the Great Oz dwelt.

The road was smooth and well paved, now, and the country about was beautiful, so that the travelers rejoiced in leaving the forest far behind, and with it the many dangers they had met in its gloomy shades. Once more they could see fences built beside the road; but these were painted green, and when they came to a small house, in which a farmer evidently lived, that also was painted green. They passed by several of these houses during the afternoon, and sometimes people came to the doors and looked at them as if they would like to ask questions; but no one came near them nor spoke to them because of the great Lion, of which they were very much afraid. The people were all dressed in clothing of a lovely emerald-green color and wore peaked hats like those of the Munchkins.

“This must be the Land of Oz,” said Dorothy, “and we are surely getting near the Emerald City.”

“Yes,” answered the Scarecrow. “Everything is green here, while in the country of the Munchkins blue was the favorite color. But the people do not seem to be as friendly as the Munchkins, and I’m afraid we shall be unable to find a place to pass the night.”

“I should like something to eat besides fruit,” said the girl, “and I’m sure Toto is nearly starved. Let us stop at the next house and talk to the people.”

So, when they came to a good-sized farmhouse, Dorothy walked boldly up to the door and knocked.

A woman opened it just far enough to look out, and said, “What do you want, child, and why is that great Lion with you?”

“We wish to pass the night with you, if you will allow us,” answered Dorothy; “and the Lion is my friend and comrade, and would not hurt you for the world.”

“Is he tame?” asked the woman, opening the door a little wider.

“Oh, yes,” said the girl, “and he is a great coward, too. He will be more afraid of you than you are of him.”

“Well,” said the woman, after thinking it over and taking another peep at the Lion, “if that is the case you may come in, and I will give you some supper and a place to sleep.”

So they all entered the house, where there were, besides the woman, two children and a man. The man had hurt his leg, and was lying on the couch in a corner. They seemed greatly surprised to see so strange a company, and while the woman was busy laying the table the man asked:

“Where are you all going?”

“To the Emerald City,” said Dorothy, “to see the Great Oz.”

“Oh, indeed!” exclaimed the man. “Are you sure that Oz will see you?”

“Why not?” she replied.

“Why, it is said that he never lets anyone come into his presence. I have been to the Emerald City many times, and it is a beautiful and wonderful place; but I have never been permitted to see the Great Oz, nor do I know of any living person who has seen him.”

“Does he never go out?” asked the Scarecrow.

“Never. He sits day after day in the great Throne Room of his Palace, and even those who wait upon him do not see him face to face.”

“What is he like?” asked the girl.

“That is hard to tell,” said the man thoughtfully. “You see, Oz is a Great Wizard, and can take on any form he wishes. So that some say he looks like a bird; and some say he looks like an elephant; and some say he looks like a cat. To others he appears as a beautiful fairy, or a brownie, or in any other form that pleases him. But who the real Oz is, when he is in his own form, no living person can tell.”

“That is very strange,” said Dorothy, “but we must try, in some way, to see him, or we shall have made our journey for nothing.”

“Why do you wish to see the terrible Oz?” asked the man.

“I want him to give me some brains,” said the Scarecrow eagerly.

“Oh, Oz could do that easily enough,” declared the man. “He has more brains than he needs.”

“And I want him to give me a heart,” said the Tin Woodman.

“That will not trouble him,” continued the man, “for Oz has a large collection of hearts, of all sizes and shapes.”

“And I want him to give me courage,” said the Cowardly Lion.

“Oz keeps a great pot of courage in his Throne Room,” said the man, “which he has covered with a golden plate, to keep it from running over. He will be glad to give you some.”

“And I want him to send me back to Kansas,” said Dorothy.

“Where is Kansas?” asked the man, with surprise.

“I don’t know,” replied Dorothy sorrowfully, “but it is my home, and I’m sure it’s somewhere.”

“Very likely. Well, Oz can do anything; so I suppose he will find Kansas for you. But first you must get to see him, and that will be a hard task; for the Great Wizard does not like to see anyone, and he usually has his own way. But what do you want?” he continued, speaking to Toto. Toto only wagged his tail; for, strange to say, he could not speak.

The woman now called to them that supper was ready, so they gathered around the table and Dorothy ate some delicious porridge and a dish of scrambled eggs and a plate of nice white bread, and enjoyed her meal. The Lion ate some of the porridge, but did not care for it, saying it was made from oats and oats were food for horses, not for lions. The Scarecrow and the Tin Woodman ate nothing at all. Toto ate a little of everything, and was glad to get a good supper again.

The woman now gave Dorothy a bed to sleep in, and Toto lay down beside her, while the Lion guarded the door of her room so she might not be disturbed. The Scarecrow and the Tin Woodman stood up in a corner and kept quiet all night, although of course they could not sleep.

The next morning, as soon as the sun was up, they started on their way, and soon saw a beautiful green glow in the sky just before them.

“That must be the Emerald City,” said Dorothy.

As they walked on, the green glow became brighter and brighter, and it seemed that at last they were nearing the end of their travels. Yet it was afternoon before they came to the great wall that surrounded the City. It was high and thick and of a bright green color.

In front of them, and at the end of the road of yellow brick, was a big gate, all studded with emeralds that glittered so in the sun that even the painted eyes of the Scarecrow were dazzled by their brilliancy.

There was a bell beside the gate, and Dorothy pushed the button and heard a silvery tinkle sound within. Then the big gate swung slowly open, and they all passed through and found themselves in a high arched room, the walls of which glistened with countless emeralds.

Before them stood a little man about the same size as the Munchkins. He was clothed all in green, from his head to his feet, and even his skin was of a greenish tint. At his side was a large green box.

When he saw Dorothy and her companions the man asked, “What do you wish in the Emerald City?”

“We came here to see the Great Oz,” said Dorothy.

The man was so surprised at this answer that he sat down to think it over.

“It has been many years since anyone asked me to see Oz,” he said, shaking his head in perplexity. “He is powerful and terrible, and if you come on an idle or foolish errand to bother the wise reflections of the Great Wizard, he might be angry and destroy you all in an instant.”

“But it is not a foolish errand, nor an idle one,” replied the Scarecrow; “it is important. And we have been told that Oz is a good wizard.”

“So he is,” said the green man, “and he rules the Emerald City wisely and well. But to those who are not honest, or who approach him from curiosity, he is most terrible, and few have ever dared ask to see his face. I am the Guardian of the Gates, and since you demand to see the Great Oz I must take you to his Palace. But first you must put on the spectacles.”

“Why?” asked Dorothy.

“Because if you did not wear spectacles the brightness and glory of the Emerald City would blind you. Even those who live in the City must wear spectacles night and day. They are all locked on, for Oz so ordered it when the City was first built, and I have the only key that will unlock them.”

He opened the big box, and Dorothy saw that it was filled with spectacles of every size and shape. All of them had green glasses in them. The Guardian of the Gates found a pair that would just fit Dorothy and put them over her eyes. There were two golden bands fastened to them that passed around the back of her head, where they were locked together by a little key that was at the end of a chain the Guardian of the Gates wore around his neck. When they were on, Dorothy could not take them off had she wished, but of course she did not wish to be blinded by the glare of the Emerald City, so she said nothing.

Then the green man fitted spectacles for the Scarecrow and the Tin Woodman and the Lion, and even on little Toto; and all were locked fast with the key.

Then the Guardian of the Gates put on his own glasses and told them he was ready to show them to the Palace. Taking a big golden key from a peg on the wall, he opened another gate, and they all followed him through the portal into the streets of the Emerald City.$kitap$, 877) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 10, $kitap$XI. The Wonderful City of Oz$kitap$, $kitap$Even with eyes protected by the green spectacles, Dorothy and her friends were at first dazzled by the brilliancy of the wonderful City. The streets were lined with beautiful houses all built of green marble and studded everywhere with sparkling emeralds. They walked over a pavement of the same green marble, and where the blocks were joined together were rows of emeralds, set closely, and glittering in the brightness of the sun. The window panes were of green glass; even the sky above the City had a green tint, and the rays of the sun were green.

There were many people⁠—men, women, and children⁠—walking about, and these were all dressed in green clothes and had greenish skins. They looked at Dorothy and her strangely assorted company with wondering eyes, and the children all ran away and hid behind their mothers when they saw the Lion; but no one spoke to them. Many shops stood in the street, and Dorothy saw that everything in them was green. Green candy and green popcorn were offered for sale, as well as green shoes, green hats, and green clothes of all sorts. At one place a man was selling green lemonade, and when the children bought it Dorothy could see that they paid for it with green pennies.

There seemed to be no horses nor animals of any kind; the men carried things around in little green carts, which they pushed before them. Everyone seemed happy and contented and prosperous.

The Guardian of the Gates led them through the streets until they came to a big building, exactly in the middle of the City, which was the Palace of Oz, the Great Wizard. There was a soldier before the door, dressed in a green uniform and wearing a long green beard.

“Here are strangers,” said the Guardian of the Gates to him, “and they demand to see the Great Oz.”

“Step inside,” answered the soldier, “and I will carry your message to him.”

So they passed through the Palace Gates and were led into a big room with a green carpet and lovely green furniture set with emeralds. The soldier made them all wipe their feet upon a green mat before entering this room, and when they were seated he said politely:

“Please make yourselves comfortable while I go to the door of the Throne Room and tell Oz you are here.”

They had to wait a long time before the soldier returned. When, at last, he came back, Dorothy asked:

“Have you seen Oz?”

“Oh, no,” returned the soldier; “I have never seen him. But I spoke to him as he sat behind his screen and gave him your message. He said he will grant you an audience, if you so desire; but each one of you must enter his presence alone, and he will admit but one each day. Therefore, as you must remain in the Palace for several days, I will have you shown to rooms where you may rest in comfort after your journey.”

“Thank you,” replied the girl; “that is very kind of Oz.”

The soldier now blew upon a green whistle, and at once a young girl, dressed in a pretty green silk gown, entered the room. She had lovely green hair and green eyes, and she bowed low before Dorothy as she said, “Follow me and I will show you your room.”

So Dorothy said goodbye to all her friends except Toto, and taking the dog in her arms followed the green girl through seven passages and up three flights of stairs until they came to a room at the front of the Palace. It was the sweetest little room in the world, with a soft comfortable bed that had sheets of green silk and a green velvet counterpane. There was a tiny fountain in the middle of the room, that shot a spray of green perfume into the air, to fall back into a beautifully carved green marble basin. Beautiful green flowers stood in the windows, and there was a shelf with a row of little green books. When Dorothy had time to open these books she found them full of queer green pictures that made her laugh, they were so funny.

In a wardrobe were many green dresses, made of silk and satin and velvet; and all of them fitted Dorothy exactly.

“Make yourself perfectly at home,” said the green girl, “and if you wish for anything ring the bell. Oz will send for you tomorrow morning.”

She left Dorothy alone and went back to the others. These she also led to rooms, and each one of them found himself lodged in a very pleasant part of the Palace. Of course this politeness was wasted on the Scarecrow; for when he found himself alone in his room he stood stupidly in one spot, just within the doorway, to wait till morning. It would not rest him to lie down, and he could not close his eyes; so he remained all night staring at a little spider which was weaving its web in a corner of the room, just as if it were not one of the most wonderful rooms in the world. The Tin Woodman lay down on his bed from force of habit, for he remembered when he was made of flesh; but not being able to sleep, he passed the night moving his joints up and down to make sure they kept in good working order. The Lion would have preferred a bed of dried leaves in the forest, and did not like being shut up in a room; but he had too much sense to let this worry him, so he sprang upon the bed and rolled himself up like a cat and purred himself asleep in a minute.

The next morning, after breakfast, the green maiden came to fetch Dorothy, and she dressed her in one of the prettiest gowns, made of green brocaded satin. Dorothy put on a green silk apron and tied a green ribbon around Toto’s neck, and they started for the Throne Room of the Great Oz.

First they came to a great hall in which were many ladies and gentlemen of the court, all dressed in rich costumes. These people had nothing to do but talk to each other, but they always came to wait outside the Throne Room every morning, although they were never permitted to see Oz. As Dorothy entered they looked at her curiously, and one of them whispered:

“Are you really going to look upon the face of Oz the Terrible?”

“Of course,” answered the girl, “if he will see me.”

“Oh, he will see you,” said the soldier who had taken her message to the Wizard, “although he does not like to have people ask to see him. Indeed, at first he was angry and said I should send you back where you came from. Then he asked me what you looked like, and when I mentioned your silver shoes he was very much interested. At last I told him about the mark upon your forehead, and he decided he would admit you to his presence.”

Just then a bell rang, and the green girl said to Dorothy, “That is the signal. You must go into the Throne Room alone.”

She opened a little door and Dorothy walked boldly through and found herself in a wonderful place. It was a big, round room with a high arched roof, and the walls and ceiling and floor were covered with large emeralds set closely together. In the center of the roof was a great light, as bright as the sun, which made the emeralds sparkle in a wonderful manner.

But what interested Dorothy most was the big throne of green marble that stood in the middle of the room. It was shaped like a chair and sparkled with gems, as did everything else. In the center of the chair was an enormous Head, without a body to support it or any arms or legs whatever. There was no hair upon this head, but it had eyes and a nose and mouth, and was much bigger than the head of the biggest giant.

As Dorothy gazed upon this in wonder and fear, the eyes turned slowly and looked at her sharply and steadily. Then the mouth moved, and Dorothy heard a voice say:

“I am Oz, the Great and Terrible. Who are you, and why do you seek me?”

It was not such an awful voice as she had expected to come from the big Head; so she took courage and answered:

“I am Dorothy, the Small and Meek. I have come to you for help.”

The eyes looked at her thoughtfully for a full minute. Then said the voice:

“Where did you get the silver shoes?”

“I got them from the Wicked Witch of the East, when my house fell on her and killed her,” she replied.

“Where did you get the mark upon your forehead?” continued the voice.

“That is where the Good Witch of the North kissed me when she bade me goodbye and sent me to you,” said the girl.

Again the eyes looked at her sharply, and they saw she was telling the truth. Then Oz asked, “What do you wish me to do?”

“Send me back to Kansas, where my Aunt Em and Uncle Henry are,” she answered earnestly. “I don’t like your country, although it is so beautiful. And I am sure Aunt Em will be dreadfully worried over my being away so long.”

The eyes winked three times, and then they turned up to the ceiling and down to the floor and rolled around so queerly that they seemed to see every part of the room. And at last they looked at Dorothy again.

“Why should I do this for you?” asked Oz.

“Because you are strong and I am weak; because you are a Great Wizard and I am only a little girl.”

“But you were strong enough to kill the Wicked Witch of the East,” said Oz.

“That just happened,” returned Dorothy simply; “I could not help it.”

“Well,” said the Head, “I will give you my answer. You have no right to expect me to send you back to Kansas unless you do something for me in return. In this country everyone must pay for everything he gets. If you wish me to use my magic power to send you home again you must do something for me first. Help me and I will help you.”

“What must I do?” asked the girl.

“Kill the Wicked Witch of the West,” answered Oz.

“But I cannot!” exclaimed Dorothy, greatly surprised.

“You killed the Witch of the East and you wear the silver shoes, which bear a powerful charm. There is now but one Wicked Witch left in all this land, and when you can tell me she is dead I will send you back to Kansas⁠—but not before.”

The little girl began to weep, she was so much disappointed; and the eyes winked again and looked upon her anxiously, as if the Great Oz felt that she could help him if she would.

“I never killed anything, willingly,” she sobbed. “Even if I wanted to, how could I kill the Wicked Witch? If you, who are Great and Terrible, cannot kill her yourself, how do you expect me to do it?”

“I do not know,” said the Head; “but that is my answer, and until the Wicked Witch dies you will not see your uncle and aunt again. Remember that the Witch is Wicked⁠—tremendously Wicked⁠—and ought to be killed. Now go, and do not ask to see me again until you have done your task.”

Sorrowfully Dorothy left the Throne Room and went back where the Lion and the Scarecrow and the Tin Woodman were waiting to hear what Oz had said to her. “There is no hope for me,” she said sadly, “for Oz will not send me home until I have killed the Wicked Witch of the West; and that I can never do.”

Her friends were sorry, but could do nothing to help her; so Dorothy went to her own room and lay down on the bed and cried herself to sleep.

The next morning the soldier with the green whiskers came to the Scarecrow and said:

“Come with me, for Oz has sent for you.”

So the Scarecrow followed him and was admitted into the great Throne Room, where he saw, sitting in the emerald throne, a most lovely Lady. She was dressed in green silk gauze and wore upon her flowing green locks a crown of jewels. Growing from her shoulders were wings, gorgeous in color and so light that they fluttered if the slightest breath of air reached them.

When the Scarecrow had bowed, as prettily as his straw stuffing would let him, before this beautiful creature, she looked upon him sweetly, and said:

“I am Oz, the Great and Terrible. Who are you, and why do you seek me?”

Now the Scarecrow, who had expected to see the great Head Dorothy had told him of, was much astonished; but he answered her bravely.

“I am only a Scarecrow, stuffed with straw. Therefore I have no brains, and I come to you praying that you will put brains in my head instead of straw, so that I may become as much a man as any other in your dominions.”

“Why should I do this for you?” asked the Lady.

“Because you are wise and powerful, and no one else can help me,” answered the Scarecrow.

“I never grant favors without some return,” said Oz; “but this much I will promise. If you will kill for me the Wicked Witch of the West, I will bestow upon you a great many brains, and such good brains that you will be the wisest man in all the Land of Oz.”

“I thought you asked Dorothy to kill the Witch,” said the Scarecrow, in surprise.

“So I did. I don’t care who kills her. But until she is dead I will not grant your wish. Now go, and do not seek me again until you have earned the brains you so greatly desire.”

The Scarecrow went sorrowfully back to his friends and told them what Oz had said; and Dorothy was surprised to find that the Great Wizard was not a Head, as she had seen him, but a lovely Lady.

“All the same,” said the Scarecrow, “she needs a heart as much as the Tin Woodman.”

On the next morning the soldier with the green whiskers came to the Tin Woodman and said:

“Oz has sent for you. Follow me.”

So the Tin Woodman followed him and came to the great Throne Room. He did not know whether he would find Oz a lovely Lady or a Head, but he hoped it would be the lovely Lady. “For,” he said to himself, “if it is the head, I am sure I shall not be given a heart, since a head has no heart of its own and therefore cannot feel for me. But if it is the lovely Lady I shall beg hard for a heart, for all ladies are themselves said to be kindly hearted.”

But when the Woodman entered the great Throne Room he saw neither the Head nor the Lady, for Oz had taken the shape of a most terrible Beast. It was nearly as big as an elephant, and the green throne seemed hardly strong enough to hold its weight. The Beast had a head like that of a rhinoceros, only there were five eyes in its face. There were five long arms growing out of its body, and it also had five long, slim legs. Thick, woolly hair covered every part of it, and a more dreadful-looking monster could not be imagined. It was fortunate the Tin Woodman had no heart at that moment, for it would have beat loud and fast from terror. But being only tin, the Woodman was not at all afraid, although he was much disappointed.

“I am Oz, the Great and Terrible,” spoke the Beast, in a voice that was one great roar. “Who are you, and why do you seek me?”

“I am a Woodman, and made of tin. Therefore I have no heart, and cannot love. I pray you to give me a heart that I may be as other men are.”

“Why should I do this?” demanded the Beast.

“Because I ask it, and you alone can grant my request,” answered the Woodman.

Oz gave a low growl at this, but said, gruffly: “If you indeed desire a heart, you must earn it.”

“How?” asked the Woodman.

“Help Dorothy to kill the Wicked Witch of the West,” replied the Beast. “When the Witch is dead, come to me, and I will then give you the biggest and kindest and most loving heart in all the Land of Oz.”

So the Tin Woodman was forced to return sorrowfully to his friends and tell them of the terrible Beast he had seen. They all wondered greatly at the many forms the Great Wizard could take upon himself, and the Lion said:

“If he is a Beast when I go to see him, I shall roar my loudest, and so frighten him that he will grant all I ask. And if he is the lovely Lady, I shall pretend to spring upon her, and so compel her to do my bidding. And if he is the great Head, he will be at my mercy; for I will roll this head all about the room until he promises to give us what we desire. So be of good cheer, my friends, for all will yet be well.”

The next morning the soldier with the green whiskers led the Lion to the great Throne Room and bade him enter the presence of Oz.

The Lion at once passed through the door, and glancing around saw, to his surprise, that before the throne was a Ball of Fire, so fierce and glowing he could scarcely bear to gaze upon it. His first thought was that Oz had by accident caught on fire and was burning up; but when he tried to go nearer, the heat was so intense that it singed his whiskers, and he crept back tremblingly to a spot nearer the door.

Then a low, quiet voice came from the Ball of Fire, and these were the words it spoke:

“I am Oz, the Great and Terrible. Who are you, and why do you seek me?”

And the Lion answered, “I am a Cowardly Lion, afraid of everything. I came to you to beg that you give me courage, so that in reality I may become the King of Beasts, as men call me.”

“Why should I give you courage?” demanded Oz.

“Because of all Wizards you are the greatest, and alone have power to grant my request,” answered the Lion.

The Ball of Fire burned fiercely for a time, and the voice said, “Bring me proof that the Wicked Witch is dead, and that moment I will give you courage. But as long as the Witch lives, you must remain a coward.”

The Lion was angry at this speech, but could say nothing in reply, and while he stood silently gazing at the Ball of Fire it became so furiously hot that he turned tail and rushed from the room. He was glad to find his friends waiting for him, and told them of his terrible interview with the Wizard.

“What shall we do now?” asked Dorothy sadly.

“There is only one thing we can do,” returned the Lion, “and that is to go to the land of the Winkies, seek out the Wicked Witch, and destroy her.”

“But suppose we cannot?” said the girl.

“Then I shall never have courage,” declared the Lion.

“And I shall never have brains,” added the Scarecrow.

“And I shall never have a heart,” spoke the Tin Woodman.

“And I shall never see Aunt Em and Uncle Henry,” said Dorothy, beginning to cry.

“Be careful!” cried the green girl. “The tears will fall on your green silk gown and spot it.”

So Dorothy dried her eyes and said, “I suppose we must try it; but I am sure I do not want to kill anybody, even to see Aunt Em again.”

“I will go with you; but I’m too much of a coward to kill the Witch,” said the Lion.

“I will go too,” declared the Scarecrow; “but I shall not be of much help to you, I am such a fool.”

“I haven’t the heart to harm even a Witch,” remarked the Tin Woodman; “but if you go I certainly shall go with you.”

Therefore it was decided to start upon their journey the next morning, and the Woodman sharpened his axe on a green grindstone and had all his joints properly oiled. The Scarecrow stuffed himself with fresh straw and Dorothy put new paint on his eyes that he might see better. The green girl, who was very kind to them, filled Dorothy’s basket with good things to eat, and fastened a little bell around Toto’s neck with a green ribbon.

They went to bed quite early and slept soundly until daylight, when they were awakened by the crowing of a green cock that lived in the back yard of the Palace, and the cackling of a hen that had laid a green egg.$kitap$, 1626) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 11, $kitap$XII. The Search for the Wicked Witch$kitap$, $kitap$The soldier with the green whiskers led them through the streets of the Emerald City until they reached the room where the Guardian of the Gates lived. This officer unlocked their spectacles to put them back in his great box, and then he politely opened the gate for our friends.

“Which road leads to the Wicked Witch of the West?” asked Dorothy.

“There is no road,” answered the Guardian of the Gates. “No one ever wishes to go that way.”

“How, then, are we to find her?” inquired the girl.

“That will be easy,” replied the man, “for when she knows you are in the country of the Winkies she will find you, and make you all her slaves.”

“Perhaps not,” said the Scarecrow, “for we mean to destroy her.”

“Oh, that is different,” said the Guardian of the Gates. “No one has ever destroyed her before, so I naturally thought she would make slaves of you, as she has of the rest. But take care; for she is wicked and fierce, and may not allow you to destroy her. Keep to the West, where the sun sets, and you cannot fail to find her.”

They thanked him and bade him goodbye, and turned toward the West, walking over fields of soft grass dotted here and there with daisies and buttercups. Dorothy still wore the pretty silk dress she had put on in the palace, but now, to her surprise, she found it was no longer green, but pure white. The ribbon around Toto’s neck had also lost its green color and was as white as Dorothy’s dress.

The Emerald City was soon left far behind. As they advanced the ground became rougher and hillier, for there were no farms nor houses in this country of the West, and the ground was untilled.

In the afternoon the sun shone hot in their faces, for there were no trees to offer them shade; so that before night Dorothy and Toto and the Lion were tired, and lay down upon the grass and fell asleep, with the Woodman and the Scarecrow keeping watch.

Now the Wicked Witch of the West had but one eye, yet that was as powerful as a telescope, and could see everywhere. So, as she sat in the door of her castle, she happened to look around and saw Dorothy lying asleep, with her friends all about her. They were a long distance off, but the Wicked Witch was angry to find them in her country; so she blew upon a silver whistle that hung around her neck.

At once there came running to her from all directions a pack of great wolves. They had long legs and fierce eyes and sharp teeth.

“Go to those people,” said the Witch, “and tear them to pieces.”

“Are you not going to make them your slaves?” asked the leader of the wolves.

“No,” she answered, “one is of tin, and one of straw; one is a girl and another a Lion. None of them is fit to work, so you may tear them into small pieces.”

“Very well,” said the wolf, and he dashed away at full speed, followed by the others.

It was lucky the Scarecrow and the Woodman were wide awake and heard the wolves coming.

“This is my fight,” said the Woodman, “so get behind me and I will meet them as they come.”

He seized his axe, which he had made very sharp, and as the leader of the wolves came on the Tin Woodman swung his arm and chopped the wolf’s head from its body, so that it immediately died. As soon as he could raise his axe another wolf came up, and he also fell under the sharp edge of the Tin Woodman’s weapon. There were forty wolves, and forty times a wolf was killed, so that at last they all lay dead in a heap before the Woodman.

Then he put down his axe and sat beside the Scarecrow, who said, “It was a good fight, friend.”

They waited until Dorothy awoke the next morning. The little girl was quite frightened when she saw the great pile of shaggy wolves, but the Tin Woodman told her all. She thanked him for saving them and sat down to breakfast, after which they started again upon their journey.

Now this same morning the Wicked Witch came to the door of her castle and looked out with her one eye that could see far off. She saw all her wolves lying dead, and the strangers still traveling through her country. This made her angrier than before, and she blew her silver whistle twice.

Straightway a great flock of wild crows came flying toward her, enough to darken the sky.

And the Wicked Witch said to the King Crow, “Fly at once to the strangers; peck out their eyes and tear them to pieces.”

The wild crows flew in one great flock toward Dorothy and her companions. When the little girl saw them coming she was afraid.

But the Scarecrow said, “This is my battle, so lie down beside me and you will not be harmed.”

So they all lay upon the ground except the Scarecrow, and he stood up and stretched out his arms. And when the crows saw him they were frightened, as these birds always are by scarecrows, and did not dare to come any nearer. But the King Crow said:

“It is only a stuffed man. I will peck his eyes out.”

The King Crow flew at the Scarecrow, who caught it by the head and twisted its neck until it died. And then another crow flew at him, and the Scarecrow twisted its neck also. There were forty crows, and forty times the Scarecrow twisted a neck, until at last all were lying dead beside him. Then he called to his companions to rise, and again they went upon their journey.

When the Wicked Witch looked out again and saw all her crows lying in a heap, she got into a terrible rage, and blew three times upon her silver whistle.

Forthwith there was heard a great buzzing in the air, and a swarm of black bees came flying toward her.

“Go to the strangers and sting them to death!” commanded the Witch, and the bees turned and flew rapidly until they came to where Dorothy and her friends were walking. But the Woodman had seen them coming, and the Scarecrow had decided what to do.

“Take out my straw and scatter it over the little girl and the dog and the Lion,” he said to the Woodman, “and the bees cannot sting them.” This the Woodman did, and as Dorothy lay close beside the Lion and held Toto in her arms, the straw covered them entirely.

The bees came and found no one but the Woodman to sting, so they flew at him and broke off all their stings against the tin, without hurting the Woodman at all. And as bees cannot live when their stings are broken that was the end of the black bees, and they lay scattered thick about the Woodman, like little heaps of fine coal.

Then Dorothy and the Lion got up, and the girl helped the Tin Woodman put the straw back into the Scarecrow again, until he was as good as ever. So they started upon their journey once more.

The Wicked Witch was so angry when she saw her black bees in little heaps like fine coal that she stamped her foot and tore her hair and gnashed her teeth. And then she called a dozen of her slaves, who were the Winkies, and gave them sharp spears, telling them to go to the strangers and destroy them.

The Winkies were not a brave people, but they had to do as they were told. So they marched away until they came near to Dorothy. Then the Lion gave a great roar and sprang towards them, and the poor Winkies were so frightened that they ran back as fast as they could.

When they returned to the castle the Wicked Witch beat them well with a strap, and sent them back to their work, after which she sat down to think what she should do next. She could not understand how all her plans to destroy these strangers had failed; but she was a powerful witch, as well as a wicked one, and she soon made up her mind how to act.

There was, in her cupboard, a Golden Cap, with a circle of diamonds and rubies running round it. This Golden Cap had a charm. Whoever owned it could call three times upon the Winged Monkeys, who would obey any order they were given. But no person could command these strange creatures more than three times. Twice already the Wicked Witch had used the charm of the Cap. Once was when she had made the Winkies her slaves, and set herself to rule over their country. The Winged Monkeys had helped her do this. The second time was when she had fought against the Great Oz himself, and driven him out of the land of the West. The Winged Monkeys had also helped her in doing this. Only once more could she use this Golden Cap, for which reason she did not like to do so until all her other powers were exhausted. But now that her fierce wolves and her wild crows and her stinging bees were gone, and her slaves had been scared away by the Cowardly Lion, she saw there was only one way left to destroy Dorothy and her friends.

So the Wicked Witch took the Golden Cap from her cupboard and placed it upon her head. Then she stood upon her left foot and said, slowly:

“Ep-pe, pep-pe, kak-ke!”

Next she stood upon her right foot and said:

“Hil-lo, hol-lo, hel-lo!”

After this she stood upon both feet and cried in a loud voice:

“Ziz-zy, zuz-zy, zik!”

Now the charm began to work. The sky was darkened, and a low rumbling sound was heard in the air. There was a rushing of many wings, a great chattering and laughing, and the sun came out of the dark sky to show the Wicked Witch surrounded by a crowd of monkeys, each with a pair of immense and powerful wings on his shoulders.

One, much bigger than the others, seemed to be their leader. He flew close to the Witch and said, “You have called us for the third and last time. What do you command?”

“Go to the strangers who are within my land and destroy them all except the Lion,” said the Wicked Witch. “Bring that beast to me, for I have a mind to harness him like a horse, and make him work.”

“Your commands shall be obeyed,” said the leader. Then, with a great deal of chattering and noise, the Winged Monkeys flew away to the place where Dorothy and her friends were walking.

Some of the Monkeys seized the Tin Woodman and carried him through the air until they were over a country thickly covered with sharp rocks. Here they dropped the poor Woodman, who fell a great distance to the rocks, where he lay so battered and dented that he could neither move nor groan.

Others of the Monkeys caught the Scarecrow, and with their long fingers pulled all of the straw out of his clothes and head. They made his hat and boots and clothes into a small bundle and threw it into the top branches of a tall tree.

The remaining Monkeys threw pieces of stout rope around the Lion and wound many coils about his body and head and legs, until he was unable to bite or scratch or struggle in any way. Then they lifted him up and flew away with him to the Witch’s castle, where he was placed in a small yard with a high iron fence around it, so that he could not escape.

But Dorothy they did not harm at all. She stood, with Toto in her arms, watching the sad fate of her comrades and thinking it would soon be her turn. The leader of the Winged Monkeys flew up to her, his long, hairy arms stretched out and his ugly face grinning terribly; but he saw the mark of the Good Witch’s kiss upon her forehead and stopped short, motioning the others not to touch her.

“We dare not harm this little girl,” he said to them, “for she is protected by the Power of Good, and that is greater than the Power of Evil. All we can do is to carry her to the castle of the Wicked Witch and leave her there.”

So, carefully and gently, they lifted Dorothy in their arms and carried her swiftly through the air until they came to the castle, where they set her down upon the front doorstep. Then the leader said to the Witch:

“We have obeyed you as far as we were able. The Tin Woodman and the Scarecrow are destroyed, and the Lion is tied up in your yard. The little girl we dare not harm, nor the dog she carries in her arms. Your power over our band is now ended, and you will never see us again.”

Then all the Winged Monkeys, with much laughing and chattering and noise, flew into the air and were soon out of sight.

The Wicked Witch was both surprised and worried when she saw the mark on Dorothy’s forehead, for she knew well that neither the Winged Monkeys nor she, herself, dare hurt the girl in any way. She looked down at Dorothy’s feet, and seeing the Silver Shoes, began to tremble with fear, for she knew what a powerful charm belonged to them. At first the Witch was tempted to run away from Dorothy; but she happened to look into the child’s eyes and saw how simple the soul behind them was, and that the little girl did not know of the wonderful power the Silver Shoes gave her. So the Wicked Witch laughed to herself, and thought, “I can still make her my slave, for she does not know how to use her power.” Then she said to Dorothy, harshly and severely:

“Come with me; and see that you mind everything I tell you, for if you do not I will make an end of you, as I did of the Tin Woodman and the Scarecrow.”

Dorothy followed her through many of the beautiful rooms in her castle until they came to the kitchen, where the Witch bade her clean the pots and kettles and sweep the floor and keep the fire fed with wood.

Dorothy went to work meekly, with her mind made up to work as hard as she could; for she was glad the Wicked Witch had decided not to kill her.

With Dorothy hard at work, the Witch thought she would go into the courtyard and harness the Cowardly Lion like a horse; it would amuse her, she was sure, to make him draw her chariot whenever she wished to go to drive. But as she opened the gate the Lion gave a loud roar and bounded at her so fiercely that the Witch was afraid, and ran out and shut the gate again.

“If I cannot harness you,” said the Witch to the Lion, speaking through the bars of the gate, “I can starve you. You shall have nothing to eat until you do as I wish.”

So after that she took no food to the imprisoned Lion; but every day she came to the gate at noon and asked, “Are you ready to be harnessed like a horse?”

And the Lion would answer, “No. If you come in this yard, I will bite you.”

The reason the Lion did not have to do as the Witch wished was that every night, while the woman was asleep, Dorothy carried him food from the cupboard. After he had eaten he would lie down on his bed of straw, and Dorothy would lie beside him and put her head on his soft, shaggy mane, while they talked of their troubles and tried to plan some way to escape. But they could find no way to get out of the castle, for it was constantly guarded by the yellow Winkies, who were the slaves of the Wicked Witch and too afraid of her not to do as she told them.

The girl had to work hard during the day, and often the Witch threatened to beat her with the same old umbrella she always carried in her hand. But, in truth, she did not dare to strike Dorothy, because of the mark upon her forehead. The child did not know this, and was full of fear for herself and Toto. Once the Witch struck Toto a blow with her umbrella and the brave little dog flew at her and bit her leg in return. The Witch did not bleed where she was bitten, for she was so wicked that the blood in her had dried up many years before.

Dorothy’s life became very sad as she grew to understand that it would be harder than ever to get back to Kansas and Aunt Em again. Sometimes she would cry bitterly for hours, with Toto sitting at her feet and looking into her face, whining dismally to show how sorry he was for his little mistress. Toto did not really care whether he was in Kansas or the Land of Oz so long as Dorothy was with him; but he knew the little girl was unhappy, and that made him unhappy too.

Now the Wicked Witch had a great longing to have for her own the Silver Shoes which the girl always wore. Her bees and her crows and her wolves were lying in heaps and drying up, and she had used up all the power of the Golden Cap; but if she could only get hold of the Silver Shoes, they would give her more power than all the other things she had lost. She watched Dorothy carefully, to see if she ever took off her shoes, thinking she might steal them. But the child was so proud of her pretty shoes that she never took them off except at night and when she took her bath. The Witch was too much afraid of the dark to dare go in Dorothy’s room at night to take the shoes, and her dread of water was greater than her fear of the dark, so she never came near when Dorothy was bathing. Indeed, the old Witch never touched water, nor ever let water touch her in any way.

But the wicked creature was very cunning, and she finally thought of a trick that would give her what she wanted. She placed a bar of iron in the middle of the kitchen floor, and then by her magic arts made the iron invisible to human eyes. So that when Dorothy walked across the floor she stumbled over the bar, not being able to see it, and fell at full length. She was not much hurt, but in her fall one of the Silver Shoes came off; and before she could reach it, the Witch had snatched it away and put it on her own skinny foot.

The wicked woman was greatly pleased with the success of her trick, for as long as she had one of the shoes she owned half the power of their charm, and Dorothy could not use it against her, even had she known how to do so.

The little girl, seeing she had lost one of her pretty shoes, grew angry, and said to the Witch, “Give me back my shoe!”

“I will not,” retorted the Witch, “for it is now my shoe, and not yours.”

“You are a wicked creature!” cried Dorothy. “You have no right to take my shoe from me.”

“I shall keep it, just the same,” said the Witch, laughing at her, “and someday I shall get the other one from you, too.”

This made Dorothy so very angry that she picked up the bucket of water that stood near and dashed it over the Witch, wetting her from head to foot.

Instantly the wicked woman gave a loud cry of fear, and then, as Dorothy looked at her in wonder, the Witch began to shrink and fall away.

“See what you have done!” she screamed. “In a minute I shall melt away.”

“I’m very sorry, indeed,” said Dorothy, who was truly frightened to see the Witch actually melting away like brown sugar before her very eyes.

“Didn’t you know water would be the end of me?” asked the Witch, in a wailing, despairing voice.

“Of course not,” answered Dorothy. “How should I?”

“Well, in a few minutes I shall be all melted, and you will have the castle to yourself. I have been wicked in my day, but I never thought a little girl like you would ever be able to melt me and end my wicked deeds. Look out⁠—here I go!”

With these words the Witch fell down in a brown, melted, shapeless mass and began to spread over the clean boards of the kitchen floor. Seeing that she had really melted away to nothing, Dorothy drew another bucket of water and threw it over the mess. She then swept it all out the door. After picking out the silver shoe, which was all that was left of the old woman, she cleaned and dried it with a cloth, and put it on her foot again. Then, being at last free to do as she chose, she ran out to the courtyard to tell the Lion that the Wicked Witch of the West had come to an end, and that they were no longer prisoners in a strange land.$kitap$, 1649) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 12, $kitap$XIII. The Rescue$kitap$, $kitap$The Cowardly Lion was much pleased to hear that the Wicked Witch had been melted by a bucket of water, and Dorothy at once unlocked the gate of his prison and set him free. They went in together to the castle, where Dorothy’s first act was to call all the Winkies together and tell them that they were no longer slaves.

There was great rejoicing among the yellow Winkies, for they had been made to work hard during many years for the Wicked Witch, who had always treated them with great cruelty. They kept this day as a holiday, then and ever after, and spent the time in feasting and dancing.

“If our friends, the Scarecrow and the Tin Woodman, were only with us,” said the Lion, “I should be quite happy.”

“Don’t you suppose we could rescue them?” asked the girl anxiously.

“We can try,” answered the Lion.

So they called the yellow Winkies and asked them if they would help to rescue their friends, and the Winkies said that they would be delighted to do all in their power for Dorothy, who had set them free from bondage. So she chose a number of the Winkies who looked as if they knew the most, and they all started away. They traveled that day and part of the next until they came to the rocky plain where the Tin Woodman lay, all battered and bent. His axe was near him, but the blade was rusted and the handle broken off short.

The Winkies lifted him tenderly in their arms, and carried him back to the Yellow Castle again, Dorothy shedding a few tears by the way at the sad plight of her old friend, and the Lion looking sober and sorry. When they reached the castle Dorothy said to the Winkies:

“Are any of your people tinsmiths?”

“Oh, yes. Some of us are very good tinsmiths,” they told her.

“Then bring them to me,” she said. And when the tinsmiths came, bringing with them all their tools in baskets, she inquired, “Can you straighten out those dents in the Tin Woodman, and bend him back into shape again, and solder him together where he is broken?”

The tinsmiths looked the Woodman over carefully and then answered that they thought they could mend him so he would be as good as ever. So they set to work in one of the big yellow rooms of the castle and worked for three days and four nights, hammering and twisting and bending and soldering and polishing and pounding at the legs and body and head of the Tin Woodman, until at last he was straightened out into his old form, and his joints worked as well as ever. To be sure, there were several patches on him, but the tinsmiths did a good job, and as the Woodman was not a vain man he did not mind the patches at all.

When, at last, he walked into Dorothy’s room and thanked her for rescuing him, he was so pleased that he wept tears of joy, and Dorothy had to wipe every tear carefully from his face with her apron, so his joints would not be rusted. At the same time her own tears fell thick and fast at the joy of meeting her old friend again, and these tears did not need to be wiped away. As for the Lion, he wiped his eyes so often with the tip of his tail that it became quite wet, and he was obliged to go out into the courtyard and hold it in the sun till it dried.

“If we only had the Scarecrow with us again,” said the Tin Woodman, when Dorothy had finished telling him everything that had happened, “I should be quite happy.”

“We must try to find him,” said the girl.

So she called the Winkies to help her, and they walked all that day and part of the next until they came to the tall tree in the branches of which the Winged Monkeys had tossed the Scarecrow’s clothes.

It was a very tall tree, and the trunk was so smooth that no one could climb it; but the Woodman said at once, “I’ll chop it down, and then we can get the Scarecrow’s clothes.”

Now while the tinsmiths had been at work mending the Woodman himself, another of the Winkies, who was a goldsmith, had made an axe-handle of solid gold and fitted it to the Woodman’s axe, instead of the old broken handle. Others polished the blade until all the rust was removed and it glistened like burnished silver.

As soon as he had spoken, the Tin Woodman began to chop, and in a short time the tree fell over with a crash, whereupon the Scarecrow’s clothes fell out of the branches and rolled off on the ground.

Dorothy picked them up and had the Winkies carry them back to the castle, where they were stuffed with nice, clean straw; and behold! here was the Scarecrow, as good as ever, thanking them over and over again for saving him.

Now that they were reunited, Dorothy and her friends spent a few happy days at the Yellow Castle, where they found everything they needed to make them comfortable.

But one day the girl thought of Aunt Em, and said, “We must go back to Oz, and claim his promise.”

“Yes,” said the Woodman, “at last I shall get my heart.”

“And I shall get my brains,” added the Scarecrow joyfully.

“And I shall get my courage,” said the Lion thoughtfully.

“And I shall get back to Kansas,” cried Dorothy, clapping her hands. “Oh, let us start for the Emerald City tomorrow!”

This they decided to do. The next day they called the Winkies together and bade them goodbye. The Winkies were sorry to have them go, and they had grown so fond of the Tin Woodman that they begged him to stay and rule over them and the Yellow Land of the West. Finding they were determined to go, the Winkies gave Toto and the Lion each a golden collar; and to Dorothy they presented a beautiful bracelet studded with diamonds; and to the Scarecrow they gave a gold-headed walking stick, to keep him from stumbling; and to the Tin Woodman they offered a silver oilcan, inlaid with gold and set with precious jewels.

Every one of the travelers made the Winkies a pretty speech in return, and all shook hands with them until their arms ached.

Dorothy went to the Witch’s cupboard to fill her basket with food for the journey, and there she saw the Golden Cap. She tried it on her own head and found that it fitted her exactly. She did not know anything about the charm of the Golden Cap, but she saw that it was pretty, so she made up her mind to wear it and carry her sunbonnet in the basket.

Then, being prepared for the journey, they all started for the Emerald City; and the Winkies gave them three cheers and many good wishes to carry with them.$kitap$, 548) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 13, $kitap$XIV. The Winged Monkeys$kitap$, $kitap$You will remember there was no road⁠—not even a pathway⁠—between the castle of the Wicked Witch and the Emerald City. When the four travelers went in search of the Witch she had seen them coming, and so sent the Winged Monkeys to bring them to her. It was much harder to find their way back through the big fields of buttercups and yellow daisies than it was being carried. They knew, of course, they must go straight east, toward the rising sun; and they started off in the right way. But at noon, when the sun was over their heads, they did not know which was east and which was west, and that was the reason they were lost in the great fields. They kept on walking, however, and at night the moon came out and shone brightly. So they lay down among the sweet smelling yellow flowers and slept soundly until morning⁠—all but the Scarecrow and the Tin Woodman.

The next morning the sun was behind a cloud, but they started on, as if they were quite sure which way they were going.

“If we walk far enough,” said Dorothy, “I am sure we shall sometime come to some place.”

But day by day passed away, and they still saw nothing before them but the scarlet fields. The Scarecrow began to grumble a bit.

“We have surely lost our way,” he said, “and unless we find it again in time to reach the Emerald City, I shall never get my brains.”

“Nor I my heart,” declared the Tin Woodman. “It seems to me I can scarcely wait till I get to Oz, and you must admit this is a very long journey.”

“You see,” said the Cowardly Lion, with a whimper, “I haven’t the courage to keep tramping forever, without getting anywhere at all.”

Then Dorothy lost heart. She sat down on the grass and looked at her companions, and they sat down and looked at her, and Toto found that for the first time in his life he was too tired to chase a butterfly that flew past his head. So he put out his tongue and panted and looked at Dorothy as if to ask what they should do next.

“Suppose we call the field mice,” she suggested. “They could probably tell us the way to the Emerald City.”

“To be sure they could,” cried the Scarecrow. “Why didn’t we think of that before?”

Dorothy blew the little whistle she had always carried about her neck since the Queen of the Mice had given it to her. In a few minutes they heard the pattering of tiny feet, and many of the small gray mice came running up to her. Among them was the Queen herself, who asked, in her squeaky little voice:

“What can I do for my friends?”

“We have lost our way,” said Dorothy. “Can you tell us where the Emerald City is?”

“Certainly,” answered the Queen; “but it is a great way off, for you have had it at your backs all this time.” Then she noticed Dorothy’s Golden Cap, and said, “Why don’t you use the charm of the Cap, and call the Winged Monkeys to you? They will carry you to the City of Oz in less than an hour.”

“I didn’t know there was a charm,” answered Dorothy, in surprise. “What is it?”

“It is written inside the Golden Cap,” replied the Queen of the Mice. “But if you are going to call the Winged Monkeys we must run away, for they are full of mischief and think it great fun to plague us.”

“Won’t they hurt me?” asked the girl anxiously.

“Oh, no. They must obey the wearer of the Cap. Goodbye!” And she scampered out of sight, with all the mice hurrying after her.

Dorothy looked inside the Golden Cap and saw some words written upon the lining. These, she thought, must be the charm, so she read the directions carefully and put the Cap upon her head.

“Ep-pe, pep-pe, kak-ke!” she said, standing on her left foot.

“What did you say?” asked the Scarecrow, who did not know what she was doing.

“Hil-lo, hol-lo, hel-lo!” Dorothy went on, standing this time on her right foot.

“Hello!” replied the Tin Woodman calmly.

“Ziz-zy, zuz-zy, zik!” said Dorothy, who was now standing on both feet. This ended the saying of the charm, and they heard a great chattering and flapping of wings, as the band of Winged Monkeys flew up to them.

The King bowed low before Dorothy, and asked, “What is your command?”

“We wish to go to the Emerald City,” said the child, “and we have lost our way.”

“We will carry you,” replied the King, and no sooner had he spoken than two of the Monkeys caught Dorothy in their arms and flew away with her. Others took the Scarecrow and the Woodman and the Lion, and one little Monkey seized Toto and flew after them, although the dog tried hard to bite him.

The Scarecrow and the Tin Woodman were rather frightened at first, for they remembered how badly the Winged Monkeys had treated them before; but they saw that no harm was intended, so they rode through the air quite cheerfully, and had a fine time looking at the pretty gardens and woods far below them.

Dorothy found herself riding easily between two of the biggest Monkeys, one of them the King himself. They had made a chair of their hands and were careful not to hurt her.

“Why do you have to obey the charm of the Golden Cap?” she asked.

“That is a long story,” answered the King, with a winged laugh; “but as we have a long journey before us, I will pass the time by telling you about it, if you wish.”

“I shall be glad to hear it,” she replied.

“Once,” began the leader, “we were a free people, living happily in the great forest, flying from tree to tree, eating nuts and fruit, and doing just as we pleased without calling anybody master. Perhaps some of us were rather too full of mischief at times, flying down to pull the tails of the animals that had no wings, chasing birds, and throwing nuts at the people who walked in the forest. But we were careless and happy and full of fun, and enjoyed every minute of the day. This was many years ago, long before Oz came out of the clouds to rule over this land.

“There lived here then, away at the North, a beautiful princess, who was also a powerful sorceress. All her magic was used to help the people, and she was never known to hurt anyone who was good. Her name was Gayelette, and she lived in a handsome palace built from great blocks of ruby. Everyone loved her, but her greatest sorrow was that she could find no one to love in return, since all the men were much too stupid and ugly to mate with one so beautiful and wise. At last, however, she found a boy who was handsome and manly and wise beyond his years. Gayelette made up her mind that when he grew to be a man she would make him her husband, so she took him to her ruby palace and used all her magic powers to make him as strong and good and lovely as any woman could wish. When he grew to manhood, Quelala, as he was called, was said to be the best and wisest man in all the land, while his manly beauty was so great that Gayelette loved him dearly, and hastened to make everything ready for the wedding.

“My grandfather was at that time the King of the Winged Monkeys which lived in the forest near Gayelette’s palace, and the old fellow loved a joke better than a good dinner. One day, just before the wedding, my grandfather was flying out with his band when he saw Quelala walking beside the river. He was dressed in a rich costume of pink silk and purple velvet, and my grandfather thought he would see what he could do. At his word the band flew down and seized Quelala, carried him in their arms until they were over the middle of the river, and then dropped him into the water.

“ ‘Swim out, my fine fellow,’ cried my grandfather, ‘and see if the water has spotted your clothes.’ Quelala was much too wise not to swim, and he was not in the least spoiled by all his good fortune. He laughed, when he came to the top of the water, and swam in to shore. But when Gayelette came running out to him she found his silks and velvet all ruined by the river.

“The princess was angry, and she knew, of course, who did it. She had all the Winged Monkeys brought before her, and she said at first that their wings should be tied and they should be treated as they had treated Quelala, and dropped in the river. But my grandfather pleaded hard, for he knew the Monkeys would drown in the river with their wings tied, and Quelala said a kind word for them also; so that Gayelette finally spared them, on condition that the Winged Monkeys should ever after do three times the bidding of the owner of the Golden Cap. This Cap had been made for a wedding present to Quelala, and it is said to have cost the princess half her kingdom. Of course my grandfather and all the other Monkeys at once agreed to the condition, and that is how it happens that we are three times the slaves of the owner of the Golden Cap, whosoever he may be.”

“And what became of them?” asked Dorothy, who had been greatly interested in the story.

“Quelala being the first owner of the Golden Cap,” replied the Monkey, “he was the first to lay his wishes upon us. As his bride could not bear the sight of us, he called us all to him in the forest after he had married her and ordered us always to keep where she could never again set eyes on a Winged Monkey, which we were glad to do, for we were all afraid of her.

“This was all we ever had to do until the Golden Cap fell into the hands of the Wicked Witch of the West, who made us enslave the Winkies, and afterward drive Oz himself out of the Land of the West. Now the Golden Cap is yours, and three times you have the right to lay your wishes upon us.”

As the Monkey King finished his story Dorothy looked down and saw the green, shining walls of the Emerald City before them. She wondered at the rapid flight of the Monkeys, but was glad the journey was over. The strange creatures set the travelers down carefully before the gate of the City, the King bowed low to Dorothy, and then flew swiftly away, followed by all his band.

“That was a good ride,” said the little girl.

“Yes, and a quick way out of our troubles,” replied the Lion. “How lucky it was you brought away that wonderful Cap!”$kitap$, 861) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 14, $kitap$XV. The Discovery of Oz, the Terrible$kitap$, $kitap$The four travelers walked up to the great gate of Emerald City and rang the bell. After ringing several times, it was opened by the same Guardian of the Gates they had met before.

“What! are you back again?” he asked, in surprise.

“Do you not see us?” answered the Scarecrow.

“But I thought you had gone to visit the Wicked Witch of the West.”

“We did visit her,” said the Scarecrow.

“And she let you go again?” asked the man, in wonder.

“She could not help it, for she is melted,” explained the Scarecrow.

“Melted! Well, that is good news, indeed,” said the man. “Who melted her?”

“It was Dorothy,” said the Lion gravely.

“Good gracious!” exclaimed the man, and he bowed very low indeed before her.

Then he led them into his little room and locked the spectacles from the great box on all their eyes, just as he had done before. Afterward they passed on through the gate into the Emerald City. When the people heard from the Guardian of the Gates that Dorothy had melted the Wicked Witch of the West, they all gathered around the travelers and followed them in a great crowd to the Palace of Oz.

The soldier with the green whiskers was still on guard before the door, but he let them in at once, and they were again met by the beautiful green girl, who showed each of them to their old rooms at once, so they might rest until the Great Oz was ready to receive them.

The soldier had the news carried straight to Oz that Dorothy and the other travelers had come back again, after destroying the Wicked Witch; but Oz made no reply. They thought the Great Wizard would send for them at once, but he did not. They had no word from him the next day, nor the next, nor the next. The waiting was tiresome and wearing, and at last they grew vexed that Oz should treat them in so poor a fashion, after sending them to undergo hardships and slavery. So the Scarecrow at last asked the green girl to take another message to Oz, saying if he did not let them in to see him at once they would call the Winged Monkeys to help them, and find out whether he kept his promises or not. When the Wizard was given this message he was so frightened that he sent word for them to come to the Throne Room at four minutes after nine o’clock the next morning. He had once met the Winged Monkeys in the Land of the West, and he did not wish to meet them again.

The four travelers passed a sleepless night, each thinking of the gift Oz had promised to bestow on him. Dorothy fell asleep only once, and then she dreamed she was in Kansas, where Aunt Em was telling her how glad she was to have her little girl at home again.

Promptly at nine o’clock the next morning the green-whiskered soldier came to them, and four minutes later they all went into the Throne Room of the Great Oz.

Of course each one of them expected to see the Wizard in the shape he had taken before, and all were greatly surprised when they looked about and saw no one at all in the room. They kept close to the door and closer to one another, for the stillness of the empty room was more dreadful than any of the forms they had seen Oz take.

Presently they heard a solemn Voice, that seemed to come from somewhere near the top of the great dome, and it said:

“I am Oz, the Great and Terrible. Why do you seek me?”

They looked again in every part of the room, and then, seeing no one, Dorothy asked, “Where are you?”

“I am everywhere,” answered the Voice, “but to the eyes of common mortals I am invisible. I will now seat myself upon my throne, that you may converse with me.” Indeed, the Voice seemed just then to come straight from the throne itself; so they walked toward it and stood in a row while Dorothy said:

“We have come to claim our promise, O Oz.”

“What promise?” asked Oz.

“You promised to send me back to Kansas when the Wicked Witch was destroyed,” said the girl.

“And you promised to give me brains,” said the Scarecrow.

“And you promised to give me a heart,” said the Tin Woodman.

“And you promised to give me courage,” said the Cowardly Lion.

“Is the Wicked Witch really destroyed?” asked the Voice, and Dorothy thought it trembled a little.

“Yes,” she answered, “I melted her with a bucket of water.”

“Dear me,” said the Voice, “how sudden! Well, come to me tomorrow, for I must have time to think it over.”

“You’ve had plenty of time already,” said the Tin Woodman angrily.

“We shan’t wait a day longer,” said the Scarecrow.

“You must keep your promises to us!” exclaimed Dorothy.

The Lion thought it might be as well to frighten the Wizard, so he gave a large, loud roar, which was so fierce and dreadful that Toto jumped away from him in alarm and tipped over the screen that stood in a corner. As it fell with a crash they looked that way, and the next moment all of them were filled with wonder. For they saw, standing in just the spot the screen had hidden, a little old man, with a bald head and a wrinkled face, who seemed to be as much surprised as they were. The Tin Woodman, raising his axe, rushed toward the little man and cried out, “Who are you?”

“I am Oz, the Great and Terrible,” said the little man, in a trembling voice. “But don’t strike me⁠—please don’t⁠—and I’ll do anything you want me to.”

Our friends looked at him in surprise and dismay.

“I thought Oz was a great Head,” said Dorothy.

“And I thought Oz was a lovely Lady,” said the Scarecrow.

“And I thought Oz was a terrible Beast,” said the Tin Woodman.

“And I thought Oz was a Ball of Fire,” exclaimed the Lion.

“No, you are all wrong,” said the little man meekly. “I have been making believe.”

“Making believe!” cried Dorothy. “Are you not a Great Wizard?”

“Hush, my dear,” he said. “Don’t speak so loud, or you will be overheard⁠—and I should be ruined. I’m supposed to be a Great Wizard.”

“And aren’t you?” she asked.

“Not a bit of it, my dear; I’m just a common man.”

“You’re more than that,” said the Scarecrow, in a grieved tone; “you’re a humbug.”

“Exactly so!” declared the little man, rubbing his hands together as if it pleased him. “I am a humbug.”

“But this is terrible,” said the Tin Woodman. “How shall I ever get my heart?”

“Or I my courage?” asked the Lion.

“Or I my brains?” wailed the Scarecrow, wiping the tears from his eyes with his coat sleeve.

“My dear friends,” said Oz, “I pray you not to speak of these little things. Think of me, and the terrible trouble I’m in at being found out.”

“Doesn’t anyone else know you’re a humbug?” asked Dorothy.

“No one knows it but you four⁠—and myself,” replied Oz. “I have fooled everyone so long that I thought I should never be found out. It was a great mistake my ever letting you into the Throne Room. Usually I will not see even my subjects, and so they believe I am something terrible.”

“But, I don’t understand,” said Dorothy, in bewilderment. “How was it that you appeared to me as a great Head?”

“That was one of my tricks,” answered Oz. “Step this way, please, and I will tell you all about it.”

He led the way to a small chamber in the rear of the Throne Room, and they all followed him. He pointed to one corner, in which lay the great Head, made out of many thicknesses of paper, and with a carefully painted face.

“This I hung from the ceiling by a wire,” said Oz. “I stood behind the screen and pulled a thread, to make the eyes move and the mouth open.”

“But how about the voice?” she inquired.

“Oh, I am a ventriloquist,” said the little man. “I can throw the sound of my voice wherever I wish, so that you thought it was coming out of the Head. Here are the other things I used to deceive you.” He showed the Scarecrow the dress and the mask he had worn when he seemed to be the lovely Lady. And the Tin Woodman saw that his terrible Beast was nothing but a lot of skins, sewn together, with slats to keep their sides out. As for the Ball of Fire, the false Wizard had hung that also from the ceiling. It was really a ball of cotton, but when oil was poured upon it the ball burned fiercely.

“Really,” said the Scarecrow, “you ought to be ashamed of yourself for being such a humbug.”

“I am⁠—I certainly am,” answered the little man sorrowfully; “but it was the only thing I could do. Sit down, please, there are plenty of chairs; and I will tell you my story.”

So they sat down and listened while he told the following tale.

“I was born in Omaha⁠—”

“Why, that isn’t very far from Kansas!” cried Dorothy.

“No, but it’s farther from here,” he said, shaking his head at her sadly. “When I grew up I became a ventriloquist, and at that I was very well trained by a great master. I can imitate any kind of a bird or beast.” Here he mewed so like a kitten that Toto pricked up his ears and looked everywhere to see where she was. “After a time,” continued Oz, “I tired of that, and became a balloonist.”

“What is that?” asked Dorothy.

“A man who goes up in a balloon on circus day, so as to draw a crowd of people together and get them to pay to see the circus,” he explained.

“Oh,” she said, “I know.”

“Well, one day I went up in a balloon and the ropes got twisted, so that I couldn’t come down again. It went way up above the clouds, so far that a current of air struck it and carried it many, many miles away. For a day and a night I traveled through the air, and on the morning of the second day I awoke and found the balloon floating over a strange and beautiful country.

“It came down gradually, and I was not hurt a bit. But I found myself in the midst of a strange people, who, seeing me come from the clouds, thought I was a great Wizard. Of course I let them think so, because they were afraid of me, and promised to do anything I wished them to.

“Just to amuse myself, and keep the good people busy, I ordered them to build this City, and my Palace; and they did it all willingly and well. Then I thought, as the country was so green and beautiful, I would call it the Emerald City; and to make the name fit better I put green spectacles on all the people, so that everything they saw was green.”

“But isn’t everything here green?” asked Dorothy.

“No more than in any other city,” replied Oz; “but when you wear green spectacles, why of course everything you see looks green to you. The Emerald City was built a great many years ago, for I was a young man when the balloon brought me here, and I am a very old man now. But my people have worn green glasses on their eyes so long that most of them think it really is an Emerald City, and it certainly is a beautiful place, abounding in jewels and precious metals, and every good thing that is needed to make one happy. I have been good to the people, and they like me; but ever since this Palace was built, I have shut myself up and would not see any of them.

“One of my greatest fears was the Witches, for while I had no magical powers at all I soon found out that the Witches were really able to do wonderful things. There were four of them in this country, and they ruled the people who live in the North and South and East and West. Fortunately, the Witches of the North and South were good, and I knew they would do me no harm; but the Witches of the East and West were terribly wicked, and had they not thought I was more powerful than they themselves, they would surely have destroyed me. As it was, I lived in deadly fear of them for many years; so you can imagine how pleased I was when I heard your house had fallen on the Wicked Witch of the East. When you came to me, I was willing to promise anything if you would only do away with the other Witch; but, now that you have melted her, I am ashamed to say that I cannot keep my promises.”

“I think you are a very bad man,” said Dorothy.

“Oh, no, my dear; I’m really a very good man, but I’m a very bad Wizard, I must admit.”

“Can’t you give me brains?” asked the Scarecrow.

“You don’t need them. You are learning something every day. A baby has brains, but it doesn’t know much. Experience is the only thing that brings knowledge, and the longer you are on earth the more experience you are sure to get.”

“That may all be true,” said the Scarecrow, “but I shall be very unhappy unless you give me brains.”

The false Wizard looked at him carefully.

“Well,” he said with a sigh, “I’m not much of a magician, as I said; but if you will come to me tomorrow morning, I will stuff your head with brains. I cannot tell you how to use them, however; you must find that out for yourself.”

“Oh, thank you⁠—thank you!” cried the Scarecrow. “I’ll find a way to use them, never fear!”

“But how about my courage?” asked the Lion anxiously.

“You have plenty of courage, I am sure,” answered Oz. “All you need is confidence in yourself. There is no living thing that is not afraid when it faces danger. The true courage is in facing danger when you are afraid, and that kind of courage you have in plenty.”

“Perhaps I have, but I’m scared just the same,” said the Lion. “I shall really be very unhappy unless you give me the sort of courage that makes one forget he is afraid.”

“Very well, I will give you that sort of courage tomorrow,” replied Oz.

“How about my heart?” asked the Tin Woodman.

“Why, as for that,” answered Oz, “I think you are wrong to want a heart. It makes most people unhappy. If you only knew it, you are in luck not to have a heart.”

“That must be a matter of opinion,” said the Tin Woodman. “For my part, I will bear all the unhappiness without a murmur, if you will give me the heart.”

“Very well,” answered Oz meekly. “Come to me tomorrow and you shall have a heart. I have played Wizard for so many years that I may as well continue the part a little longer.”

“And now,” said Dorothy, “how am I to get back to Kansas?”

“We shall have to think about that,” replied the little man. “Give me two or three days to consider the matter and I’ll try to find a way to carry you over the desert. In the meantime you shall all be treated as my guests, and while you live in the Palace my people will wait upon you and obey your slightest wish. There is only one thing I ask in return for my help⁠—such as it is. You must keep my secret and tell no one I am a humbug.”

They agreed to say nothing of what they had learned, and went back to their rooms in high spirits. Even Dorothy had hope that “The Great and Terrible Humbug,” as she called him, would find a way to send her back to Kansas, and if he did she was willing to forgive him everything.$kitap$, 1250) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 15, $kitap$XVI. The Magic Art of the Great Humbug$kitap$, $kitap$Next morning the Scarecrow said to his friends:

“Congratulate me. I am going to Oz to get my brains at last. When I return I shall be as other men are.”

“I have always liked you as you were,” said Dorothy simply.

“It is kind of you to like a Scarecrow,” he replied. “But surely you will think more of me when you hear the splendid thoughts my new brain is going to turn out.” Then he said goodbye to them all in a cheerful voice and went to the Throne Room, where he rapped upon the door.

“Come in,” said Oz.

The Scarecrow went in and found the little man sitting down by the window, engaged in deep thought.

“I have come for my brains,” remarked the Scarecrow, a little uneasily.

“Oh, yes; sit down in that chair, please,” replied Oz. “You must excuse me for taking your head off, but I shall have to do it in order to put your brains in their proper place.”

“That’s all right,” said the Scarecrow. “You are quite welcome to take my head off, as long as it will be a better one when you put it on again.”

So the Wizard unfastened his head and emptied out the straw. Then he entered the back room and took up a measure of bran, which he mixed with a great many pins and needles. Having shaken them together thoroughly, he filled the top of the Scarecrow’s head with the mixture and stuffed the rest of the space with straw, to hold it in place.

When he had fastened the Scarecrow’s head on his body again he said to him, “Hereafter you will be a great man, for I have given you a lot of bran-new brains.”

The Scarecrow was both pleased and proud at the fulfillment of his greatest wish, and having thanked Oz warmly he went back to his friends.

Dorothy looked at him curiously. His head was quite bulged out at the top with brains.

“How do you feel?” she asked.

“I feel wise indeed,” he answered earnestly. “When I get used to my brains I shall know everything.”

“Why are those needles and pins sticking out of your head?” asked the Tin Woodman.

“That is proof that he is sharp,” remarked the Lion.

“Well, I must go to Oz and get my heart,” said the Woodman. So he walked to the Throne Room and knocked at the door.

“Come in,” called Oz, and the Woodman entered and said, “I have come for my heart.”

“Very well,” answered the little man. “But I shall have to cut a hole in your breast, so I can put your heart in the right place. I hope it won’t hurt you.”

“Oh, no,” answered the Woodman. “I shall not feel it at all.”

So Oz brought a pair of tinsmith’s shears and cut a small, square hole in the left side of the Tin Woodman’s breast. Then, going to a chest of drawers, he took out a pretty heart, made entirely of silk and stuffed with sawdust.

“Isn’t it a beauty?” he asked.

“It is, indeed!” replied the Woodman, who was greatly pleased. “But is it a kind heart?”

“Oh, very!” answered Oz. He put the heart in the Woodman’s breast and then replaced the square of tin, soldering it neatly together where it had been cut.

“There,” said he; “now you have a heart that any man might be proud of. I’m sorry I had to put a patch on your breast, but it really couldn’t be helped.”

“Never mind the patch,” exclaimed the happy Woodman. “I am very grateful to you, and shall never forget your kindness.”

“Don’t speak of it,” replied Oz.

Then the Tin Woodman went back to his friends, who wished him every joy on account of his good fortune.

The Lion now walked to the Throne Room and knocked at the door.

“Come in,” said Oz.

“I have come for my courage,” announced the Lion, entering the room.

“Very well,” answered the little man; “I will get it for you.”

He went to a cupboard and reaching up to a high shelf took down a square green bottle, the contents of which he poured into a green-gold dish, beautifully carved. Placing this before the Cowardly Lion, who sniffed at it as if he did not like it, the Wizard said:

“Drink.”

“What is it?” asked the Lion.

“Well,” answered Oz, “if it were inside of you, it would be courage. You know, of course, that courage is always inside one; so that this really cannot be called courage until you have swallowed it. Therefore I advise you to drink it as soon as possible.”

The Lion hesitated no longer, but drank till the dish was empty.

“How do you feel now?” asked Oz.

“Full of courage,” replied the Lion, who went joyfully back to his friends to tell them of his good fortune.

Oz, left to himself, smiled to think of his success in giving the Scarecrow and the Tin Woodman and the Lion exactly what they thought they wanted. “How can I help being a humbug,” he said, “when all these people make me do things that everybody knows can’t be done? It was easy to make the Scarecrow and the Lion and the Woodman happy, because they imagined I could do anything. But it will take more than imagination to carry Dorothy back to Kansas, and I’m sure I don’t know how it can be done.”$kitap$, 422) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 16, $kitap$XVII. How the Balloon Was Launched$kitap$, $kitap$For three days Dorothy heard nothing from Oz. These were sad days for the little girl, although her friends were all quite happy and contented. The Scarecrow told them there were wonderful thoughts in his head; but he would not say what they were because he knew no one could understand them but himself. When the Tin Woodman walked about he felt his heart rattling around in his breast; and he told Dorothy he had discovered it to be a kinder and more tender heart than the one he had owned when he was made of flesh. The Lion declared he was afraid of nothing on earth, and would gladly face an army or a dozen of the fierce Kalidahs.

Thus each of the little party was satisfied except Dorothy, who longed more than ever to get back to Kansas.

On the fourth day, to her great joy, Oz sent for her, and when she entered the Throne Room he greeted her pleasantly:

“Sit down, my dear; I think I have found the way to get you out of this country.”

“And back to Kansas?” she asked eagerly.

“Well, I’m not sure about Kansas,” said Oz, “for I haven’t the faintest notion which way it lies. But the first thing to do is to cross the desert, and then it should be easy to find your way home.”

“How can I cross the desert?” she inquired.

“Well, I’ll tell you what I think,” said the little man. “You see, when I came to this country it was in a balloon. You also came through the air, being carried by a cyclone. So I believe the best way to get across the desert will be through the air. Now, it is quite beyond my powers to make a cyclone; but I’ve been thinking the matter over, and I believe I can make a balloon.”

“How?” asked Dorothy.

“A balloon,” said Oz, “is made of silk, which is coated with glue to keep the gas in it. I have plenty of silk in the Palace, so it will be no trouble to make the balloon. But in all this country there is no gas to fill the balloon with, to make it float.”

“If it won’t float,” remarked Dorothy, “it will be of no use to us.”

“True,” answered Oz. “But there is another way to make it float, which is to fill it with hot air. Hot air isn’t as good as gas, for if the air should get cold the balloon would come down in the desert, and we should be lost.”

“We!” exclaimed the girl. “Are you going with me?”

“Yes, of course,” replied Oz. “I am tired of being such a humbug. If I should go out of this Palace my people would soon discover I am not a Wizard, and then they would be vexed with me for having deceived them. So I have to stay shut up in these rooms all day, and it gets tiresome. I’d much rather go back to Kansas with you and be in a circus again.”

“I shall be glad to have your company,” said Dorothy.

“Thank you,” he answered. “Now, if you will help me sew the silk together, we will begin to work on our balloon.”

So Dorothy took a needle and thread, and as fast as Oz cut the strips of silk into proper shape the girl sewed them neatly together. First there was a strip of light green silk, then a strip of dark green and then a strip of emerald green; for Oz had a fancy to make the balloon in different shades of the color about them. It took three days to sew all the strips together, but when it was finished they had a big bag of green silk more than twenty feet long.

Then Oz painted it on the inside with a coat of thin glue, to make it airtight, after which he announced that the balloon was ready.

“But we must have a basket to ride in,” he said. So he sent the soldier with the green whiskers for a big clothes basket, which he fastened with many ropes to the bottom of the balloon.

When it was all ready, Oz sent word to his people that he was going to make a visit to a great brother Wizard who lived in the clouds. The news spread rapidly throughout the city and everyone came to see the wonderful sight.

Oz ordered the balloon carried out in front of the Palace, and the people gazed upon it with much curiosity. The Tin Woodman had chopped a big pile of wood, and now he made a fire of it, and Oz held the bottom of the balloon over the fire so that the hot air that arose from it would be caught in the silken bag. Gradually the balloon swelled out and rose into the air, until finally the basket just touched the ground.

Then Oz got into the basket and said to all the people in a loud voice:

“I am now going away to make a visit. While I am gone the Scarecrow will rule over you. I command you to obey him as you would me.”

The balloon was by this time tugging hard at the rope that held it to the ground, for the air within it was hot, and this made it so much lighter in weight than the air without that it pulled hard to rise into the sky.

“Come, Dorothy!” cried the Wizard. “Hurry up, or the balloon will fly away.”

“I can’t find Toto anywhere,” replied Dorothy, who did not wish to leave her little dog behind. Toto had run into the crowd to bark at a kitten, and Dorothy at last found him. She picked him up and ran towards the balloon.

She was within a few steps of it, and Oz was holding out his hands to help her into the basket, when, crack! went the ropes, and the balloon rose into the air without her.

“Come back!” she screamed. “I want to go, too!”

“I can’t come back, my dear,” called Oz from the basket. “Goodbye!”

“Goodbye!” shouted everyone, and all eyes were turned upward to where the Wizard was riding in the basket, rising every moment farther and farther into the sky.

And that was the last any of them ever saw of Oz, the Wonderful Wizard, though he may have reached Omaha safely, and be there now, for all we know. But the people remembered him lovingly, and said to one another:

“Oz was always our friend. When he was here he built for us this beautiful Emerald City, and now he is gone he has left the Wise Scarecrow to rule over us.”

Still, for many days they grieved over the loss of the Wonderful Wizard, and would not be comforted.$kitap$, 509) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 17, $kitap$XVIII. Away to the South$kitap$, $kitap$Dorothy wept bitterly at the passing of her hope to get home to Kansas again; but when she thought it all over she was glad she had not gone up in a balloon. And she also felt sorry at losing Oz, and so did her companions.

The Tin Woodman came to her and said:

“Truly I should be ungrateful if I failed to mourn for the man who gave me my lovely heart. I should like to cry a little because Oz is gone, if you will kindly wipe away my tears, so that I shall not rust.”

“With pleasure,” she answered, and brought a towel at once. Then the Tin Woodman wept for several minutes, and she watched the tears carefully and wiped them away with the towel. When he had finished, he thanked her kindly and oiled himself thoroughly with his jeweled oilcan, to guard against mishap.

The Scarecrow was now the ruler of the Emerald City, and although he was not a Wizard the people were proud of him. “For,” they said, “there is not another city in all the world that is ruled by a stuffed man.” And, so far as they knew, they were quite right.

The morning after the balloon had gone up with Oz, the four travelers met in the Throne Room and talked matters over. The Scarecrow sat in the big throne and the others stood respectfully before him.

“We are not so unlucky,” said the new ruler, “for this Palace and the Emerald City belong to us, and we can do just as we please. When I remember that a short time ago I was up on a pole in a farmer’s cornfield, and that now I am the ruler of this beautiful City, I am quite satisfied with my lot.”

“I also,” said the Tin Woodman, “am well-pleased with my new heart; and, really, that was the only thing I wished in all the world.”

“For my part, I am content in knowing I am as brave as any beast that ever lived, if not braver,” said the Lion modestly.

“If Dorothy would only be contented to live in the Emerald City,” continued the Scarecrow, “we might all be happy together.”

“But I don’t want to live here,” cried Dorothy. “I want to go to Kansas, and live with Aunt Em and Uncle Henry.”

“Well, then, what can be done?” inquired the Woodman.

The Scarecrow decided to think, and he thought so hard that the pins and needles began to stick out of his brains. Finally he said:

“Why not call the Winged Monkeys, and ask them to carry you over the desert?”

“I never thought of that!” said Dorothy joyfully. “It’s just the thing. I’ll go at once for the Golden Cap.”

When she brought it into the Throne Room she spoke the magic words, and soon the band of Winged Monkeys flew in through the open window and stood beside her.

“This is the second time you have called us,” said the Monkey King, bowing before the little girl. “What do you wish?”

“I want you to fly with me to Kansas,” said Dorothy.

But the Monkey King shook his head.

“That cannot be done,” he said. “We belong to this country alone, and cannot leave it. There has never been a Winged Monkey in Kansas yet, and I suppose there never will be, for they don’t belong there. We shall be glad to serve you in any way in our power, but we cannot cross the desert. Goodbye.”

And with another bow, the Monkey King spread his wings and flew away through the window, followed by all his band.

Dorothy was ready to cry with disappointment. “I have wasted the charm of the Golden Cap to no purpose,” she said, “for the Winged Monkeys cannot help me.”

“It is certainly too bad!” said the tenderhearted Woodman.

The Scarecrow was thinking again, and his head bulged out so horribly that Dorothy feared it would burst.

“Let us call in the soldier with the green whiskers,” he said, “and ask his advice.”

So the soldier was summoned and entered the Throne Room timidly, for while Oz was alive he never was allowed to come farther than the door.

“This little girl,” said the Scarecrow to the soldier, “wishes to cross the desert. How can she do so?”

“I cannot tell,” answered the soldier, “for nobody has ever crossed the desert, unless it is Oz himself.”

“Is there no one who can help me?” asked Dorothy earnestly.

“Glinda might,” he suggested.

“Who is Glinda?” inquired the Scarecrow.

“The Witch of the South. She is the most powerful of all the Witches, and rules over the Quadlings. Besides, her castle stands on the edge of the desert, so she may know a way to cross it.”

“Glinda is a Good Witch, isn’t she?” asked the child.

“The Quadlings think she is good,” said the soldier, “and she is kind to everyone. I have heard that Glinda is a beautiful woman, who knows how to keep young in spite of the many years she has lived.”

“How can I get to her castle?” asked Dorothy.

“The road is straight to the South,” he answered, “but it is said to be full of dangers to travelers. There are wild beasts in the woods, and a race of queer men who do not like strangers to cross their country. For this reason none of the Quadlings ever come to the Emerald City.”

The soldier then left them and the Scarecrow said:

“It seems, in spite of dangers, that the best thing Dorothy can do is to travel to the Land of the South and ask Glinda to help her. For, of course, if Dorothy stays here she will never get back to Kansas.”

“You must have been thinking again,” remarked the Tin Woodman.

“I have,” said the Scarecrow.

“I shall go with Dorothy,” declared the Lion, “for I am tired of your city and long for the woods and the country again. I am really a wild beast, you know. Besides, Dorothy will need someone to protect her.”

“That is true,” agreed the Woodman. “My axe may be of service to her; so I also will go with her to the Land of the South.”

“When shall we start?” asked the Scarecrow.

“Are you going?” they asked, in surprise.

“Certainly. If it wasn’t for Dorothy I should never have had brains. She lifted me from the pole in the cornfield and brought me to the Emerald City. So my good luck is all due to her, and I shall never leave her until she starts back to Kansas for good and all.”

“Thank you,” said Dorothy gratefully. “You are all very kind to me. But I should like to start as soon as possible.”

“We shall go tomorrow morning,” returned the Scarecrow. “So now let us all get ready, for it will be a long journey.”$kitap$, 535) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 18, $kitap$XIX. Attacked by the Fighting Trees$kitap$, $kitap$The next morning Dorothy kissed the pretty green girl goodbye, and they all shook hands with the soldier with the green whiskers, who had walked with them as far as the gate. When the Guardian of the Gate saw them again he wondered greatly that they could leave the beautiful City to get into new trouble. But he at once unlocked their spectacles, which he put back into the green box, and gave them many good wishes to carry with them.

“You are now our ruler,” he said to the Scarecrow; “so you must come back to us as soon as possible.”

“I certainly shall if I am able,” the Scarecrow replied; “but I must help Dorothy to get home, first.”

As Dorothy bade the good-natured Guardian a last farewell she said:

“I have been very kindly treated in your lovely City, and everyone has been good to me. I cannot tell you how grateful I am.”

“Don’t try, my dear,” he answered. “We should like to keep you with us, but if it is your wish to return to Kansas, I hope you will find a way.” He then opened the gate of the outer wall, and they walked forth and started upon their journey.

The sun shone brightly as our friends turned their faces toward the Land of the South. They were all in the best of spirits, and laughed and chatted together. Dorothy was once more filled with the hope of getting home, and the Scarecrow and the Tin Woodman were glad to be of use to her. As for the Lion, he sniffed the fresh air with delight and whisked his tail from side to side in pure joy at being in the country again, while Toto ran around them and chased the moths and butterflies, barking merrily all the time.

“City life does not agree with me at all,” remarked the Lion, as they walked along at a brisk pace. “I have lost much flesh since I lived there, and now I am anxious for a chance to show the other beasts how courageous I have grown.”

They now turned and took a last look at the Emerald City. All they could see was a mass of towers and steeples behind the green walls, and high up above everything the spires and dome of the Palace of Oz.

“Oz was not such a bad Wizard, after all,” said the Tin Woodman, as he felt his heart rattling around in his breast.

“He knew how to give me brains, and very good brains, too,” said the Scarecrow.

“If Oz had taken a dose of the same courage he gave me,” added the Lion, “he would have been a brave man.”

Dorothy said nothing. Oz had not kept the promise he made her, but he had done his best, so she forgave him. As he said, he was a good man, even if he was a bad Wizard.

The first day’s journey was through the green fields and bright flowers that stretched about the Emerald City on every side. They slept that night on the grass, with nothing but the stars over them; and they rested very well indeed.

In the morning they traveled on until they came to a thick wood. There was no way of going around it, for it seemed to extend to the right and left as far as they could see; and, besides, they did not dare change the direction of their journey for fear of getting lost. So they looked for the place where it would be easiest to get into the forest.

The Scarecrow, who was in the lead, finally discovered a big tree with such wide-spreading branches that there was room for the party to pass underneath. So he walked forward to the tree, but just as he came under the first branches they bent down and twined around him, and the next minute he was raised from the ground and flung headlong among his fellow travelers.

This did not hurt the Scarecrow, but it surprised him, and he looked rather dizzy when Dorothy picked him up.

“Here is another space between the trees,” called the Lion.

“Let me try it first,” said the Scarecrow, “for it doesn’t hurt me to get thrown about.” He walked up to another tree, as he spoke, but its branches immediately seized him and tossed him back again.

“This is strange,” exclaimed Dorothy. “What shall we do?”

“The trees seem to have made up their minds to fight us, and stop our journey,” remarked the Lion.

“I believe I will try it myself,” said the Woodman, and shouldering his axe, he marched up to the first tree that had handled the Scarecrow so roughly. When a big branch bent down to seize him the Woodman chopped at it so fiercely that he cut it in two. At once the tree began shaking all its branches as if in pain, and the Tin Woodman passed safely under it.

“Come on!” he shouted to the others. “Be quick!” They all ran forward and passed under the tree without injury, except Toto, who was caught by a small branch and shaken until he howled. But the Woodman promptly chopped off the branch and set the little dog free.

The other trees of the forest did nothing to keep them back, so they made up their minds that only the first row of trees could bend down their branches, and that probably these were the policemen of the forest, and given this wonderful power in order to keep strangers out of it.

The four travelers walked with ease through the trees until they came to the farther edge of the wood. Then, to their surprise, they found before them a high wall which seemed to be made of white china. It was smooth, like the surface of a dish, and higher than their heads.

“What shall we do now?” asked Dorothy.

“I will make a ladder,” said the Tin Woodman, “for we certainly must climb over the wall.”$kitap$, 463) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 19, $kitap$XX. The Dainty China Country$kitap$, $kitap$While the Woodman was making a ladder from wood which he found in the forest Dorothy lay down and slept, for she was tired by the long walk. The Lion also curled himself up to sleep and Toto lay beside him.

The Scarecrow watched the Woodman while he worked, and said to him:

“I cannot think why this wall is here, nor what it is made of.”

“Rest your brains and do not worry about the wall,” replied the Woodman. “When we have climbed over it, we shall know what is on the other side.”

After a time the ladder was finished. It looked clumsy, but the Tin Woodman was sure it was strong and would answer their purpose. The Scarecrow waked Dorothy and the Lion and Toto, and told them that the ladder was ready. The Scarecrow climbed up the ladder first, but he was so awkward that Dorothy had to follow close behind and keep him from falling off. When he got his head over the top of the wall the Scarecrow said, “Oh, my!”

“Go on,” exclaimed Dorothy.

So the Scarecrow climbed farther up and sat down on the top of the wall, and Dorothy put her head over and cried, “Oh, my!” just as the Scarecrow had done.

Then Toto came up, and immediately began to bark, but Dorothy made him be still.

The Lion climbed the ladder next, and the Tin Woodman came last; but both of them cried, “Oh, my!” as soon as they looked over the wall. When they were all sitting in a row on the top of the wall, they looked down and saw a strange sight.

Before them was a great stretch of country having a floor as smooth and shining and white as the bottom of a big platter. Scattered around were many houses made entirely of china and painted in the brightest colors. These houses were quite small, the biggest of them reaching only as high as Dorothy’s waist. There were also pretty little barns, with china fences around them; and many cows and sheep and horses and pigs and chickens, all made of china, were standing about in groups.

But the strangest of all were the people who lived in this queer country. There were milkmaids and shepherdesses, with brightly colored bodices and golden spots all over their gowns; and princesses with most gorgeous frocks of silver and gold and purple; and shepherds dressed in knee breeches with pink and yellow and blue stripes down them, and golden buckles on their shoes; and princes with jeweled crowns upon their heads, wearing ermine robes and satin doublets; and funny clowns in ruffled gowns, with round red spots upon their cheeks and tall, pointed caps. And, strangest of all, these people were all made of china, even to their clothes, and were so small that the tallest of them was no higher than Dorothy’s knee.

No one did so much as look at the travelers at first, except one little purple china dog with an extra-large head, which came to the wall and barked at them in a tiny voice, afterwards running away again.

“How shall we get down?” asked Dorothy.

They found the ladder so heavy they could not pull it up, so the Scarecrow fell off the wall and the others jumped down upon him so that the hard floor would not hurt their feet. Of course they took pains not to light on his head and get the pins in their feet. When all were safely down they picked up the Scarecrow, whose body was quite flattened out, and patted his straw into shape again.

“We must cross this strange place in order to get to the other side,” said Dorothy, “for it would be unwise for us to go any other way except due South.”

They began walking through the country of the china people, and the first thing they came to was a china milkmaid milking a china cow. As they drew near, the cow suddenly gave a kick and kicked over the stool, the pail, and even the milkmaid herself, and all fell on the china ground with a great clatter.

Dorothy was shocked to see that the cow had broken her leg off, and that the pail was lying in several small pieces, while the poor milkmaid had a nick in her left elbow.

“There!” cried the milkmaid angrily. “See what you have done! My cow has broken her leg, and I must take her to the mender’s shop and have it glued on again. What do you mean by coming here and frightening my cow?”

“I’m very sorry,” returned Dorothy. “Please forgive us.”

But the pretty milkmaid was much too vexed to make any answer. She picked up the leg sulkily and led her cow away, the poor animal limping on three legs. As she left them the milkmaid cast many reproachful glances over her shoulder at the clumsy strangers, holding her nicked elbow close to her side.

Dorothy was quite grieved at this mishap.

“We must be very careful here,” said the kindhearted Woodman, “or we may hurt these pretty little people so they will never get over it.”

A little farther on Dorothy met a most beautifully dressed young Princess, who stopped short as she saw the strangers and started to run away.

Dorothy wanted to see more of the Princess, so she ran after her. But the china girl cried out:

“Don’t chase me! Don’t chase me!”

She had such a frightened little voice that Dorothy stopped and said, “Why not?”

“Because,” answered the Princess, also stopping, a safe distance away, “if I run I may fall down and break myself.”

“But could you not be mended?” asked the girl.

“Oh, yes; but one is never so pretty after being mended, you know,” replied the Princess.

“I suppose not,” said Dorothy.

“Now there is Mr. Joker, one of our clowns,” continued the china lady, “who is always trying to stand upon his head. He has broken himself so often that he is mended in a hundred places, and doesn’t look at all pretty. Here he comes now, so you can see for yourself.”

Indeed, a jolly little clown came walking toward them, and Dorothy could see that in spite of his pretty clothes of red and yellow and green he was completely covered with cracks, running every which way and showing plainly that he had been mended in many places.

The Clown put his hands in his pockets, and after puffing out his cheeks and nodding his head at them saucily, he said:

“My lady fair,
Why do you stare
At poor old Mr. Joker?
You’re quite as stiff
And prim as if
You’d eaten up a poker!”

“Be quiet, sir!” said the Princess. “Can’t you see these are strangers, and should be treated with respect?”

“Well, that’s respect, I expect,” declared the Clown, and immediately stood upon his head.

“Don’t mind Mr. Joker,” said the Princess to Dorothy. “He is considerably cracked in his head, and that makes him foolish.”

“Oh, I don’t mind him a bit,” said Dorothy. “But you are so beautiful,” she continued, “that I am sure I could love you dearly. Won’t you let me carry you back to Kansas, and stand you on Aunt Em’s mantel? I could carry you in my basket.”

“That would make me very unhappy,” answered the china Princess. “You see, here in our country we live contentedly, and can talk and move around as we please. But whenever any of us are taken away our joints at once stiffen, and we can only stand straight and look pretty. Of course that is all that is expected of us when we are on mantels and cabinets and drawing-room tables, but our lives are much pleasanter here in our own country.”

“I would not make you unhappy for all the world!” exclaimed Dorothy. “So I’ll just say goodbye.”

“Goodbye,” replied the Princess.

They walked carefully through the china country. The little animals and all the people scampered out of their way, fearing the strangers would break them, and after an hour or so the travelers reached the other side of the country and came to another china wall.

It was not so high as the first, however, and by standing upon the Lion’s back they all managed to scramble to the top. Then the Lion gathered his legs under him and jumped on the wall; but just as he jumped, he upset a china church with his tail and smashed it all to pieces.

“That was too bad,” said Dorothy, “but really I think we were lucky in not doing these little people more harm than breaking a cow’s leg and a church. They are all so brittle!”

“They are, indeed,” said the Scarecrow, “and I am thankful I am made of straw and cannot be easily damaged. There are worse things in the world than being a Scarecrow.”$kitap$, 707) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 20, $kitap$XXI. The Lion Becomes the King of Beasts$kitap$, $kitap$After climbing down from the china wall the travelers found themselves in a disagreeable country, full of bogs and marshes and covered with tall, rank grass. It was difficult to walk without falling into muddy holes, for the grass was so thick that it hid them from sight. However, by carefully picking their way, they got safely along until they reached solid ground. But here the country seemed wilder than ever, and after a long and tiresome walk through the underbrush they entered another forest, where the trees were bigger and older than any they had ever seen.

“This forest is perfectly delightful,” declared the Lion, looking around him with joy. “Never have I seen a more beautiful place.”

“It seems gloomy,” said the Scarecrow.

“Not a bit of it,” answered the Lion. “I should like to live here all my life. See how soft the dried leaves are under your feet and how rich and green the moss is that clings to these old trees. Surely no wild beast could wish a pleasanter home.”

“Perhaps there are wild beasts in the forest now,” said Dorothy.

“I suppose there are,” returned the Lion, “but I do not see any of them about.”

They walked through the forest until it became too dark to go any farther. Dorothy and Toto and the Lion lay down to sleep, while the Woodman and the Scarecrow kept watch over them as usual.

When morning came, they started again. Before they had gone far they heard a low rumble, as of the growling of many wild animals. Toto whimpered a little, but none of the others was frightened, and they kept along the well-trodden path until they came to an opening in the wood, in which were gathered hundreds of beasts of every variety. There were tigers and elephants and bears and wolves and foxes and all the others in the natural history, and for a moment Dorothy was afraid. But the Lion explained that the animals were holding a meeting, and he judged by their snarling and growling that they were in great trouble.

As he spoke several of the beasts caught sight of him, and at once the great assemblage hushed as if by magic. The biggest of the tigers came up to the Lion and bowed, saying:

“Welcome, O King of Beasts! You have come in good time to fight our enemy and bring peace to all the animals of the forest once more.”

“What is your trouble?” asked the Lion quietly.

“We are all threatened,” answered the tiger, “by a fierce enemy which has lately come into this forest. It is a most tremendous monster, like a great spider, with a body as big as an elephant and legs as long as a tree trunk. It has eight of these long legs, and as the monster crawls through the forest he seizes an animal with a leg and drags it to his mouth, where he eats it as a spider does a fly. Not one of us is safe while this fierce creature is alive, and we had called a meeting to decide how to take care of ourselves when you came among us.”

The Lion thought for a moment.

“Are there any other lions in this forest?” he asked.

“No; there were some, but the monster has eaten them all. And, besides, they were none of them nearly so large and brave as you.”

“If I put an end to your enemy, will you bow down to me and obey me as King of the Forest?” inquired the Lion.

“We will do that gladly,” returned the tiger; and all the other beasts roared with a mighty roar: “We will!”

“Where is this great spider of yours now?” asked the Lion.

“Yonder, among the oak trees,” said the tiger, pointing with his forefoot.

“Take good care of these friends of mine,” said the Lion, “and I will go at once to fight the monster.”

He bade his comrades goodbye and marched proudly away to do battle with the enemy.

The great spider was lying asleep when the Lion found him, and it looked so ugly that its foe turned up his nose in disgust. Its legs were quite as long as the tiger had said, and its body covered with coarse black hair. It had a great mouth, with a row of sharp teeth a foot long; but its head was joined to the pudgy body by a neck as slender as a wasp’s waist. This gave the Lion a hint of the best way to attack the creature, and as he knew it was easier to fight it asleep than awake, he gave a great spring and landed directly upon the monster’s back. Then, with one blow of his heavy paw, all armed with sharp claws, he knocked the spider’s head from its body. Jumping down, he watched it until the long legs stopped wiggling, when he knew it was quite dead.

The Lion went back to the opening where the beasts of the forest were waiting for him and said proudly:

“You need fear your enemy no longer.”

Then the beasts bowed down to the Lion as their King, and he promised to come back and rule over them as soon as Dorothy was safely on her way to Kansas.$kitap$, 409) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 21, $kitap$XXII. The Country of the Quadlings$kitap$, $kitap$The four travelers passed through the rest of the forest in safety, and when they came out from its gloom saw before them a steep hill, covered from top to bottom with great pieces of rock.

“That will be a hard climb,” said the Scarecrow, “but we must get over the hill, nevertheless.”

So he led the way and the others followed. They had nearly reached the first rock when they heard a rough voice cry out, “Keep back!”

“Who are you?” asked the Scarecrow.

Then a head showed itself over the rock and the same voice said, “This hill belongs to us, and we don’t allow anyone to cross it.”

“But we must cross it,” said the Scarecrow. “We’re going to the country of the Quadlings.”

“But you shall not!” replied the voice, and there stepped from behind the rock the strangest man the travelers had ever seen.

He was quite short and stout and had a big head, which was flat at the top and supported by a thick neck full of wrinkles. But he had no arms at all, and, seeing this, the Scarecrow did not fear that so helpless a creature could prevent them from climbing the hill. So he said, “I’m sorry not to do as you wish, but we must pass over your hill whether you like it or not,” and he walked boldly forward.

As quick as lightning the man’s head shot forward and his neck stretched out until the top of the head, where it was flat, struck the Scarecrow in the middle and sent him tumbling, over and over, down the hill. Almost as quickly as it came the head went back to the body, and the man laughed harshly as he said, “It isn’t as easy as you think!”

A chorus of boisterous laughter came from the other rocks, and Dorothy saw hundreds of the armless Hammer-Heads upon the hillside, one behind every rock.

The Lion became quite angry at the laughter caused by the Scarecrow’s mishap, and giving a loud roar that echoed like thunder, he dashed up the hill.

Again a head shot swiftly out, and the great Lion went rolling down the hill as if he had been struck by a cannon ball.

Dorothy ran down and helped the Scarecrow to his feet, and the Lion came up to her, feeling rather bruised and sore, and said, “It is useless to fight people with shooting heads; no one can withstand them.”

“What can we do, then?” she asked.

“Call the Winged Monkeys,” suggested the Tin Woodman. “You have still the right to command them once more.”

“Very well,” she answered, and putting on the Golden Cap she uttered the magic words. The Monkeys were as prompt as ever, and in a few moments the entire band stood before her.

“What are your commands?” inquired the King of the Monkeys, bowing low.

“Carry us over the hill to the country of the Quadlings,” answered the girl.

“It shall be done,” said the King, and at once the Winged Monkeys caught the four travelers and Toto up in their arms and flew away with them. As they passed over the hill the Hammer-Heads yelled with vexation, and shot their heads high in the air, but they could not reach the Winged Monkeys, which carried Dorothy and her comrades safely over the hill and set them down in the beautiful country of the Quadlings.

“This is the last time you can summon us,” said the leader to Dorothy; “so goodbye and good luck to you.”

“Goodbye, and thank you very much,” returned the girl; and the Monkeys rose into the air and were out of sight in a twinkling.

The country of the Quadlings seemed rich and happy. There was field upon field of ripening grain, with well-paved roads running between, and pretty rippling brooks with strong bridges across them. The fences and houses and bridges were all painted bright red, just as they had been painted yellow in the country of the Winkies and blue in the country of the Munchkins. The Quadlings themselves, who were short and fat and looked chubby and good-natured, were dressed all in red, which showed bright against the green grass and the yellowing grain.

The Monkeys had set them down near a farmhouse, and the four travelers walked up to it and knocked at the door. It was opened by the farmer’s wife, and when Dorothy asked for something to eat the woman gave them all a good dinner, with three kinds of cake and four kinds of cookies, and a bowl of milk for Toto.

“How far is it to the Castle of Glinda?” asked the child.

“It is not a great way,” answered the farmer’s wife. “Take the road to the South and you will soon reach it.”

Thanking the good woman, they started afresh and walked by the fields and across the pretty bridges until they saw before them a very beautiful Castle. Before the gates were three young girls, dressed in handsome red uniforms trimmed with gold braid; and as Dorothy approached, one of them said to her:

“Why have you come to the South Country?”

“To see the Good Witch who rules here,” she answered. “Will you take me to her?”

“Let me have your name, and I will ask Glinda if she will receive you.” They told who they were, and the girl soldier went into the Castle. After a few moments she came back to say that Dorothy and the others were to be admitted at once.$kitap$, 436) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 22, $kitap$XXIII. Glinda the Good Witch Grants Dorothy’s Wish$kitap$, $kitap$Before they went to see Glinda, however, they were taken to a room of the Castle, where Dorothy washed her face and combed her hair, and the Lion shook the dust out of his mane, and the Scarecrow patted himself into his best shape, and the Woodman polished his tin and oiled his joints.

When they were all quite presentable they followed the soldier girl into a big room where the Witch Glinda sat upon a throne of rubies.

She was both beautiful and young to their eyes. Her hair was a rich red in color and fell in flowing ringlets over her shoulders. Her dress was pure white but her eyes were blue, and they looked kindly upon the little girl.

“What can I do for you, my child?” she asked.

Dorothy told the Witch all her story: how the cyclone had brought her to the Land of Oz, how she had found her companions, and of the wonderful adventures they had met with.

“My greatest wish now,” she added, “is to get back to Kansas, for Aunt Em will surely think something dreadful has happened to me, and that will make her put on mourning; and unless the crops are better this year than they were last, I am sure Uncle Henry cannot afford it.”

Glinda leaned forward and kissed the sweet, upturned face of the loving little girl.

“Bless your dear heart,” she said, “I am sure I can tell you of a way to get back to Kansas.” Then she added, “But, if I do, you must give me the Golden Cap.”

“Willingly!” exclaimed Dorothy; “indeed, it is of no use to me now, and when you have it you can command the Winged Monkeys three times.”

“And I think I shall need their service just those three times,” answered Glinda, smiling.

Dorothy then gave her the Golden Cap, and the Witch said to the Scarecrow, “What will you do when Dorothy has left us?”

“I will return to the Emerald City,” he replied, “for Oz has made me its ruler and the people like me. The only thing that worries me is how to cross the hill of the Hammer-Heads.”

“By means of the Golden Cap I shall command the Winged Monkeys to carry you to the gates of the Emerald City,” said Glinda, “for it would be a shame to deprive the people of so wonderful a ruler.”

“Am I really wonderful?” asked the Scarecrow.

“You are unusual,” replied Glinda.

Turning to the Tin Woodman, she asked, “What will become of you when Dorothy leaves this country?”

He leaned on his axe and thought a moment. Then he said, “The Winkies were very kind to me, and wanted me to rule over them after the Wicked Witch died. I am fond of the Winkies, and if I could get back again to the Country of the West, I should like nothing better than to rule over them forever.”

“My second command to the Winged Monkeys,” said Glinda, “will be that they carry you safely to the land of the Winkies. Your brain may not be so large to look at as those of the Scarecrow, but you are really brighter than he is⁠—when you are well polished⁠—and I am sure you will rule the Winkies wisely and well.”

Then the Witch looked at the big, shaggy Lion and asked, “When Dorothy has returned to her own home, what will become of you?”

“Over the hill of the Hammer-Heads,” he answered, “lies a grand old forest, and all the beasts that live there have made me their King. If I could only get back to this forest, I would pass my life very happily there.”

“My third command to the Winged Monkeys,” said Glinda, “shall be to carry you to your forest. Then, having used up the powers of the Golden Cap, I shall give it to the King of the Monkeys, that he and his band may thereafter be free forevermore.”

The Scarecrow and the Tin Woodman and the Lion now thanked the Good Witch earnestly for her kindness; and Dorothy exclaimed:

“You are certainly as good as you are beautiful! But you have not yet told me how to get back to Kansas.”

“Your Silver Shoes will carry you over the desert,” replied Glinda. “If you had known their power you could have gone back to your Aunt Em the very first day you came to this country.”

“But then I should not have had my wonderful brains!” cried the Scarecrow. “I might have passed my whole life in the farmer’s cornfield.”

“And I should not have had my lovely heart,” said the Tin Woodman. “I might have stood and rusted in the forest till the end of the world.”

“And I should have lived a coward forever,” declared the Lion, “and no beast in all the forest would have had a good word to say to me.”

“This is all true,” said Dorothy, “and I am glad I was of use to these good friends. But now that each of them has had what he most desired, and each is happy in having a kingdom to rule besides, I think I should like to go back to Kansas.”

“The Silver Shoes,” said the Good Witch, “have wonderful powers. And one of the most curious things about them is that they can carry you to any place in the world in three steps, and each step will be made in the wink of an eye. All you have to do is to knock the heels together three times and command the shoes to carry you wherever you wish to go.”

“If that is so,” said the child joyfully, “I will ask them to carry me back to Kansas at once.”

She threw her arms around the Lion’s neck and kissed him, patting his big head tenderly. Then she kissed the Tin Woodman, who was weeping in a way most dangerous to his joints. But she hugged the soft, stuffed body of the Scarecrow in her arms instead of kissing his painted face, and found she was crying herself at this sorrowful parting from her loving comrades.

Glinda the Good stepped down from her ruby throne to give the little girl a goodbye kiss, and Dorothy thanked her for all the kindness she had shown to her friends and herself.

Dorothy now took Toto up solemnly in her arms, and having said one last goodbye she clapped the heels of her shoes together three times, saying:

“Take me home to Aunt Em!”

Instantly she was whirling through the air, so swiftly that all she could see or feel was the wind whistling past her ears.

The Silver Shoes took but three steps, and then she stopped so suddenly that she rolled over upon the grass several times before she knew where she was.

At length, however, she sat up and looked about her.

“Good gracious!” she cried.

For she was sitting on the broad Kansas prairie, and just before her was the new farmhouse Uncle Henry built after the cyclone had carried away the old one. Uncle Henry was milking the cows in the barnyard, and Toto had jumped out of her arms and was running toward the barn, barking furiously.

Dorothy stood up and found she was in her stocking-feet. For the Silver Shoes had fallen off in her flight through the air, and were lost forever in the desert.$kitap$, 573) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'en', 23, $kitap$XXIV. Home Again$kitap$, $kitap$Aunt Em had just come out of the house to water the cabbages when she looked up and saw Dorothy running toward her.

“My darling child!” she cried, folding the little girl in her arms and covering her face with kisses. “Where in the world did you come from?”

“From the Land of Oz,” said Dorothy gravely. “And here is Toto, too. And oh, Aunt Em! I’m so glad to be at home again!”$kitap$, 33) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('wizard-of-oz', 'tr', $kitap$Oz Büyücüsü$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'wizard-of-oz' and lang = 'tr' and idx >= 24;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 0, $kitap$I. Kasırga$kitap$, $kitap$Dorothy, Kansas'ın uçsuz bucaksız kırlarının ortasında, çiftçi olan Henry Amca ve onun karısı Em Teyze ile birlikte yaşıyordu. Evleri küçüktü, çünkü onu yapmak için gereken keresteler kilometrelerce öteden at arabasıyla taşınmak zorundaydı. Dört duvar, bir zemin ve bir çatı vardı, bunlar da tek bir oda oluşturuyordu; bu odada paslı görünüşlü bir ocak, tabaklar için bir dolap, bir masa, üç dört sandalye ve yataklar bulunuyordu. Henry Amca'yla Em Teyze'nin bir köşede büyük bir yatağı, Dorothy'nin de öbür köşede küçük bir yatağı vardı. Evin ne tavan arası vardı ne de bodrumu; yalnızca yere kazılmış küçük bir çukur vardı, adına kasırga sığınağı deniyordu. Önüne çıkan her binayı yerle bir edecek kadar güçlü o büyük hortumlardan biri koptuğunda aile oraya sığınabilirdi. Sığınağa odanın ortasındaki bir kapaktan giriliyor, oradan bir merdiven aşağıya, o küçük karanlık çukura iniyordu.

Dorothy kapının eşiğinde durup etrafına baktığında, her yanda büyük, gri bir kırdan başka hiçbir şey göremiyordu. Her yönde göğün kenarına kadar uzanan dümdüz toprağın geniş görüntüsünü ne bir ağaç bozuyordu ne de bir ev. Güneş sürülmüş tarlaları kavurup içinden küçük çatlaklar geçen gri bir kütleye çevirmişti. Otlar bile yeşil değildi, çünkü güneş uzun yaprakların uçlarını yakmış, onları her yerde görülen o gri renge boyamıştı. Ev bir zamanlar boyanmıştı ama güneş boyayı kabartmış, yağmurlar da yıkayıp götürmüştü; şimdi ev de her şey kadar soluk ve griydi.

Em Teyze buraya yaşamaya geldiğinde genç ve güzel bir kadındı. Güneş ve rüzgâr onu da değiştirmişti. Gözlerindeki parıltıyı alıp yerine ağırbaşlı bir gri bırakmışlar; yanaklarındaki ve dudaklarındaki kırmızılığı almışlar, onlar da griye dönmüştü. İnce ve sıskaydı, artık hiç gülümsemiyordu. Öksüz olan Dorothy yanına ilk geldiğinde, Em Teyze çocuğun kahkahalarına öyle şaşırmıştı ki, Dorothy'nin neşeli sesi kulağına her ulaştığında çığlık atıp elini kalbine bastırırdı; küçük kıza hâlâ, gülecek bir şey bulabilmesine hayret ederek bakıyordu.

Henry Amca hiç gülmezdi. Sabahtan akşama kadar çok çalışır, neşenin ne olduğunu bilmezdi. Uzun sakalından kaba çizmelerine kadar o da griydi; sert ve ciddi görünür, nadiren konuşurdu.

Dorothy'yi güldüren ve onu çevresindeki her şey kadar griye dönmekten kurtaran Toto'ydu. Toto gri değildi; uzun, ipeksi tüyleri olan küçük siyah bir köpekti, komik minicik burnunun iki yanında neşeyle parıldayan küçük siyah gözleri vardı. Toto bütün gün oynar, Dorothy de onunla oynar ve onu çok severdi.

Ne var ki bugün oynamıyorlardı. Henry Amca kapının önündeki basamakta oturmuş, her zamankinden de gri olan göğe kaygıyla bakıyordu. Dorothy kucağında Toto'yla kapıda durmuş, o da göğe bakıyordu. Em Teyze bulaşık yıkıyordu.

Uzak kuzeyden rüzgârın alçak bir uğultusunu duydular; Henry Amca'yla Dorothy, yaklaşan fırtınanın önünde uzun otların dalga dalga eğildiğini görebiliyorlardı. Derken güneyden havada keskin bir ıslık sesi geldi; gözlerini o yöne çevirdiklerinde oradan da otlarda dalgalanmalar geldiğini gördüler.

Henry Amca birden ayağa kalktı.

"Kasırga geliyor, Em," diye seslendi karısına. "Ben gidip hayvanlara bakayım." Sonra inekleri ve atları tuttukları ahırlara doğru koştu.

Em Teyze işini bırakıp kapıya geldi. Tek bir bakış, tehlikenin ne kadar yakın olduğunu anlamasına yetti.

"Çabuk, Dorothy!" diye bağırdı. "Sığınağa koş!"

Toto, Dorothy'nin kucağından fırlayıp yatağın altına saklandı, kız da onu almaya gitti. Çok korkmuş olan Em Teyze yerdeki kapağı ardına kadar açtı ve merdivenden aşağıya, o küçük karanlık çukura indi. Dorothy sonunda Toto'yu yakaladı ve teyzesinin peşinden gitmeye davrandı. Odanın yarısına geldiğinde rüzgârdan müthiş bir çığlık yükseldi; ev öyle şiddetle sarsıldı ki Dorothy dengesini kaybedip birden yere oturuverdi.

Sonra tuhaf bir şey oldu.

Ev iki üç kez kendi etrafında döndü ve yavaşça havaya yükseldi. Dorothy kendini bir balonla yükseliyormuş gibi hissetti.

Kuzey ve güney rüzgârları evin bulunduğu yerde karşılaşmış, onu kasırganın tam merkezi yapmıştı. Bir kasırganın ortasında hava genellikle durgundur, ama rüzgârın evin her yanından yaptığı büyük basınç onu gittikçe yukarı kaldırdı, ta kasırganın en tepesine kadar; ev orada kaldı ve sizin bir tüyü taşıyabileceğiniz kadar kolayca kilometrelerce uzağa taşındı.

Ortalık zifiri karanlıktı ve rüzgâr etrafında korkunç bir şekilde uluyordu, ama Dorothy oldukça rahat yolculuk ettiğini fark etti. İlk birkaç dönüşten ve evin bir kez de kötü biçimde yana yattığı andan sonra, kendini beşikte sallanan bir bebek gibi usul usul sallanıyormuş gibi hissetti.

Toto bundan hiç hoşlanmadı. Bir oraya bir buraya, yüksek sesle havlayarak odada koşturup durdu; Dorothy ise yerde kıpırdamadan oturdu ve ne olacağını bekledi.

Bir keresinde Toto açık kapağa fazla yaklaştı ve içine düştü; küçük kız önce onu kaybettiğini sandı. Ama çok geçmeden köpeğin kulaklarından birinin delikten yukarı doğru çıktığını gördü, çünkü havanın güçlü basıncı onu yukarıda tutuyor, düşmesine engel oluyordu. Dorothy deliğe doğru süründü, Toto'yu kulağından yakalayıp yeniden odaya çekti, sonra da başka kaza olmasın diye kapağı kapattı.

Saatler saatleri kovaladı ve Dorothy yavaş yavaş korkusunu atlattı; ama kendini çok yalnız hissediyordu, rüzgâr da etrafında öyle yüksek sesle çığlık atıyordu ki neredeyse sağır olacaktı. İlk başta, ev yeniden yere düştüğünde paramparça olup olmayacağını merak etmişti; ama saatler geçip de korkunç hiçbir şey olmayınca endişelenmeyi bıraktı ve sakince beklemeye, geleceğin ne getireceğini görmeye karar verdi. Sonunda sallanan zeminin üzerinden yatağına kadar emekledi ve üstüne uzandı; Toto da peşinden gelip yanına yattı.

Evin sallanmasına ve rüzgârın uğultusuna rağmen Dorothy çok geçmeden gözlerini kapadı ve derin bir uykuya daldı.$kitap$, 500) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 1, $kitap$II. Mançkinlerle Buluşma$kitap$, $kitap$Dorothy ani ve sert bir sarsıntıyla uyandı; yumuşak yatağında yatıyor olmasaydı canı yanabilirdi. Yine de sarsıntı nefesini kesti ve ne olduğunu merak etti; Toto da soğuk küçük burnunu yüzüne dayayıp acı acı inledi. Dorothy doğrulup oturdu ve evin artık hareket etmediğini fark etti; ortalık karanlık da değildi, çünkü pencereden giren parlak güneş küçük odayı ışığa boğuyordu. Yatağından fırladı ve Toto peşinde, koşup kapıyı açtı.

Küçük kız şaşkınlıkla bir çığlık attı ve etrafına bakındı; gördüğü harika manzaralar karşısında gözleri gittikçe büyüyordu.

Kasırga evi, bir kasırgaya göre çok yumuşak bir şekilde, olağanüstü güzellikte bir ülkenin ortasına bırakmıştı. Her yanda güzel yeşil çimenlikler vardı, üzerlerinde dolgun, sulu meyveler taşıyan heybetli ağaçlar yükseliyordu. Her tarafta göz alıcı çiçek tarhları uzanıyor, ağaçlarda ve çalılarda ender görülen parlak tüylü kuşlar ötüp kanat çırpıyordu. Biraz ötede, yeşil kıyılar arasında koşa koşa, ışıldayarak akan küçük bir dere vardı; kuru, gri kırlarda o kadar uzun zaman yaşamış küçük bir kıza pek hoş gelen bir sesle mırıldanıyordu.

Bu tuhaf ve güzel manzaraları hevesle seyrederken, kendisine doğru gelen, ömründe gördüğü en acayip insanlardan oluşan bir grup gözüne çarptı. Alışık olduğu yetişkinler kadar iri değillerdi; ama çok küçük de sayılmazlardı. Aslında yaşına göre iyi gelişmiş bir çocuk olan Dorothy'yle hemen hemen aynı boydaydılar, ama görünüşlerine bakılırsa ondan yıllarca büyüktüler.

Üçü erkek, biri kadındı ve hepsi tuhaf giyinmişti. Başlarının otuz santim kadar üstünde küçük bir sivrilikle biten yuvarlak şapkalar takıyorlardı; şapkaların kenarlarında, onlar yürüdükçe tatlı tatlı çınlayan küçük çıngıraklar vardı. Erkeklerin şapkaları maviydi; ufak tefek kadının şapkası ise beyazdı ve omuzlarından pilili pilili sarkan beyaz bir elbise giymişti. Elbisenin üstüne, güneşte elmas gibi parıldayan küçük yıldızlar serpilmişti. Erkekler şapkalarıyla aynı tonda mavi giysiler giymiş, konçları mavi kıvrımlı, pırıl pırıl cilalı çizmeler geçirmişlerdi. Dorothy erkeklerin aşağı yukarı Henry Amca yaşında olduklarını düşündü, çünkü ikisinin sakalı vardı. Ama ufak tefek kadın kuşkusuz çok daha yaşlıydı. Yüzü kırışıklarla kaplıydı, saçları neredeyse bembeyazdı ve biraz kaskatı yürüyordu.

Bu insanlar Dorothy'nin kapı eşiğinde durduğu eve yaklaştıklarında durup kendi aralarında fısıldaştılar, sanki daha fazla ilerlemekten korkuyorlardı. Ama küçük yaşlı kadın Dorothy'ye doğru yürüdü, eğilerek derin bir selam verdi ve tatlı bir sesle şöyle dedi:

"Mançkinlerin ülkesine hoş geldiniz, ey yüce Büyücü Hanım. Doğu'nun Kötü Cadısı'nı öldürdüğünüz ve halkımızı esaretten kurtardığınız için size minnettarız."

Dorothy bu konuşmayı hayretle dinledi. Bu küçük kadın ona büyücü demekle ve Doğu'nun Kötü Cadısı'nı öldürdüğünü söylemekle ne demek istiyor olabilirdi? Dorothy, bir kasırganın evinden kilometrelerce uzağa taşıdığı masum, zararsız küçük bir kızdı; ömründe hiçbir şeyi öldürmemişti.

Ama küçük kadın belli ki ondan bir cevap bekliyordu; bu yüzden Dorothy duraksayarak, "Çok naziksiniz, ama bir yanlışlık olmalı. Ben hiçbir şey öldürmedim," dedi.

"Senin evin öldürdü ama," diye karşılık verdi küçük yaşlı kadın gülerek, "bu da aynı kapıya çıkar. Bak!" diye devam etti, evin köşesini göstererek. "İşte iki ayağı, hâlâ o tahta kütüğün altından çıkıyor."

Dorothy baktı ve korkuyla küçük bir çığlık attı. Gerçekten de orada, evin üzerine oturduğu büyük kirişin köşesinin hemen altından, uçları sivri gümüş ayakkabılar giymiş iki ayak çıkıyordu.

"Eyvah! Eyvah!" diye bağırdı Dorothy, telaşla ellerini birbirine kenetleyerek. "Ev onun üstüne düşmüş olmalı. Şimdi ne yapacağız?"

"Yapılacak bir şey yok," dedi küçük kadın sakince.

"Ama kimdi o?" diye sordu Dorothy.

"Dediğim gibi, Doğu'nun Kötü Cadısı'ydı," diye cevap verdi küçük kadın. "Yıllardır bütün Mançkinleri esaret altında tutuyor, gece gündüz onları kendisi için köle gibi çalıştırıyordu. Şimdi hepsi özgür ve bu iyilik için sana minnettarlar."

"Mançkinler kim?" diye sordu Dorothy.

"Kötü Cadı'nın hüküm sürdüğü bu Doğu ülkesinde yaşayan halk."

"Siz de Mançkin misiniz?" diye sordu Dorothy.

"Hayır, ama Kuzey ülkesinde yaşasam da onların dostuyum. Doğu'nun Cadısı'nın öldüğünü görünce Mançkinler bana hızlı bir haberci yolladılar, ben de hemen geldim. Ben Kuzey'in Cadısı'yım."

"Aman Tanrım!" diye bağırdı Dorothy. "Gerçek bir cadı mısınız?"

"Elbette," diye cevap verdi küçük kadın. "Ama ben iyi bir cadıyım ve halk beni sever. Burada hüküm süren Kötü Cadı kadar güçlü değilim, yoksa halkı kendim kurtarırdım."

"Ama ben bütün cadıların kötü olduğunu sanıyordum," dedi gerçek bir cadıyla karşı karşıya kaldığı için yarı yarıya korkmuş olan kız.

"Yok canım, bu büyük bir yanılgı. Bütün Oz Ülkesi'nde yalnızca dört cadı vardı; ikisi, Kuzey'de ve Güney'de yaşayanlar, iyi cadılardır. Bunun doğru olduğunu biliyorum, çünkü ben de onlardan biriyim, yanılıyor olamam. Doğu'da ve Batı'da oturanlar ise gerçekten kötü cadılardı; ama sen onlardan birini öldürdüğüne göre, bütün Oz Ülkesi'nde artık yalnızca bir Kötü Cadı kaldı: Batı'da yaşayan."

"Ama," dedi Dorothy biraz düşündükten sonra, "Em Teyze bana bütün cadıların öldüğünü söylemişti, yıllar yıllar önce."

"Em Teyze kim?" diye sordu küçük yaşlı kadın.

"Geldiğim yer olan Kansas'ta yaşayan teyzem."

Kuzey'in Cadısı başını eğip gözlerini yere dikerek bir süre düşünür gibi oldu. Sonra başını kaldırıp, "Kansas'ın nerede olduğunu bilmiyorum, çünkü o ülkenin adını daha önce hiç duymadım. Ama söyle bana, uygar bir ülke mi?" dedi.

"Evet, öyle," diye cevap verdi Dorothy.

"O zaman mesele anlaşıldı. Sanırım uygar ülkelerde artık ne cadı kaldı, ne büyücü, ne sihirbaz, ne de efsuncu. Ama görüyorsun ya, Oz Ülkesi hiçbir zaman uygarlaşmadı, çünkü dünyanın geri kalanından kopuğuz. Bu yüzden aramızda hâlâ cadılar ve büyücüler var."

"Büyücüler kim?" diye sordu Dorothy.

"Büyük Büyücü, Oz'un ta kendisidir," diye cevap verdi Cadı, sesini fısıltıya indirerek. "Hepimizin toplamından daha güçlüdür. Zümrüt Şehir'de yaşar."

Dorothy bir soru daha soracaktı ki tam o sırada, sessizce yanlarında duran Mançkinler yüksek sesle bağırıp Kötü Cadı'nın yattığı ev köşesini gösterdiler.

"Ne oldu?" diye sordu küçük yaşlı kadın ve baktı, sonra gülmeye başladı. Ölü Cadı'nın ayakları tamamen kaybolmuş, geriye gümüş ayakkabılardan başka bir şey kalmamıştı.

"O kadar yaşlıydı ki," diye açıkladı Kuzey'in Cadısı, "güneşte çabucak kuruyup gitti. Onun sonu bu. Ama gümüş ayakkabılar artık senin, giyesin diye sana verilecek." Eğilip ayakkabıları aldı, tozlarını silktikten sonra Dorothy'ye uzattı.

"Doğu'nun Cadısı bu gümüş ayakkabılarla gurur duyardı," dedi Mançkinlerden biri, "onlara bağlı bir büyü var; ama ne olduğunu hiçbir zaman öğrenemedik."

Dorothy ayakkabıları eve götürüp masanın üstüne koydu. Sonra yeniden Mançkinlerin yanına çıktı ve şöyle dedi:

"Teyzemle amcamın yanına dönmek için can atıyorum, çünkü benim için endişeleneceklerinden eminim. Yolumu bulmama yardım edebilir misiniz?"

Mançkinler ile Cadı önce birbirlerine, sonra Dorothy'ye baktılar ve başlarını iki yana salladılar.

"Doğu'da, buradan pek uzak olmayan bir yerde," dedi biri, "büyük bir çöl var, hiç kimse onu geçmeye ömür yetiremez."

"Güney'de de durum aynı," dedi bir başkası, "çünkü oraya gittim ve gördüm. Güney, Kuadlinglerin ülkesidir."

"Duyduğuma göre," dedi üçüncü adam, "Batı'da da durum aynıymış. Üstelik Vinkilerin yaşadığı o ülkeyi Batı'nın Kötü Cadısı yönetiyor; onun yolundan geçersen seni kölesi yapar."

"Kuzey benim yurdum," dedi yaşlı hanım, "ve onun sınırında da bu Oz Ülkesi'ni çevreleyen aynı büyük çöl var. Korkarım, yavrum, bizimle yaşamak zorunda kalacaksın."

Bunun üzerine Dorothy hıçkırarak ağlamaya başladı, çünkü bu tuhaf insanların arasında kendini çok yalnız hissediyordu. Gözyaşları iyi kalpli Mançkinleri üzmüş olmalıydı, çünkü hemen mendillerini çıkarıp onlar da ağlamaya başladılar. Küçük yaşlı kadına gelince, o başlığını çıkarıp sivri ucunu burnunun ucunda dengeledi ve ciddi bir sesle "bir, iki, üç" diye saydı. Başlık birden bir yazı tahtasına dönüştü; üstünde kocaman beyaz tebeşir harfleriyle şu yazıyordu:

"Dorothy Zümrüt Şehir'e gitsin"

Küçük yaşlı kadın tahtayı burnundan aldı, üstündeki sözleri okuduktan sonra sordu: "Adın Dorothy mi, yavrum?"

"Evet," diye cevap verdi çocuk, başını kaldırıp gözyaşlarını silerek.

"O halde Zümrüt Şehir'e gitmelisin. Belki Oz sana yardım eder."

"Bu şehir nerede?" diye sordu Dorothy.

"Tam ülkenin ortasında; sana sözünü ettiğim Büyük Büyücü Oz tarafından yönetiliyor."

"İyi bir adam mı?" diye sordu kız kaygıyla.

"İyi bir büyücüdür. Adam olup olmadığını söyleyemem, çünkü onu hiç görmedim."

"Oraya nasıl gidebilirim?" diye sordu Dorothy.

"Yürümen gerekecek. Uzun bir yolculuk bu; kimi zaman hoş, kimi zaman da karanlık ve korkunç bir ülkeden geçeceksin. Ama sana zarar gelmesin diye bildiğim bütün sihir sanatlarını kullanacağım."

"Benimle gelmez misiniz?" diye yalvardı kız; küçük yaşlı kadını tek dostu olarak görmeye başlamıştı.

"Hayır, bunu yapamam," diye cevap verdi kadın, "ama sana öpücüğümü vereceğim; Kuzey'in Cadısı'nın öptüğü birine hiç kimse zarar vermeye cesaret edemez."

Dorothy'ye yaklaşıp onu alnından usulca öptü. Dudaklarının kıza değdiği yerde, Dorothy'nin az sonra fark ettiği gibi, yuvarlak, parlak bir iz kaldı.

"Zümrüt Şehir'e giden yol sarı tuğlayla döşelidir," dedi Cadı, "bu yüzden onu kaçıramazsın. Oz'un yanına vardığında ondan korkma, hikâyeni anlat ve senden yardım iste. Hoşça kal, yavrum."

Üç Mançkin onu eğilerek selamladı ve iyi yolculuklar diledi, sonra ağaçların arasından yürüyüp gittiler. Cadı Dorothy'ye dostça başını salladı, sol topuğunun üstünde üç kez döndü ve anında ortadan kayboldu. Küçük Toto buna çok şaşırdı; o gittikten sonra arkasından avazı çıktığı kadar havladı, çünkü o yanlarındayken hırlamaya bile korkmuştu.

Ama Dorothy onun bir cadı olduğunu bildiği için tam da böyle kaybolmasını beklemişti, hiç şaşırmadı.$kitap$, 864) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 2, $kitap$III. Dorothy Korkuluğu Nasıl Kurtardı$kitap$, $kitap$Yalnız kalınca Dorothy acıktığını hissetti. Dolaba gidip kendine biraz ekmek kesti ve üstüne tereyağı sürdü. Biraz da Toto'ya verdi; raftan bir kova alıp küçük dereye indi ve kovayı berrak, pırıl pırıl suyla doldurdu. Toto ağaçlara koşup dallarda oturan kuşlara havlamaya başladı. Dorothy onu almaya gitti ve dallarda öyle nefis meyveler sarktığını gördü ki birkaçını topladı; kahvaltısını tamamlamak için tam da istediği şeydi.

Sonra eve döndü; kendisi de Toto da serin, berrak sudan kana kana içtikten sonra Zümrüt Şehir yolculuğu için hazırlanmaya koyuldu.

Dorothy'nin yalnızca bir elbisesi daha vardı, o da neyse ki temizdi ve yatağının yanındaki askıda asılı duruyordu. Mavi beyaz kareli, pamuklu bir elbiseydi; mavisi pek çok yıkamadan sonra biraz solmuş olsa da hâlâ güzel bir elbiseydi. Kız özenle yıkandı, temiz kareli elbisesini giydi ve pembe güneş şapkasını başına bağladı. Küçük bir sepet alıp dolaptaki ekmekle doldurdu, üstüne beyaz bir örtü serdi. Sonra ayaklarına baktı ve ayakkabılarının ne kadar eski ve yıpranmış olduğunu fark etti.

"Bunlar uzun bir yolculuğa kesinlikle dayanmaz, Toto," dedi. Toto da küçük siyah gözleriyle yüzüne baktı ve ne demek istediğini anladığını göstermek için kuyruğunu salladı.

O sırada Dorothy masanın üstünde duran, Doğu'nun Cadısı'na ait olmuş gümüş ayakkabıları gördü.

"Acaba bana olur mu?" dedi Toto'ya. "Uzun bir yürüyüş için tam biçilmiş kaftan olurlar, çünkü eskiyip yıpranmazlar."

Eski deri ayakkabılarını çıkarıp gümüş olanları denedi; sanki onun için yapılmışçasına ayağına tam oturdu.

Sonunda sepetini aldı.

"Haydi gel, Toto," dedi. "Zümrüt Şehir'e gidip Büyük Oz'a yeniden Kansas'a nasıl dönebileceğimizi soracağız."

Kapıyı kapattı, kilitledi ve anahtarı özenle elbisesinin cebine koydu. Böylece, arkasında ağır ağır tırıs giden Toto'yla birlikte yolculuğuna başladı.

Yakınlarda birkaç yol vardı ama sarı tuğlalarla döşeli olanı bulması uzun sürmedi. Kısa süre sonra Zümrüt Şehir'e doğru çevik adımlarla yürüyordu; gümüş ayakkabıları sert, sarı yolda neşeyle tıkırdıyordu. Güneş parlıyor, kuşlar tatlı tatlı ötüyordu; birdenbire kendi ülkesinden koparılıp yabancı bir diyarın ortasına bırakılmış küçük bir kızın hissedeceğini düşündüğünüz kadar kötü hissetmiyordu Dorothy.

Yürürken etrafındaki ülkenin ne kadar güzel olduğunu görüp şaşırdı. Yolun iki yanında zarif bir maviye boyanmış derli toplu çitler, onların ötesinde de bol bol tahıl ve sebze tarlaları vardı. Belli ki Mançkinler iyi çiftçilerdi ve bol ürün yetiştirmeyi biliyorlardı. Arada bir bir evin önünden geçiyordu; insanlar dışarı çıkıp ona bakıyor, o geçerken eğilerek selam veriyorlardı, çünkü Kötü Cadı'nın yok olmasına ve kendilerinin esaretten kurtulmasına onun vesile olduğunu herkes biliyordu. Mançkinlerin evleri tuhaf görünüşlü yapılardı; her biri yuvarlaktı ve çatısı büyük bir kubbeydi. Hepsi maviye boyanmıştı, çünkü bu Doğu ülkesinde en sevilen renk maviydi.

Akşama doğru, uzun yürüyüşten yorulan Dorothy geceyi nerede geçireceğini düşünmeye başlamışken ötekilerden biraz daha büyük bir eve vardı. Önündeki yeşil çimenlikte birçok kadın ve erkek dans ediyordu. Beş küçük kemancı olanca güçleriyle çalıyor, insanlar gülüp şarkı söylüyordu; yakındaki büyük bir masa nefis meyveler ve cevizler, turtalar ve kekler, daha bir sürü güzel yiyecekle donatılmıştı.

İnsanlar Dorothy'yi güler yüzle karşıladılar, onu akşam yemeğine ve geceyi yanlarında geçirmeye davet ettiler; çünkü burası ülkenin en zengin Mançkinlerinden birinin eviydi ve dostları, Kötü Cadı'nın esaretinden kurtuluşlarını kutlamak için onun yanında toplanmışlardı.

Dorothy doyurucu bir akşam yemeği yedi; ona adı Boq olan zengin Mançkin bizzat hizmet etti. Sonra bir kanepeye oturup insanların dansını seyretti.

Boq onun gümüş ayakkabılarını görünce, "Büyük bir büyücü olmalısın," dedi.

"Neden?" diye sordu kız.

"Çünkü gümüş ayakkabılar giyiyorsun ve Kötü Cadı'yı öldürdün. Üstelik elbisende beyaz var; beyazı yalnızca cadılar ve büyücüler giyer."

"Elbisem mavi beyaz kareli," dedi Dorothy, üstündeki kırışıklıkları düzelterek.

"Bunu giymen çok incelik," dedi Boq. "Mavi Mançkinlerin rengi, beyaz da cadı rengi. Böylece senin dost bir cadı olduğunu anlıyoruz."

Dorothy buna ne diyeceğini bilemedi, çünkü herkes onu cadı sanıyor gibiydi; oysa kendisinin, bir kasırganın tesadüfüyle yabancı bir diyara düşmüş sıradan küçük bir kız olduğunu çok iyi biliyordu.

Dans seyretmekten yorulunca Boq onu eve götürdü ve ona içinde güzel bir yatak olan bir oda verdi. Çarşaflar mavi kumaştandı; Dorothy, Toto yanındaki mavi kilimin üstünde kıvrılmış yatarken, sabaha kadar o çarşafların arasında mışıl mışıl uyudu.

Doyurucu bir kahvaltı yaptı ve Toto'yla oynayan, kuyruğunu çekip neşeyle cıvıldayan, gülen minicik bir Mançkin bebeğini seyretti; bebek Dorothy'yi çok eğlendirdi. Toto herkes için ilginç bir merak konusuydu, çünkü daha önce hiç köpek görmemişlerdi.

"Zümrüt Şehir buraya ne kadar uzak?" diye sordu kız.

"Bilmiyorum," diye cevap verdi Boq ciddiyetle, "çünkü oraya hiç gitmedim. İşi olmadıkça insanların Oz'dan uzak durması daha iyidir. Ama Zümrüt Şehir'e uzun bir yol var, günlerce sürer. Buralar bereketli ve hoştur, ama yolculuğunun sonuna varmadan önce engebeli ve tehlikeli yerlerden geçmen gerekecek."

Bu Dorothy'yi biraz kaygılandırdı, ama Kansas'a yeniden dönmesine yalnızca Büyük Oz'un yardım edebileceğini biliyordu; bu yüzden cesurca geri dönmemeye karar verdi.

Dostlarıyla vedalaştı ve yeniden sarı tuğlalı yolda yürümeye başladı. Birkaç kilometre gittikten sonra dinlenmek için durmayı düşündü; yolun kenarındaki çitin tepesine tırmanıp oturdu. Çitin ötesinde büyük bir mısır tarlası vardı; pek uzak olmayan bir yerde, kuşları olgun mısırlardan uzak tutmak için yüksek bir direğe yerleştirilmiş bir Korkuluk gördü.

Dorothy çenesini eline dayayıp düşünceli düşünceli Korkuluğa baktı. Başı samanla doldurulmuş küçük bir çuvaldı; yüz gibi görünsün diye üstüne gözler, burun ve ağız çizilmişti. Başının üstüne bir zamanlar bir Mançkine ait olmuş, eski, sivri uçlu mavi bir şapka konmuştu; vücudunun geri kalanı da eskimiş, solmuş, yine samanla doldurulmuş mavi bir takım elbiseydi. Ayaklarında bu ülkedeki her erkeğin giydiği türden, konçları mavi eski çizmeler vardı; figür, sırtına saplanmış direk sayesinde mısır saplarının üstünde yükseliyordu.

Dorothy Korkuluğun tuhaf, boyalı yüzüne dikkatle bakarken, gözlerden birinin ağır ağır kendisine göz kırptığını görüp şaşırdı. İlk başta yanıldığını düşündü, çünkü Kansas'taki korkuluklardan hiçbiri göz kırpmazdı; ama derken figür dostça başını salladı. Bunun üzerine Dorothy çitten inip ona doğru yürüdü; Toto da direğin etrafında koşup havlıyordu.

"İyi günler," dedi Korkuluk, epeyce boğuk bir sesle.

"Sen mi konuştun?" diye sordu kız hayretle.

"Elbette," diye cevap verdi Korkuluk. "Nasılsın?"

"Oldukça iyiyim, teşekkür ederim," diye karşılık verdi Dorothy kibarca. "Ya sen nasılsın?"

"Pek iyi değilim," dedi Korkuluk gülümseyerek, "çünkü gece gündüz burada tünemiş kargaları korkutmak çok sıkıcı."

"İnemez misin?" diye sordu Dorothy.

"Hayır, çünkü bu direk sırtıma saplı. Direği çekip çıkarırsan sana çok minnettar kalırım."

Dorothy iki kolunu uzatıp figürü direkten indirdi; samanla dolu olduğu için oldukça hafifti.

"Çok teşekkür ederim," dedi Korkuluk, yere konduğunda. "Yeniden doğmuş gibiyim."

Dorothy buna şaşırdı, çünkü içi doldurulmuş bir adamın konuştuğunu duymak, onun eğilip selam verdiğini ve yanında yürüdüğünü görmek tuhaf geliyordu.

"Sen kimsin?" diye sordu Korkuluk, gerinip esnedikten sonra. "Nereye gidiyorsun?"

"Adım Dorothy," dedi kız, "Zümrüt Şehir'e gidiyorum; Büyük Oz'dan beni Kansas'a geri göndermesini isteyeceğim."

"Zümrüt Şehir nerede?" diye sordu Korkuluk. "Oz da kim?"

"Aa, bilmiyor musun?" diye karşılık verdi kız şaşkınlıkla.

"Yok, gerçekten bilmiyorum. Hiçbir şey bilmem. Görüyorsun ya, içim samanla dolu, hiç beynim yok," diye cevap verdi Korkuluk üzgün üzgün.

"Ah," dedi Dorothy, "senin adına çok üzüldüm."

"Sence," diye sordu Korkuluk, "seninle Zümrüt Şehir'e gelirsem Oz bana biraz beyin verir mi?"

"Bilemem," diye cevap verdi kız, "ama istersen benimle gelebilirsin. Oz sana beyin vermezse bile şimdikinden kötü durumda olmazsın."

"Doğru," dedi Korkuluk. "Bak," diye devam etti sır verir gibi, "kollarımın, bacaklarımın ve gövdemin samanla dolu olmasına aldırmıyorum, çünkü canım yanmaz. Biri ayak parmaklarıma bassa ya da bana iğne batırsa fark etmez, çünkü hissetmem. Ama insanların bana aptal demesini istemiyorum; başım seninki gibi beyinle değil de samanla dolu kalırsa nasıl bir şey bilebilirim ki?"

"Ne hissettiğini anlıyorum," dedi ona gerçekten üzülen küçük kız. "Benimle gelirsen Oz'dan senin için elinden geleni yapmasını isterim."

"Teşekkür ederim," diye cevap verdi Korkuluk minnetle.

Yola geri yürüdüler. Dorothy onun çitten geçmesine yardım etti ve Zümrüt Şehir'e doğru sarı tuğlalı yolda yürümeye başladılar.

Toto ilk başta kafileye bu yeni katılımdan hoşlanmadı. Samanın içinde bir fare yuvası olabileceğinden şüpheleniyormuş gibi doldurulmuş adamın etrafını kokladı ve sık sık Korkuluğa düşmanca hırladı.

"Toto'ya aldırma," dedi Dorothy yeni dostuna. "Asla ısırmaz."

"Yok, korkmuyorum," diye cevap verdi Korkuluk. "Samana zarar veremez. İzin ver de şu sepeti senin için ben taşıyayım. Bana zahmet olmaz, çünkü yorulmam. Sana bir sır vereyim," diye devam etti yürürken. "Dünyada korktuğum tek bir şey var."

"Nedir o?" diye sordu Dorothy. "Seni yapan Mançkin çiftçi mi?"

"Hayır," diye cevap verdi Korkuluk, "yanan bir kibrit."$kitap$, 826) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 3, $kitap$IV. Ormandan Geçen Yol$kitap$, $kitap$Birkaç saat sonra yol bozulmaya başladı; yürümek öyle zorlaştı ki Korkuluk, burada çok engebeli olan sarı tuğlalara sık sık takılıp sendeledi. Hatta kimi yerlerde tuğlalar kırılmış ya da hiç yoktu; geride kalan çukurların üstünden Toto atlıyor, Dorothy ise etrafından dolaşıyordu. Korkuluğa gelince, beyni olmadığı için dosdoğru yürüyor, böylece çukurlara basıp sert tuğlaların üstüne boylu boyunca kapaklanıyordu. Ama bu onu hiç acıtmıyordu; Dorothy onu kaldırıp yeniden ayağa dikiyor, Korkuluk da kendi talihsizliğine onunla birlikte neşeyle gülüyordu.

Buradaki çiftlikler geride kalanlar kadar bakımlı değildi. Evler de meyve ağaçları da daha azdı; ilerledikçe ülke daha kasvetli ve ıssız bir hal alıyordu.

Öğleyin küçük bir derenin yakınında yol kenarına oturdular; Dorothy sepetini açıp biraz ekmek çıkardı. Bir parçasını Korkuluğa uzattı ama o geri çevirdi.

"Ben hiç acıkmam," dedi, "acıkmamam da büyük şans, çünkü ağzım yalnızca boyayla çizilmiş; yemek yiyebilmek için orayı delersem içimdeki saman dışarı çıkar, bu da başımın şeklini bozar."

Dorothy bunun doğru olduğunu hemen anladı; bu yüzden yalnızca başını sallayıp ekmeğini yemeye devam etti.

"Bana biraz kendinden ve geldiğin ülkeden bahset," dedi Korkuluk, kız yemeğini bitirince. Dorothy de ona Kansas'ı, oradaki her şeyin ne kadar gri olduğunu ve kasırganın onu bu tuhaf Oz Ülkesi'ne nasıl taşıdığını anlattı.

Korkuluk dikkatle dinledi ve şöyle dedi: "Bu güzel ülkeyi bırakıp Kansas dediğin o kuru, gri yere neden dönmek istediğini anlayamıyorum."

"Bunun nedeni senin beyninin olmaması," diye cevap verdi kız. "Evlerimiz ne kadar kasvetli ve gri olursa olsun, biz etten kemikten insanlar, ne kadar güzel olursa olsun başka herhangi bir ülkede değil, orada yaşamayı tercih ederiz. Hiçbir yer ev gibi değildir."

Korkuluk iç geçirdi.

"Tabii ki bunu anlayamam," dedi. "Sizin de başınız benimki gibi samanla dolu olsaydı, muhtemelen hepiniz güzel yerlerde yaşardınız ve Kansas'ta tek bir insan kalmazdı. Kansas için büyük şans ki sizin beyniniz var."

"Dinlenirken bana bir hikâye anlatmaz mısın?" diye sordu çocuk.

Korkuluk ona sitemle baktı ve şöyle cevap verdi:

"Hayatım o kadar kısa sürdü ki gerçekten hiçbir şey bilmiyorum. Daha evvelsi gün yapıldım. Ondan önce dünyada olup bitenlerin hepsi benim için bilinmez. Neyse ki çiftçi başımı yaparken ilk iş kulaklarımı çizdi, böylece neler olup bittiğini duydum. Yanında başka bir Mançkin vardı; duyduğum ilk şey çiftçinin, 'Bu kulakları nasıl buldun?' demesiydi.

"'Düz değiller,' diye cevap verdi öteki.

"'Boş ver,' dedi çiftçi. 'Ne de olsa kulak onlar.' Bu da yeterince doğruydu.

"'Şimdi gözleri yapayım,' dedi çiftçi. Böylece sağ gözümü çizdi; göz biter bitmez kendimi ona ve etrafımdaki her şeye büyük bir merakla bakarken buldum, çünkü dünyaya ilk bakışımdı bu.

"'Epey güzel bir göz oldu,' dedi çiftçiyi seyreden Mançkin. 'Mavi boya göz için tam uygun renk.'

"'Ötekini biraz daha büyük yapayım,' dedi çiftçi. İkinci göz de bitince eskisinden çok daha iyi görebiliyordum. Sonra burnumu ve ağzımı yaptı. Ama konuşmadım, çünkü o zamanlar ağzın ne işe yaradığını bilmiyordum. Gövdemi, kollarımı ve bacaklarımı yapışlarını seyretmek çok eğlenceliydi; sonunda başımı da takınca kendimle çok gurur duydum, çünkü herkes kadar iyi bir adam olduğumu düşünüyordum.

"'Bu adam kargaları çabucak korkutur,' dedi çiftçi. 'Tıpkı bir insana benziyor.'

"'Yahu, o zaten bir insan,' dedi öteki; ben de ona tamamen katıldım. Çiftçi beni koltuğunun altında mısır tarlasına taşıdı ve beni bulduğun o uzun direğe dikti. Kısa süre sonra arkadaşıyla birlikte yürüyüp gittiler ve beni yalnız bıraktılar.

"Böyle terk edilmekten hoşlanmadım. Bu yüzden arkalarından yürümeye çalıştım. Ama ayaklarım yere değmiyordu, o direkte kalmak zorunda kaldım. Yalnız bir hayattı, çünkü daha o kadar kısa süre önce yapılmıştım ki düşünecek hiçbir şeyim yoktu. Tarlaya birçok karga ve başka kuş geldi, ama beni görür görmez beni bir Mançkin sanıp yeniden uçup gittiler; bu hoşuma gitti ve kendimi oldukça önemli biri gibi hissettim. Derken yaşlı bir karga yanıma uçtu, beni dikkatle süzdükten sonra omzuma konup şöyle dedi:

"'Şu çiftçi beni bu kaba hileyle kandıracağını mı sandı acaba? Aklı başında her karga senin yalnızca samanla doldurulmuş olduğunu görür.' Sonra ayaklarımın dibine sekip canının istediği kadar mısır yedi. Öteki kuşlar da benim ona bir zarar vermediğimi görünce mısır yemeye geldiler; kısa sürede etrafımda kocaman bir sürü toplandı.

"Buna üzüldüm, çünkü bu, ne de olsa o kadar iyi bir Korkuluk olmadığımı gösteriyordu; ama yaşlı karga beni teselli edip şöyle dedi: 'Kafanda bir beynin olsaydı, onlardan herhangi biri kadar iyi, hatta bazılarından daha iyi bir adam olurdun. İnsan ister karga olsun ister adam, bu dünyada sahip olmaya değer tek şey beyindir.'

"Kargalar gittikten sonra bunu düşündüm ve biraz beyin edinmek için çok çabalamaya karar verdim. İyi ki sen çıkageldin ve beni o kazıktan indirdin; söylediklerine bakılırsa, Zümrüt Şehir'e varır varmaz Büyük Oz'un bana beyin vereceğinden eminim."

"Umarım öyle olur," dedi Dorothy içtenlikle, "madem bu kadar istiyorsun."

"Ah, evet, çok istiyorum," diye karşılık verdi Korkuluk. "İnsanın aptal olduğunu bilmesi o kadar rahatsız edici bir duygu ki."

"Peki," dedi kız, "haydi gidelim." Ve sepeti Korkuluğa verdi.

Artık yol kenarlarında hiç çit yoktu; toprak engebeli ve sürülmemişti. Akşama doğru büyük bir ormana vardılar; ağaçlar o kadar iri ve sık büyümüştü ki dalları sarı tuğlalı yolun üstünde birleşiyordu. Ağaçların altı neredeyse karanlıktı, çünkü dallar gün ışığını kesiyordu; ama yolcular durmadılar ve ormana daldılar.

"Bu yol içeri giriyorsa, bir yerden de dışarı çıkıyordur," dedi Korkuluk, "Zümrüt Şehir de yolun öbür ucunda olduğuna göre, yol bizi nereye götürürse oraya gitmeliyiz."

"Bunu herkes bilir," dedi Dorothy.

"Elbette; ben de bu yüzden biliyorum," diye karşılık verdi Korkuluk. "Çözmek için beyin gerekseydi, asla söyleyemezdim."

Bir saat kadar sonra ışık iyice söndü ve kendilerini karanlıkta tökezleyerek ilerlerken buldular. Dorothy hiçbir şey göremiyordu ama Toto görebiliyordu, çünkü bazı köpekler karanlıkta çok iyi görür; Korkuluk da gündüzki kadar iyi gördüğünü söyledi. Dorothy onun koluna girdi ve böylece epeyce iyi ilerleyebildi.

"Bir ev ya da geceyi geçirebileceğimiz bir yer görürsen," dedi, "bana söylemelisin, çünkü karanlıkta yürümek çok zahmetli."

Az sonra Korkuluk durdu.

"Sağımızda küçük bir kulübe görüyorum," dedi, "kütüklerden ve dallardan yapılmış. Oraya gidelim mi?"

"Evet, hem de nasıl," diye cevap verdi çocuk. "Yorgunluktan bittim."

Korkuluk onu ağaçların arasından kulübeye kadar götürdü; Dorothy içeri girdi ve bir köşede kuru yapraklardan bir yatak buldu. Hemen uzandı ve yanındaki Toto'yla birlikte çok geçmeden derin bir uykuya daldı. Hiç yorulmayan Korkuluk ise öbür köşede ayakta durdu ve sabah olana kadar sabırla bekledi.$kitap$, 597) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 4, $kitap$V. Teneke Oduncunun Kurtarılışı$kitap$, $kitap$Dorothy uyandığında güneş ağaçların arasından parlıyordu; Toto ise çoktan dışarı çıkmış, etrafındaki kuşları ve sincapları kovalıyordu. Dorothy doğrulup oturdu ve etrafına bakındı. Korkuluk hâlâ köşesinde sabırla dikilmiş, onu bekliyordu.

"Gidip su aramalıyız," dedi ona.

"Su ne için lazım?" diye sordu Korkuluk.

"Yolun tozundan sonra yüzümü yıkamak için; bir de içmek için, kuru ekmek boğazıma takılmasın diye."

"Etten yapılmış olmak zahmetli olsa gerek," dedi Korkuluk düşünceli düşünceli, "çünkü uyumak, yemek ve içmek zorundasın. Ama beynin var; doğru dürüst düşünebilmek için bu kadar zahmete değer."

Kulübeden çıkıp ağaçların arasında yürüdüler ve sonunda berrak sulu küçük bir pınar buldular; Dorothy orada su içti, yıkandı ve kahvaltısını yaptı. Sepette pek fazla ekmek kalmadığını gördü; Korkuluğun hiçbir şey yemek zorunda olmamasına şükretti, çünkü kalan ekmek kendisiyle Toto'nun o günkü karnını ancak doyuracaktı.

Yemeğini bitirip sarı tuğlalı yola dönmek üzereyken, yakınlarda derin bir inilti duyunca irkildi.

"O da neydi?" diye sordu çekinerek.

"Hiç bilemiyorum," diye cevap verdi Korkuluk, "ama gidip bakabiliriz."

Tam o sırada kulaklarına bir inilti daha geldi; ses arkalarından geliyor gibiydi. Dönüp ormanda birkaç adım yürüdüler; derken Dorothy, ağaçların arasından süzülen bir güneş ışınında parıldayan bir şey gördü. Oraya koştu, sonra şaşkınlıkla küçük bir çığlık atıp olduğu yerde kaldı.

Büyük ağaçlardan biri yarısına kadar kesilmişti; yanında, ellerinde havaya kaldırılmış bir baltayla, baştan aşağı tenekeden yapılmış bir adam duruyordu. Başı, kolları ve bacakları gövdesine eklemlerle bağlıydı, ama hiç kıpırdayamıyormuş gibi kaskatı duruyordu.

Dorothy ona hayretle baktı, Korkuluk da öyle; Toto ise sert sert havlayıp teneke bacaklara bir ısırık attı ve dişleri acıdı.

"Sen mi inledin?" diye sordu Dorothy.

"Evet," diye cevap verdi teneke adam, "ben inledim. Bir yıldan fazladır inliyorum, ama daha önce hiç kimse sesimi duyup yardımıma gelmedi."

"Senin için ne yapabilirim?" diye sordu Dorothy yumuşak bir sesle, çünkü adamın konuştuğu hüzünlü ses onu duygulandırmıştı.

"Bir yağdanlık getirip eklemlerimi yağla," diye cevap verdi adam. "Öyle kötü paslandılar ki hiç oynatamıyorum; iyice yağlanırsam çabucak eski halime dönerim. Kulübemdeki rafta bir yağdanlık bulacaksın."

Dorothy hemen kulübeye koşup yağdanlığı buldu, sonra geri dönüp telaşla sordu: "Eklemlerin nerede?"

"Önce boynumu yağla," diye cevap verdi Teneke Oduncu. Dorothy boynunu yağladı; boyun epeyce paslandığı için Korkuluk teneke başı tutup, rahatça dönene kadar yavaşça bir o yana bir bu yana oynattı; sonra adam başını kendi başına çevirebildi.

"Şimdi kollarımın eklemlerini yağla," dedi. Dorothy onları yağladı, Korkuluk da tamamen pastan kurtulup yeni gibi olana kadar onları dikkatle büktü.

Teneke Oduncu memnuniyetle iç geçirdi ve baltasını indirip ağaca dayadı.

"Ne büyük rahatlık," dedi. "Paslandığımdan beri o baltayı havada tutuyordum, sonunda yere indirebildiğime sevindim. Şimdi bacaklarımın eklemlerini de yağlarsanız tamamen düzelirim."

Böylece bacaklarını, rahatça oynatabilene kadar yağladılar; o da kurtarıldığı için onlara tekrar tekrar teşekkür etti, çünkü çok kibar ve minnettar bir yaratığa benziyordu.

"Siz gelmeseydiniz sonsuza dek orada dikilip kalabilirdim," dedi, "yani hayatımı kesinlikle kurtardınız. Buraya nasıl düştünüz?"

"Büyük Oz'u görmek için Zümrüt Şehir'e gidiyoruz," diye cevap verdi Dorothy, "geceyi geçirmek için de senin kulübende mola verdik."

"Oz'u neden görmek istiyorsunuz?" diye sordu Oduncu.

"Ben beni Kansas'a geri göndermesini istiyorum, Korkuluk da kafasına biraz beyin koymasını," diye cevap verdi Dorothy.

Teneke Oduncu bir an derin derin düşünür gibi oldu. Sonra şöyle dedi:

"Sence Oz bana bir kalp verebilir mi?"

"Herhalde verebilir," diye cevap verdi Dorothy. "Korkuluğa beyin vermek kadar kolay olur."

"Doğru," diye karşılık verdi Teneke Oduncu. "O halde, aranıza katılmama izin verirseniz, ben de Zümrüt Şehir'e gidip Oz'dan bana yardım etmesini isteyeceğim."

"Gel bizimle," dedi Korkuluk içtenlikle; Dorothy de ona yol arkadaşlığı etmesinden memnun olacağını ekledi. Böylece Teneke Oduncu baltasını omzuna aldı ve hep birlikte ormanı geçip sarı tuğlayla döşeli yola vardılar.

Teneke Oduncu, Dorothy'den yağdanlığı sepetine koymasını istemişti. "Çünkü," demişti, "yağmura yakalanıp yeniden paslanırsam yağdanlığa çok ihtiyacım olur."

Yeni arkadaşlarının kafileye katılması büyük şanstı, çünkü yolculuğa yeniden başladıktan kısa süre sonra, ağaçların ve dalların yolun üstünde öyle sık büyüdüğü bir yere vardılar ki yolcular geçemedi. Ama Teneke Oduncu baltasıyla işe koyuldu ve öyle güzel kesti ki kısa sürede bütün kafileye bir geçit açtı.

Dorothy yürürken öyle dalgın düşünüyordu ki, Korkuluğun bir çukura takılıp yolun kenarına yuvarlandığını fark etmedi. Hatta Korkuluk kalkmasına yardım etsin diye ona seslenmek zorunda kaldı.

"Neden çukurun etrafından dolaşmadın?" diye sordu Teneke Oduncu.

"O kadarını bilecek kadar akıllı değilim," diye cevap verdi Korkuluk neşeyle. "Kafam samanla dolu, biliyorsun; Oz'a biraz beyin istemeye de bu yüzden gidiyorum."

"Anlıyorum," dedi Teneke Oduncu. "Ama ne de olsa beyin dünyadaki en iyi şey değildir."

"Senin beynin var mı?" diye sordu Korkuluk.

"Hayır, kafam bomboş," diye cevap verdi Oduncu. "Ama bir zamanlar beynim de vardı, kalbim de; ikisini de denemiş biri olarak, kalbim olmasını çok daha fazla isterim."

"Peki bu neden?" diye sordu Korkuluk.

"Sana hikâyemi anlatayım, o zaman anlarsın."

Böylece, ormanın içinde yürürlerken Teneke Oduncu şu hikâyeyi anlattı:

"Ormanda ağaç kesip odununu satarak geçimini sağlayan bir oduncunun oğlu olarak doğdum. Büyüyünce ben de oduncu oldum; babam öldükten sonra yaşlı annem yaşadığı sürece ona baktım. Sonra yalnız yaşamak yerine evlenmeye karar verdim, yalnızlık çekmeyeyim diye.

"Mançkin kızlarından biri öyle güzeldi ki çok geçmeden onu bütün kalbimle sevmeye başladım. O da, ona daha iyi bir ev yapacak kadar para kazanır kazanmaz benimle evlenmeye söz verdi; ben de her zamankinden daha çok çalışmaya koyuldum. Ama kız, onun kimseyle evlenmesini istemeyen yaşlı bir kadınla yaşıyordu; kadın öyle tembeldi ki kızın yanında kalıp yemek yapmasını ve ev işlerini görmesini istiyordu. Bu yüzden yaşlı kadın Doğu'nun Kötü Cadısı'na gitti ve evliliği engellerse ona iki koyun ve bir inek vereceğini söyledi. Bunun üzerine Kötü Cadı baltamı büyüledi; bir gün, yeni eve ve karıma bir an önce kavuşmak için var gücümle ağaç keserken, balta birden kaydı ve sol bacağımı kesip kopardı.

"Bu ilk başta büyük bir felaket gibi göründü, çünkü tek bacaklı bir adamın iyi bir oduncu olamayacağını biliyordum. Bu yüzden bir tenekeciye gidip bana tenekeden yeni bir bacak yaptırdım. Alıştıktan sonra bacak çok iyi işledi. Ama bu davranışım Doğu'nun Kötü Cadısı'nı kızdırdı, çünkü yaşlı kadına benim o güzel Mançkin kızıyla evlenemeyeceğime söz vermişti. Yeniden ağaç kesmeye başladığımda baltam kaydı ve sağ bacağımı kesti. Tenekeciye yine gittim, o da bana yine tenekeden bir bacak yaptı. Bundan sonra büyülü balta kollarımı birbiri ardına kesti; ama ben hiç yılmadan onların yerine teneke kollar taktırdım. Bunun üzerine Kötü Cadı baltayı kaydırıp başımı kesti; ilk başta bunun sonum olduğunu sandım. Ama tenekeci tesadüfen oradan geçiyordu ve bana tenekeden yeni bir baş yaptı.

"O zaman Kötü Cadı'yı yendiğimi sandım ve her zamankinden çok çalıştım; ama düşmanımın ne kadar acımasız olabileceğini hiç bilmiyordum. Güzel Mançkin kızına olan aşkımı öldürmek için yeni bir yol düşündü ve baltamı yeniden kaydırdı; balta gövdemi boydan boya keserek beni ikiye ayırdı. Tenekeci bir kez daha yardımıma yetişti ve bana tenekeden bir gövde yaptı; teneke kollarımı, bacaklarımı ve başımı eklemlerle bu gövdeye bağladı, böylece eskisi kadar iyi hareket edebiliyordum. Ama ne yazık ki artık kalbim yoktu; bu yüzden Mançkin kızına olan bütün sevgimi yitirdim, onunla evlenip evlenmemek umurumda olmadı. Sanırım hâlâ yaşlı kadınla yaşıyor ve gelip onu almamı bekliyor.

"Gövdem güneşte öyle parlıyordu ki onunla çok gurur duydum; artık baltam kaysa da önemi yoktu, çünkü beni kesemezdi. Tek bir tehlike vardı: eklemlerimin paslanması; ama kulübemde bir yağdanlık bulunduruyor ve gerektikçe kendimi yağlamaya özen gösteriyordum. Ne var ki bunu yapmayı unuttuğum bir gün geldi; bir sağanağa yakalandım ve daha tehlikeyi düşünemeden eklemlerim paslandı, siz yardımıma gelene kadar da ormanda öylece dikilip kaldım. Katlanması korkunç bir şeydi, ama orada durduğum bir yıl boyunca, başıma gelen en büyük kaybın kalbimi yitirmek olduğunu düşünecek zamanım oldu. Âşıkken dünyanın en mutlu adamıydım; ama kalbi olmayan kimse sevemez, bu yüzden Oz'dan bana bir kalp vermesini istemeye kararlıyım. Verirse Mançkin kızına geri dönüp onunla evleneceğim."

Hem Dorothy hem Korkuluk, Teneke Oduncu'nun hikâyesiyle çok ilgilenmişlerdi; artık neden yeni bir kalbe kavuşmak için bu kadar can attığını anlıyorlardı.

"Yine de," dedi Korkuluk, "ben kalp yerine beyin isteyeceğim; çünkü aptal biri kalbi olsa bile onunla ne yapacağını bilemez."

"Ben kalbi seçerim," diye karşılık verdi Teneke Oduncu, "çünkü beyin insanı mutlu etmez, mutluluk da dünyadaki en iyi şeydir."

Dorothy hiçbir şey söylemedi, çünkü iki arkadaşından hangisinin haklı olduğunu kestiremiyordu; yeter ki Kansas'a, Em Teyze'nin yanına dönebilsin, Oduncunun beyninin, Korkuluğun da kalbinin olmaması ya da her birinin istediğine kavuşması o kadar da önemli değildi, diye düşündü.

Onu en çok kaygılandıran ekmeğin neredeyse bitmiş olmasıydı; kendisi ve Toto için bir öğün daha sepeti boşaltacaktı. Gerçi ne Oduncu ne de Korkuluk hiçbir şey yemiyordu, ama o ne tenekeden ne de samandan yapılmıştı; beslenmeden yaşayamazdı.$kitap$, 847) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 5, $kitap$VI. Korkak Aslan$kitap$, $kitap$Bütün bu süre boyunca Dorothy ile arkadaşları sık ormanın içinde yürüyorlardı. Yol hâlâ sarı tuğlayla döşeliydi, ama tuğlalar ağaçlardan düşmüş kuru dallarla ve ölü yapraklarla epeyce örtülmüştü; yürümek hiç de kolay değildi.

Ormanın bu kesiminde pek kuş yoktu, çünkü kuşlar bol güneşli açık arazileri sever. Ama arada bir, ağaçların arasına gizlenmiş bir yabani hayvandan derin bir hırlama geliyordu. Bu sesler küçük kızın kalbini hızlı hızlı çarptırıyordu, çünkü onları neyin çıkardığını bilmiyordu; ama Toto biliyordu; Dorothy'nin yanından ayrılmadan yürüyor, karşılık olarak havlamıyordu bile.

"Ormandan çıkmamız," diye sordu çocuk Teneke Oduncu'ya, "ne kadar sürer?"

"Bilemem," diye cevap verdi Oduncu, "çünkü Zümrüt Şehir'e hiç gitmedim. Ama ben çocukken babam bir kez oraya gitmişti; tehlikeli bir ülkeden geçen uzun bir yolculuk olduğunu, ama Oz'un oturduğu şehre yaklaştıkça ülkenin güzelleştiğini söylemişti. Gerçi yağdanlığım yanımda olduğu sürece ben korkmam; Korkuluğa da hiçbir şey zarar veremez; sen ise alnında İyi Cadı'nın öpücüğünün izini taşıyorsun, o da seni kötülüklerden korur."

"Ama Toto!" dedi kız kaygıyla. "Onu ne koruyacak?"

"Tehlikeye düşerse onu biz kendimiz korumalıyız," diye cevap verdi Teneke Oduncu.

Tam o konuşurken ormandan korkunç bir kükreme yükseldi ve bir sonraki anda kocaman bir Aslan yola fırladı. Pençesinin tek darbesiyle Korkuluğu fırıl fırıl döndürerek yolun kenarına savurdu, sonra keskin pençeleriyle Teneke Oduncu'ya saldırdı. Ama Oduncu yola devrilip hareketsiz kalmasına rağmen, Aslan şaşkınlıkla tenekede hiçbir iz bırakamadığını gördü.

Küçük Toto karşısında bir düşman bulunca havlayarak Aslan'ın üstüne koştu; koca hayvan köpeği ısırmak için ağzını açmıştı ki, Toto'nun öldürüleceğinden korkan Dorothy tehlikeye aldırmadan ileri atıldı ve olanca gücüyle Aslan'ın burnuna bir tokat attı, bir yandan da bağırdı:

"Sakın Toto'yu ısırmaya kalkma! Utanmalısın, senin gibi koca bir hayvan zavallı küçük bir köpeği ısıracak!"

"Isırmadım ki," dedi Aslan, Dorothy'nin vurduğu yerde burnunu pençesiyle ovuşturarak.

"Hayır, ama ısırmaya çalıştın," diye çıkıştı kız. "Sen koca bir korkaktan başka bir şey değilsin."

"Biliyorum," dedi Aslan, utançla başını öne eğerek. "Hep biliyordum. Ama elimden ne gelir?"

"Ne bileyim ben. Zavallı Korkuluk gibi içi doldurulmuş bir adama vurmak, düşünsene!"

"İçi doldurulmuş mu?" diye sordu Aslan şaşkınlıkla, kızın Korkuluğu kaldırıp ayağa diktiğini ve vurup vurup yeniden şekle soktuğunu seyrederken.

"Tabii ki doldurulmuş," diye cevap verdi hâlâ kızgın olan Dorothy.

"Demek o yüzden bu kadar kolay devrildi," dedi Aslan. "Öyle fırıl fırıl döndüğünü görünce şaşırdım. Öteki de mi doldurulmuş?"

"Hayır," dedi Dorothy, "o tenekeden." Ve Oduncunun kalkmasına yardım etti.

"Demek o yüzden pençelerimi neredeyse köreltiyordu," dedi Aslan. "Tenekeye sürtündüklerinde sırtımdan soğuk bir ürperti geçti. Bu kadar üstüne titrediğin şu küçük hayvan ne?"

"O benim köpeğim Toto," diye cevap verdi Dorothy.

"Tenekeden mi, yoksa doldurulmuş mu?" diye sordu Aslan.

"İkisi de değil. O bir... bir... etten köpek," dedi kız.

"Ya! Tuhaf bir hayvan ve şimdi bakınca dikkat çekecek kadar küçük görünüyor. Benim gibi bir korkaktan başka kimsenin aklına böyle ufacık bir şeyi ısırmak gelmez," diye devam etti Aslan üzgün üzgün.

"Seni korkak yapan ne?" diye sordu Dorothy, koca hayvana hayretle bakarak, çünkü küçük bir at kadar iriydi.

"Bu bir sır," diye cevap verdi Aslan. "Sanırım öyle doğmuşum. Ormandaki bütün öteki hayvanlar doğal olarak benden cesur olmamı bekliyor, çünkü Aslan her yerde Hayvanlar Kralı sayılır. Çok yüksek sesle kükrersem her canlının korkup yolumdan çekildiğini öğrendim. Ne zaman bir insanla karşılaşsam ödüm koptu; ama ona bir kükredim mi, hep var gücüyle kaçıp gitti. Filler, kaplanlar ve ayılar benimle dövüşmeye kalksalardı ben kendim kaçardım, öyle korkağım ki; ama kükrediğimi duyar duymaz hepsi benden uzaklaşmaya çalışıyor, ben de tabii gitmelerine izin veriyorum."

"Ama bu doğru değil. Hayvanlar Kralı korkak olmamalı," dedi Korkuluk.

"Biliyorum," diye karşılık verdi Aslan, kuyruğunun ucuyla gözünden bir damla yaş silerek. "Bu benim en büyük derdim, hayatımı çok mutsuz ediyor. Ama ne zaman bir tehlike olsa kalbim hızlı hızlı çarpmaya başlıyor."

"Belki kalp hastalığın vardır," dedi Teneke Oduncu.

"Olabilir," dedi Aslan.

"Varsa," diye devam etti Teneke Oduncu, "sevinmelisin, çünkü bu senin bir kalbin olduğunu kanıtlar. Bana gelince, benim kalbim yok; o yüzden kalp hastalığım da olamaz."

"Belki," dedi Aslan düşünceli düşünceli, "kalbim olmasaydı korkak olmazdım."

"Beynin var mı?" diye sordu Korkuluk.

"Herhalde vardır. Hiç bakmadım," diye cevap verdi Aslan.

"Ben Büyük Oz'a, bana biraz beyin vermesini istemeye gidiyorum," dedi Korkuluk, "çünkü kafam samanla dolu."

"Ben de ondan bana bir kalp vermesini isteyeceğim," dedi Oduncu.

"Ben de Toto'yla beni Kansas'a geri göndermesini isteyeceğim," diye ekledi Dorothy.

"Sizce Oz bana cesaret verebilir mi?" diye sordu Korkak Aslan.

"Bana beyin verebileceği kadar kolay," dedi Korkuluk.

"Ya da bana kalp verebileceği kadar," dedi Teneke Oduncu.

"Ya da beni Kansas'a geri gönderebileceği kadar," dedi Dorothy.

"O halde, sizin için sakıncası yoksa ben de sizinle geleyim," dedi Aslan, "çünkü birazcık cesaret olmadan hayatım düpedüz çekilmez."

"Başımızın üstünde yerin var," diye cevap verdi Dorothy, "çünkü öteki yabani hayvanları uzak tutmamıza yardım edeceksin. Seni bu kadar kolay korkutabildiklerine göre, bana kalırsa onlar senden de korkak olmalı."

"Gerçekten öyleler," dedi Aslan, "ama bu beni hiç de cesur yapmıyor; korkak olduğumu bildiğim sürece mutsuz olacağım."

Böylece küçük kafile bir kez daha yola koyuldu; Aslan, Dorothy'nin yanında heybetli adımlarla yürüyordu. Toto ilk başta bu yeni arkadaşı onaylamadı, çünkü Aslan'ın kocaman çenelerinin arasında az kalsın ezileceğini unutamıyordu. Ama bir süre sonra rahatladı ve çok geçmeden Toto ile Korkak Aslan iyi dost oldular.

O günün geri kalanında yolculuklarının huzurunu bozacak başka bir macera yaşanmadı. Gerçi bir keresinde Teneke Oduncu yolda sürünen bir böceğe bastı ve zavallı minik yaratığı öldürdü. Bu Teneke Oduncu'yu çok mutsuz etti, çünkü hiçbir canlıya zarar vermemeye her zaman özen gösterirdi; yürürken üzüntü ve pişmanlıkla birkaç damla gözyaşı döktü. Bu gözyaşları yavaş yavaş yüzünden aşağı süzülüp çenesinin menteşelerine aktı ve orada pas yaptı. Az sonra Dorothy ona bir soru sorduğunda Teneke Oduncu ağzını açamadı, çünkü çeneleri pastan sımsıkı kenetlenmişti. Buna çok korktu ve onu kurtarması için Dorothy'ye bir sürü işaret yaptı, ama kız anlayamadı. Aslan da neyin ters gittiğini çözemedi. Ama Korkuluk, Dorothy'nin sepetinden yağdanlığı kaptı ve Oduncunun çenelerini yağladı; birkaç dakika sonra Oduncu eskisi kadar iyi konuşabiliyordu.

"Bu bana bir ders olsun," dedi, "nereye bastığıma bakmayı öğreneyim. Çünkü bir böcek daha öldürürsem kesinlikle yine ağlarım; ağlamak da çenelerimi paslandırıyor, konuşamıyorum."

Bundan sonra gözleri yolda, çok dikkatli yürüdü; zahmetle yol alan minicik bir karınca gördüğünde ona zarar vermemek için üstünden atlıyordu. Teneke Oduncu kalbi olmadığını çok iyi biliyordu; bu yüzden hiçbir şeye karşı acımasız ya da kaba olmamaya büyük özen gösteriyordu.

"Siz kalbi olan insanlar," dedi, "size yol gösterecek bir şeye sahipsiniz, hiç yanlış yapmanıza gerek yok; ama benim kalbim yok, bu yüzden çok dikkatli olmalıyım. Oz bana bir kalp verdiğinde tabii bu kadar dikkat etmem gerekmeyecek."$kitap$, 652) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 6, $kitap$VII. Büyük Oz'a Yolculuk$kitap$, $kitap$O gece ormanda büyük bir ağacın altında kamp kurmak zorunda kaldılar, çünkü yakınlarda hiç ev yoktu. Ağaç onları çiyden koruyacak güzel, sık bir örtü oluşturuyordu; Teneke Oduncu baltasıyla kocaman bir yığın odun kesti, Dorothy de onu ısıtan ve kendini daha az yalnız hissettiren muhteşem bir ateş yaktı. Toto'yla birlikte ekmeklerinin son kırıntılarını yediler; Dorothy artık kahvaltıda ne yapacaklarını bilmiyordu.

"İstersen," dedi Aslan, "ormana gidip senin için bir geyik avlarım. Damak zevkin pişmiş yemeği tercih edecek kadar tuhaf olduğuna göre onu ateşte kızartırsın, böylece çok güzel bir kahvaltı yapmış olursun."

"Yapma! Lütfen yapma," diye yalvardı Teneke Oduncu. "Zavallı bir geyiği öldürürsen kesinlikle ağlarım, sonra çenelerim yine paslanır."

Ama Aslan ormana gitti ve kendi akşam yemeğini buldu; ne olduğunu hiç kimse öğrenemedi, çünkü hiç sözünü etmedi. Korkuluk da cevizle dolu bir ağaç bulup Dorothy'nin sepetini doldurdu, böylece kız uzun süre aç kalmayacaktı. Dorothy bunu Korkuluğun çok nazik ve düşünceli bir davranışı olarak gördü, ama zavallı yaratığın cevizleri toplarken gösterdiği beceriksizliğe kahkahalarla güldü. Pamuk dolgulu elleri o kadar hantal, cevizler de o kadar küçüktü ki sepete koyduğu kadarını yere düşürüyordu. Ama Korkuluk sepeti doldurmanın ne kadar sürdüğüne aldırmadı, çünkü bu sayede ateşten uzak durabiliyordu; bir kıvılcımın samanına sıçrayıp onu yakmasından korkuyordu. Bu yüzden alevlerden epey uzak durdu, yalnızca Dorothy uyumak için uzandığında onu kuru yapraklarla örtmek için yaklaştı. Yapraklar kızı sıcacık tuttu ve sabaha kadar mışıl mışıl uyudu.

Gün ağarınca kız yüzünü çağıldayan küçük bir derede yıkadı ve az sonra hep birlikte Zümrüt Şehir'e doğru yola çıktılar.

Bu gün yolcular için olaylı bir gün olacaktı. Daha bir saat bile yürümemişlerdi ki önlerinde yolu kesen, ormanı iki yana göz alabildiğine ikiye bölen büyük bir hendek gördüler. Çok geniş bir hendekti; kenarına kadar sürünüp içine baktıklarında çok derin de olduğunu, dibinde birçok iri, sivri kaya bulunduğunu gördüler. Yanları öyle dikti ki hiçbiri aşağı inemezdi; bir an yolculuklarının burada sona ermesi gerekiyormuş gibi göründü.

"Ne yapacağız?" diye sordu Dorothy umutsuzca.

"En ufak bir fikrim yok," dedi Teneke Oduncu; Aslan da dağınık yelesini sallayıp düşünceli bir tavır takındı.

Ama Korkuluk şöyle dedi: "Uçamayız, orası kesin. Bu büyük hendeğe inemeyiz de. O halde, üstünden atlayamıyorsak olduğumuz yerde kalmak zorundayız."

"Sanırım ben üstünden atlayabilirim," dedi Korkak Aslan, mesafeyi kafasında dikkatle ölçtükten sonra.

"O zaman sorun yok," diye cevap verdi Korkuluk, "çünkü hepimizi tek tek sırtında karşıya taşıyabilirsin."

"Peki, deneyeyim," dedi Aslan. "Önce kim gelecek?"

"Ben," dedi Korkuluk kararlı bir sesle, "çünkü uçurumu atlayamadığını anlarsan Dorothy ölür ya da Teneke Oduncu aşağıdaki kayalarda fena halde ezilip çöker. Ama ben sırtındaysam pek fark etmez, çünkü düşmek beni hiç acıtmaz."

"Ben kendim düşmekten ödüm kopuyor," dedi Korkak Aslan, "ama sanırım denemekten başka yapacak bir şey yok. Haydi sırtıma bin de bir deneyelim."

Korkuluk Aslan'ın sırtına oturdu; koca hayvan uçurumun kenarına yürüyüp çömeldi.

"Neden koşarak atlamıyorsun?" diye sordu Korkuluk.

"Çünkü biz Aslanlar bu işleri öyle yapmayız," diye cevap verdi Aslan. Sonra büyük bir sıçrayışla havada süzüldü ve sağ salim öbür tarafa kondu. Bunu ne kadar kolay yaptığını görünce hepsi çok sevindi; Korkuluk sırtından indikten sonra Aslan hendeği yeniden aşıp geri geldi.

Dorothy sıradakinin kendisi olmasına karar verdi; Toto'yu kucağına alıp Aslan'ın sırtına tırmandı ve bir eliyle yelesine sımsıkı tutundu. Bir sonraki anda havada uçuyormuş gibi geldi ona; sonra, daha düşünmeye fırsat bulamadan, sağ salim öbür taraftaydı. Aslan üçüncü kez geri dönüp Teneke Oduncu'yu da getirdi; sonra hayvan biraz dinlensin diye hepsi birkaç dakika oturdular, çünkü büyük sıçrayışlar nefesini kesmişti ve çok uzun koşmuş büyük bir köpek gibi soluk soluğaydı.

Bu tarafta ormanı çok sık buldular; karanlık ve kasvetli görünüyordu. Aslan dinlendikten sonra sarı tuğlalı yolda yürümeye başladılar; her biri içinden, sessizce, bir gün ormanın sonuna gelip yeniden parlak güneşe kavuşup kavuşamayacaklarını merak ediyordu. Huzursuzluklarını artıran bir şey de, çok geçmeden ormanın derinliklerinden tuhaf sesler duymaları oldu; Aslan onlara, ülkenin bu kesiminde Kalidahların yaşadığını fısıldadı.

"Kalidahlar ne?" diye sordu kız.

"Ayı gibi gövdeleri ve kaplan gibi başları olan canavar hayvanlar," diye cevap verdi Aslan, "pençeleri de o kadar uzun ve keskin ki, benim Toto'yu öldürebileceğim kadar kolay beni ikiye ayırabilirler. Kalidahlardan ödüm kopar."

"Korkmana şaşırmadım," diye karşılık verdi Dorothy. "Korkunç hayvanlar olmalılar."

Aslan cevap vermek üzereydi ki birden yolu kesen başka bir uçuruma geldiler. Ama bu uçurum öyle geniş ve derindi ki Aslan üstünden atlayamayacağını hemen anladı.

Böylece ne yapmaları gerektiğini düşünmek için oturdular; uzun uzun düşündükten sonra Korkuluk şöyle dedi:

"Şurada, hendeğin hemen kıyısında büyük bir ağaç duruyor. Teneke Oduncu onu öbür tarafa düşecek şekilde kesebilirse, üstünden kolayca yürüyerek geçeriz."

"Birinci sınıf bir fikir," dedi Aslan. "İnsan neredeyse kafanda saman değil de beyin olduğundan şüphelenecek."

Oduncu hemen işe koyuldu; baltası öyle keskindi ki ağaç kısa sürede neredeyse boydan boya kesildi. Sonra Aslan güçlü ön ayaklarını ağaca dayayıp olanca gücüyle itti; koca ağaç yavaşça devrildi ve tepesindeki dallar öbür tarafa gelecek şekilde, gürültüyle hendeğin üstüne yıkıldı.

Bu tuhaf köprüden geçmeye yeni başlamışlardı ki sert bir hırlama hepsinin başını kaldırmasına neden oldu; dehşet içinde, ayı gibi gövdeleri ve kaplan gibi başları olan iki koca hayvanın kendilerine doğru koştuğunu gördüler.

"Kalidahlar!" dedi Korkak Aslan, titremeye başlayarak.

"Çabuk!" diye bağırdı Korkuluk. "Karşıya geçelim."

Böylece Toto'yu kucağına almış olan Dorothy önden gitti, Teneke Oduncu onu izledi, ardından Korkuluk geldi. Aslan, kuşkusuz korkmuş olsa da, Kalidahlarla yüzleşmek için döndü ve öyle yüksek, öyle korkunç bir kükreme kopardı ki Dorothy çığlık attı, Korkuluk sırtüstü devrildi; o yırtıcı hayvanlar bile olduğu yerde durup ona şaşkınlıkla baktı.

Ama Aslan'dan iri olduklarını görüp kendilerinin iki, onun ise bir olduğunu hatırlayınca Kalidahlar yeniden ileri atıldılar; Aslan ağacın üstünden karşıya geçti ve sonra ne yapacaklarını görmek için döndü. Yırtıcı hayvanlar bir an bile durmadan onlar da ağaçtan geçmeye başladılar. Aslan Dorothy'ye şöyle dedi:

"Mahvolduk, çünkü keskin pençeleriyle bizi kesinlikle paramparça edecekler. Ama arkama, yakınıma dur; yaşadığım sürece onlarla dövüşeceğim."

"Bir dakika!" diye seslendi Korkuluk. Yapılacak en iyi şeyin ne olduğunu düşünüyordu; şimdi Oduncudan ağacın hendeğin bu tarafına dayanan ucunu kesmesini istedi. Teneke Oduncu hemen baltasını işletmeye başladı ve tam iki Kalidah neredeyse karşıya geçmişken ağaç gürültüyle uçuruma yuvarlandı, o çirkin, hırlayan canavarları da beraberinde götürdü; ikisi de dipteki sivri kayalarda paramparça oldu.

"Eh," dedi Korkak Aslan, derin bir rahatlama soluğu alarak, "görüyorum ki biraz daha yaşayacağız, buna da sevindim, çünkü yaşamamak çok rahatsız edici bir şey olsa gerek. O yaratıklar beni öyle korkuttu ki kalbim hâlâ küt küt atıyor."

"Ah," dedi Teneke Oduncu üzgün üzgün, "keşke benim de atacak bir kalbim olsaydı."

Bu macera yolcuları ormandan çıkmak için her zamankinden daha istekli yaptı; öyle hızlı yürüdüler ki Dorothy yoruldu ve Aslan'ın sırtına binmek zorunda kaldı. İlerledikçe ağaçlar seyrekleşti, buna çok sevindiler; öğleden sonra birden, hemen önlerinde hızla akan geniş bir nehre vardılar. Suyun öbür yakasında, sarı tuğlalı yolun güzel bir ülkeden geçtiğini görebiliyorlardı; parlak çiçeklerle bezenmiş yeşil çayırlar vardı ve yolun her iki yanı nefis meyvelerle dolu ağaçlarla çevriliydi. Önlerindeki bu hoş ülkeyi görünce çok sevindiler.

"Nehri nasıl geçeceğiz?" diye sordu Dorothy.

"Bu kolay," diye cevap verdi Korkuluk. "Teneke Oduncu bize bir sal yapmalı, böylece yüzerek karşıya geçeriz."

Böylece Oduncu baltasını alıp sal yapmak için küçük ağaçları kesmeye başladı; o bununla meşgulken Korkuluk nehir kıyısında güzel meyvelerle dolu bir ağaç buldu. Bütün gün cevizden başka bir şey yememiş olan Dorothy buna sevindi ve olgun meyvelerle karnını iyice doyurdu.

Ama Teneke Oduncu kadar çalışkan ve yorulmak bilmez biri bile olsa insan, sal yapmak zaman alır; gece olduğunda iş bitmemişti. Böylece ağaçların altında rahat bir yer bulup sabaha kadar güzelce uyudular; Dorothy rüyasında Zümrüt Şehir'i ve kendisini çok yakında yeniden evine gönderecek olan iyi Büyücü Oz'u gördü.$kitap$, 759) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 7, $kitap$VIII. Ölümcül Gelincik Tarlası$kitap$, $kitap$Küçük yolcu kafilemiz ertesi sabah dinlenmiş ve umut dolu uyandı; Dorothy nehir kıyısındaki ağaçlardan topladığı şeftali ve erikle bir prenses gibi kahvaltı etti. Arkalarında, pek çok güçlükle karşılaşmış olsalar da sağ salim geçtikleri karanlık orman vardı; önlerinde ise onları Zümrüt Şehir'e çağırıyor gibi görünen güzel, güneşli bir ülke uzanıyordu.

Gerçi geniş nehir şimdi onları bu güzel diyardan ayırıyordu. Ama sal neredeyse bitmişti; Teneke Oduncu birkaç kütük daha kesip onları tahta çivilerle birbirine tutturduktan sonra yola çıkmaya hazırdılar. Dorothy salın ortasına oturup Toto'yu kucağına aldı. Korkak Aslan sala bastığında sal fena halde yana yattı, çünkü Aslan iri ve ağırdı; ama Korkuluk ile Teneke Oduncu dengelemek için öbür uca geçtiler, salı suda ilerletmek için de ellerinde uzun sırıklar vardı.

İlk başta epey iyi ilerlediler, ama nehrin ortasına vardıklarında hızlı akıntı salı aşağıya, sarı tuğlalı yoldan gittikçe uzağa sürükledi. Su da öyle derinleşti ki uzun sırıklar dibe değmez oldu.

"Bu kötü," dedi Teneke Oduncu, "çünkü karaya çıkamazsak Batı'nın Kötü Cadısı'nın ülkesine sürükleneceğiz; o da bizi büyüleyip kölesi yapar."

"O zaman ben de beyin alamam," dedi Korkuluk.

"Ben de cesaret alamam," dedi Korkak Aslan.

"Ben de kalp alamam," dedi Teneke Oduncu.

"Ben de Kansas'a asla dönemem," dedi Dorothy.

"Elimizden gelirse mutlaka Zümrüt Şehir'e varmalıyız," diye devam etti Korkuluk ve uzun sırığına öyle sert yüklendi ki sırık nehrin dibindeki çamura saplanıp kaldı. Sonra, daha onu çekip çıkaramadan ya da bırakamadan sal akıntıya kapıldı ve zavallı Korkuluk nehrin ortasında sırığa tutunmuş halde kaldı.

"Hoşça kalın!" diye seslendi arkalarından; onu bırakmak zorunda kaldıkları için çok üzüldüler. Hatta Teneke Oduncu ağlamaya başladı, ama neyse ki paslanabileceğini hatırladı ve gözyaşlarını Dorothy'nin önlüğüyle kuruladı.

Bu elbette Korkuluk için kötü bir şeydi.

"Şimdi Dorothy'yle ilk karşılaştığım zamankinden de kötü durumdayım," diye düşündü. "O zaman mısır tarlasında bir direğe saplıydım, en azından kargaları korkutuyormuş gibi yapabiliyordum. Ama nehrin ortasında bir sırığa saplanmış bir Korkuluğun kesinlikle hiçbir işe yaramadığı ortada. Korkarım sonunda hiç beynim olmayacak!"

Sal akıntıyla aşağı süzüldü ve zavallı Korkuluk çok geride kaldı. Sonra Aslan şöyle dedi:

"Bizi kurtarmak için bir şey yapılmalı. Siz kuyruğumun ucuna sımsıkı tutunursanız, sanırım kıyıya kadar yüzüp salı peşimden çekebilirim."

Böylece suya atladı; Teneke Oduncu da kuyruğuna sıkıca yapıştı. Sonra Aslan var gücüyle kıyıya doğru yüzmeye başladı. Bu kadar iri olmasına rağmen zor bir işti; ama derken akıntının dışına çekildiler, sonra da Dorothy Teneke Oduncu'nun uzun sırığını alıp salı karaya itmeye yardım etti.

Sonunda kıyıya varıp güzel yeşil çimenlere ayak bastıklarında hepsi yorgunluktan bitmişti; akıntının onları Zümrüt Şehir'e giden sarı tuğlalı yolun çok ötesine sürüklediğini de biliyorlardı.

"Şimdi ne yapacağız?" diye sordu Teneke Oduncu; Aslan ise güneş onu kurutsun diye çimenlere uzanmıştı.

"Bir şekilde yola geri dönmeliyiz," dedi Dorothy.

"En iyisi, yeniden yola varana kadar nehir kıyısı boyunca yürümek," dedi Aslan.

Böylece dinlendikten sonra Dorothy sepetini aldı ve nehrin onları uzaklaştırdığı yola doğru çimenli kıyı boyunca yürümeye başladılar. Bol bol çiçeği, meyve ağacı ve içlerini ısıtan güneşiyle güzel bir ülkeydi burası; zavallı Korkuluk için bu kadar üzülmeselerdi çok mutlu olabilirlerdi.

Olabildiğince hızlı yürüdüler; Dorothy yalnızca bir kez güzel bir çiçek koparmak için durdu. Bir süre sonra Teneke Oduncu, "Bakın!" diye bağırdı.

Hepsi nehre baktılar ve suyun ortasında sırığına tünemiş, çok yalnız ve hüzünlü görünen Korkuluğu gördüler.

"Onu kurtarmak için ne yapabiliriz?" diye sordu Dorothy.

Aslan da Oduncu da başlarını salladılar, çünkü bilmiyorlardı. Böylece kıyıya oturup özlemle Korkuluğa bakakaldılar; derken bir Leylek uçarak geçti, onları görünce dinlenmek için suyun kenarına kondu.

"Kimsiniz, nereye gidiyorsunuz?" diye sordu Leylek.

"Ben Dorothy'yim," diye cevap verdi kız, "bunlar da arkadaşlarım Teneke Oduncu ile Korkak Aslan; Zümrüt Şehir'e gidiyoruz."

"Yol burası değil ama," dedi Leylek, uzun boynunu kıvırıp bu tuhaf kafileye dikkatle bakarak.

"Biliyorum," diye karşılık verdi Dorothy, "ama Korkuluğu kaybettik, onu nasıl geri alacağımızı düşünüyoruz."

"Nerede o?" diye sordu Leylek.

"Şurada, nehrin içinde," diye cevap verdi küçük kız.

"Bu kadar iri ve ağır olmasaydı senin için onu getirirdim," dedi Leylek.

"Hiç de ağır değil," dedi Dorothy hevesle, "çünkü içi samanla dolu; onu bize geri getirirsen sana ne kadar teşekkür etsek az."

"Peki, deneyeyim," dedi Leylek, "ama taşıyamayacağım kadar ağır olduğunu görürsem onu yine nehre bırakmak zorunda kalırım."

Böylece büyük kuş havalanıp suyun üstünden Korkuluğun sırığına tünediği yere kadar uçtu. Sonra kocaman pençeleriyle Korkuluğu kolundan kavradı, onu havaya kaldırıp Dorothy'nin, Aslan'ın, Teneke Oduncu'nun ve Toto'nun oturduğu kıyıya geri getirdi.

Korkuluk kendini yeniden arkadaşlarının arasında bulunca öyle mutlu oldu ki hepsine, Aslan'a ve Toto'ya bile sarıldı; yürürken de öyle neşeliydi ki her adımda "Tra-la-la-lam!" diye şarkı söyledi.

"Sonsuza kadar nehirde kalmak zorunda kalacağımdan korkmuştum," dedi, "ama iyi kalpli Leylek beni kurtardı; bir gün beynim olursa Leylek'i yeniden bulup bu iyiliğine bir iyilikle karşılık vereceğim."

"Önemli değil," dedi yanlarında uçmakta olan Leylek. "Başı dertte olan herkese yardım etmeyi hep severim. Ama şimdi gitmeliyim, çünkü yavrularım yuvada beni bekliyor. Umarım Zümrüt Şehir'i bulursunuz ve Oz size yardım eder."

"Teşekkür ederiz," diye cevap verdi Dorothy; iyi kalpli Leylek havalandı ve çok geçmeden gözden kayboldu.

Rengârenk kuşların ötüşünü dinleyerek ve artık yeri bir halı gibi kaplayacak kadar sıklaşan güzel çiçeklere bakarak yürüdüler. Kocaman sarı, beyaz, mavi ve mor çiçeklerin yanı sıra, renkleri öyle parlak ki neredeyse Dorothy'nin gözlerini kamaştıran büyük kıpkırmızı gelincik kümeleri vardı.

"Ne güzeller, değil mi?" diye sordu kız, parlak çiçeklerin baharlı kokusunu içine çekerken.

"Herhalde öyledir," diye cevap verdi Korkuluk. "Beynim olunca onları muhtemelen daha çok severim."

"Bir kalbim olsaydı onlara bayılırdım," diye ekledi Teneke Oduncu.

"Ben çiçekleri hep sevmişimdir," dedi Aslan. "O kadar çaresiz ve narin görünüyorlar ki. Ama ormanda bunlar kadar parlak olanı yok."

Artık iri, kıpkırmızı gelinciklere gitgide daha çok, öteki çiçeklere ise gitgide daha az rastlıyorlardı; çok geçmeden kendilerini uçsuz bucaksız bir gelincik çayırının ortasında buldular. Bilindiği gibi, bu çiçeklerden pek çoğu bir aradaysa kokuları öyle güçlüdür ki onu soluyan herkes uykuya dalar; uyuyan kişi çiçeklerin kokusundan uzaklaştırılmazsa sonsuza kadar uyur da uyur. Ama Dorothy bunu bilmiyordu, her yanı saran parlak kırmızı çiçeklerden kaçamazdı da; bu yüzden az sonra gözleri ağırlaştı ve dinlenip uyumak için oturması gerektiğini hissetti.

Ama Teneke Oduncu buna izin vermedi.

"Acele edip hava kararmadan sarı tuğlalı yola dönmeliyiz," dedi; Korkuluk da ona katıldı. Böylece Dorothy artık ayakta duramayacak hale gelene kadar yürümeye devam ettiler. Kızın gözleri elinde olmadan kapandı, nerede olduğunu unuttu ve gelinciklerin arasına düşüp derin bir uykuya daldı.

"Ne yapacağız?" diye sordu Teneke Oduncu.

"Onu burada bırakırsak ölür," dedi Aslan. "Çiçeklerin kokusu hepimizi öldürüyor. Ben kendim gözlerimi zor açık tutuyorum, köpek de çoktan uyudu."

Doğruydu; Toto da küçük sahibinin yanına yığılmıştı. Ama Korkuluk ile Teneke Oduncu etten yapılmadıkları için çiçeklerin kokusundan etkilenmiyorlardı.

"Hızlı koş," dedi Korkuluk Aslan'a, "ve bu ölümcül çiçek tarlasından bir an önce çık. Küçük kızı biz yanımızda getiririz, ama sen uyursan taşınamayacak kadar irisin."

Böylece Aslan kendini toparladı ve olabildiğince hızlı ileri atıldı. Bir anda gözden kayboldu.

"Ellerimizle bir sandalye yapıp onu taşıyalım," dedi Korkuluk. Böylece Toto'yu kaldırıp Dorothy'nin kucağına koydular, sonra ellerini oturak, kollarını da kolçak yaparak bir sandalye kurdular ve uyuyan kızı aralarında çiçeklerin arasından taşıdılar.

Yürüdüler de yürüdüler; etraflarını saran o büyük ölümcül çiçek halısı hiç bitmeyecekmiş gibi görünüyordu. Nehrin kıvrımını izlediler ve sonunda gelinciklerin arasında mışıl mışıl uyuyan arkadaşları Aslan'a rastladılar. Çiçekler o koca hayvan için fazla güçlü gelmiş, sonunda pes etmiş ve gelincik tarlasının bittiği yere, önlerinde tatlı otların güzel yeşil çayırlar halinde uzandığı yere çok az bir mesafe kala yığılıp kalmıştı.

"Onun için yapabileceğimiz bir şey yok," dedi Teneke Oduncu üzgün üzgün, "çünkü kaldıramayacağımız kadar ağır. Onu burada sonsuza kadar uyusun diye bırakmalıyız; belki rüyasında sonunda cesareti bulduğunu görür."

"Çok üzgünüm," dedi Korkuluk. "Aslan bu kadar korkak biri için çok iyi bir yol arkadaşıydı. Ama devam edelim."

Uyuyan kızı nehrin kenarında, gelincik tarlasından çiçeklerin zehrini daha fazla solumasını önleyecek kadar uzak, güzel bir yere taşıdılar; onu orada yumuşak çimenlerin üstüne usulca yatırdılar ve serin meltemin onu uyandırmasını beklediler.$kitap$, 799) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 8, $kitap$IX. Tarla Farelerinin Kraliçesi$kitap$, $kitap$"Artık sarı tuğlalı yoldan uzakta olamayız," dedi Korkuluk, kızın yanında dururken, "çünkü nehrin bizi sürüklediği mesafenin neredeyse tamamını geri yürüdük."

Teneke Oduncu cevap vermek üzereydi ki alçak bir hırlama duydu; başını çevirdiğinde (başı menteşelerinin üstünde harika dönüyordu) çimenlerin üstünden sıçraya sıçraya onlara doğru gelen tuhaf bir hayvan gördü. Gerçekten de kocaman, sarı bir Yaban Kedisiydi; Oduncu bir şeyi kovalıyor olması gerektiğini düşündü, çünkü kulakları başına yapışmış, ağzı ardına kadar açılmış, iki sıra çirkin dişini gösteriyordu; kırmızı gözleri de ateş topları gibi parlıyordu. Hayvan yaklaştıkça Teneke Oduncu onun önünde küçük, gri bir tarla faresinin koştuğunu gördü; kalbi olmasa da Yaban Kedisi'nin böyle sevimli, zararsız bir yaratığı öldürmeye çalışmasının yanlış olduğunu biliyordu.

Bu yüzden Oduncu baltasını kaldırdı ve Yaban Kedisi yanından geçerken ona çabuk bir darbe indirdi; darbe hayvanın başını gövdesinden tertemiz ayırdı, kedi iki parça halinde ayaklarının dibine yuvarlandı.

Düşmanından kurtulan tarla faresi olduğu yerde durdu; sonra ağır ağır Oduncuya yaklaşıp ince, cırlak bir sesle şöyle dedi:

"Ah, teşekkür ederim! Hayatımı kurtardığın için sana ne kadar teşekkür etsem az."

"Lafını bile etme, rica ederim," diye cevap verdi Oduncu. "Biliyorsun, kalbim yok; bu yüzden bir dosta ihtiyacı olabilecek herkese, bu bir fare bile olsa, yardım etmeye özen gösteririm."

"Bir fare bile mi!" diye bağırdı küçük hayvan öfkeyle. "Ben bir Kraliçeyim, bütün Tarla Farelerinin Kraliçesi!"

"Öyle mi, affedersiniz," dedi Oduncu, eğilip selam vererek.

"Demek ki hayatımı kurtarmakla hem büyük hem de cesur bir iş yaptın," diye ekledi Kraliçe.

Tam o sırada birkaç farenin minik bacaklarının elverdiği kadar hızla koşarak geldikleri görüldü; Kraliçelerini görünce şöyle bağırdılar:

"Ah, Majesteleri, öldürüleceğinizi sandık! Koca Yaban Kedisi'nden nasıl kurtulabildiniz?" Hepsi küçük Kraliçe'nin önünde öyle eğildiler ki neredeyse başlarının üstünde duracaklardı.

"Bu komik teneke adam," diye cevap verdi Kraliçe, "Yaban Kedisi'ni öldürdü ve hayatımı kurtardı. Bu yüzden bundan böyle hepiniz ona hizmet edecek, en küçük isteğine bile uyacaksınız."

"Uyacağız!" diye bağırdı bütün fareler, tiz bir koro halinde. Sonra dört bir yana kaçıştılar, çünkü Toto uykusundan uyanmıştı; etrafında bunca fare görünce sevinçle bir kez havlayıp tam grubun ortasına atladı. Toto Kansas'ta yaşarken fare kovalamayı hep severdi ve bunda bir kötülük görmüyordu.

Ama Teneke Oduncu köpeği kucağına alıp sıkıca tuttu ve farelere seslendi: "Geri gelin! Geri gelin! Toto size zarar vermeyecek."

Bunun üzerine Fareler Kraliçesi bir ot kümesinin altından başını uzattı ve ürkek bir sesle sordu: "Bizi ısırmayacağından emin misin?"

"İzin vermem," dedi Oduncu, "o yüzden korkmayın."

Fareler birer birer sürünerek geri geldiler; Toto bir daha havlamadı, gerçi Oduncunun kollarından kurtulmaya çalışıyordu, onun tenekeden yapıldığını çok iyi bilmese onu ısıracaktı da. Sonunda farelerin en irilerinden biri konuştu.

"Kraliçemizin hayatını kurtardığın için," diye sordu, "sana karşılık olarak yapabileceğimiz bir şey var mı?"

"Bildiğim bir şey yok," diye cevap verdi Oduncu; ama düşünmeye çalışan ama kafası samanla dolu olduğu için düşünemeyen Korkuluk hemen, "Ah, evet, var; gelincik tarlasında uyuyan arkadaşımız Korkak Aslan'ı kurtarabilirsiniz," dedi.

"Bir Aslan mı!" diye bağırdı küçük Kraliçe. "Yahu, o hepimizi yer bitirir."

"Yok, yok," diye kestirip attı Korkuluk, "bu Aslan bir korkak."

"Gerçekten mi?" diye sordu Fare.

"Kendisi öyle söylüyor," diye cevap verdi Korkuluk, "hem bizim dostumuz olan hiç kimseye asla zarar vermez. Onu kurtarmamıza yardım ederseniz, size söz veriyorum, hepinize iyi davranacak."

"Pekâlâ," dedi Kraliçe, "sana güveniyoruz. Ama ne yapmamız gerekiyor?"

"Sana Kraliçe diyen ve sana itaat etmeye hazır olan bu farelerden çok var mı?"

"Ah, evet; binlerce var," diye cevap verdi Kraliçe.

"O halde hepsine bir an önce buraya gelmelerini söyle, her biri de yanında uzun bir ip getirsin."

Kraliçe yanındaki farelere döndü ve hemen gidip bütün halkını getirmelerini söyledi. Fareler emri duyar duymaz olabildiğince hızla dört bir yana koştular.

"Şimdi," dedi Korkuluk Teneke Oduncu'ya, "sen şu nehir kıyısındaki ağaçlara gidip Aslan'ı taşıyacak bir araba yapmalısın."

Böylece Oduncu hemen ağaçlara gidip işe koyuldu; çok geçmeden yapraklarını ve ince dallarını kesip temizlediği ağaç kollarından bir araba yaptı. Onu tahta çivilerle birbirine tutturdu, dört tekerleğini de kalın bir ağaç gövdesinden kestiği kısa parçalardan yaptı. Öyle hızlı ve öyle iyi çalıştı ki fareler gelmeye başladığında araba onlar için hazırdı.

Dört bir yandan geldiler, binlerce fare: iri fareler, küçük fareler, orta boy fareler; her biri ağzında bir parça ip getirmişti. Dorothy'nin uzun uykusundan uyanıp gözlerini açması da aşağı yukarı bu sıraya denk geldi. Kendini çimenlerin üstünde yatarken, etrafında binlerce farenin durup ona çekinerek baktığını görünce çok şaşırdı. Ama Korkuluk ona her şeyi anlattı, sonra o ağırbaşlı küçük fareye dönerek şöyle dedi:

"İzin verin de size Majesteleri Kraliçe'yi takdim edeyim."

Dorothy ciddiyetle başını salladı, Kraliçe de reverans yaptı; bundan sonra küçük kızla epey dost oldular.

Korkuluk ile Oduncu şimdi farelerin getirdiği ipleri kullanarak onları arabaya bağlamaya başladılar. Her ipin bir ucu bir farenin boynuna, öbür ucu arabaya bağlandı. Araba elbette onu çekecek farelerin her birinden bin kat büyüktü; ama bütün fareler koşulunca onu oldukça kolay çekebildiler. Korkuluk ile Teneke Oduncu bile üstüne oturabildiler ve tuhaf küçük atları onları Aslan'ın uyuduğu yere hızla götürdü.

Aslan ağır olduğu için büyük bir zahmetle de olsa onu arabaya yüklemeyi başardılar. Sonra Kraliçe aceleyle halkına yola çıkma emrini verdi, çünkü fareler gelinciklerin arasında fazla kalırlarsa onların da uyuyakalmasından korkuyordu.

İlk başta minik yaratıklar, çok sayıda olmalarına rağmen ağır yüklü arabayı zar zor kıpırdatabildiler; ama Oduncu ile Korkuluk ikisi birden arkadan ittiler ve daha iyi ilerlediler. Çok geçmeden Aslan'ı gelincik tarlasından çıkarıp yeşil çayırlara getirdiler; burada çiçeklerin zehirli kokusu yerine yeniden tatlı, temiz havayı soluyabilecekti.

Dorothy onları karşılamaya geldi ve arkadaşını ölümden kurtardıkları için küçük farelere candan teşekkür etti. Koca Aslan'ı o kadar sevmişti ki kurtarıldığına çok sevindi.

Sonra fareler arabadan çözüldüler ve çimenlerin arasından seke seke evlerine gittiler. En son ayrılan Fareler Kraliçesi oldu.

"Bize bir gün yine ihtiyacınız olursa," dedi, "tarlaya çıkıp seslenin; sizi duyar ve yardımınıza geliriz. Hoşça kalın!"

"Hoşça kal!" diye cevap verdiler hep birlikte; Kraliçe koşarak uzaklaştı, Dorothy de peşinden koşup onu korkutmasın diye Toto'yu sımsıkı tuttu.

Bundan sonra Aslan uyanana kadar yanında oturdular; Korkuluk yakındaki bir ağaçtan Dorothy'ye biraz meyve getirdi, kız da öğle yemeği olarak onları yedi.$kitap$, 608) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 9, $kitap$X. Kapı Bekçisi$kitap$, $kitap$Korkak Aslan'ın uyanması epey zaman aldı, çünkü gelinciklerin arasında uzun süre yatıp onların ölümcül kokusunu solumuştu; ama sonunda gözlerini açıp arabadan yuvarlandığında hâlâ hayatta olduğunu görünce çok sevindi.

"Olabildiğince hızlı koştum," dedi, oturup esneyerek, "ama çiçekler benim için fazla güçlüydü. Beni oradan nasıl çıkardınız?"

Bunun üzerine ona tarla farelerini ve onların onu cömertçe ölümden nasıl kurtardığını anlattılar; Korkak Aslan güldü ve şöyle dedi:

"Kendimi hep çok iri ve korkunç sanmışımdır; oysa çiçekler gibi küçücük şeyler az kalsın beni öldürüyordu, fareler gibi minik hayvanlar da hayatımı kurtardı. Ne tuhaf, değil mi? Ama arkadaşlar, şimdi ne yapacağız?"

"Sarı tuğlalı yolu yeniden bulana kadar yolculuğa devam etmeliyiz," dedi Dorothy, "sonra da Zümrüt Şehir'e doğru yürümeyi sürdürürüz."

Böylece Aslan tamamen dinlenip kendine gelince hep birlikte yola koyuldular; yumuşak, taze çimenlerin üstünde yürümek çok hoşlarına gitti. Çok geçmeden sarı tuğlalı yola ulaştılar ve yeniden Büyük Oz'un oturduğu Zümrüt Şehir'e doğru döndüler.

Yol artık düzgün ve iyi döşenmişti, çevredeki ülke de güzeldi; yolcular ormanı ve onun kasvetli gölgelerinde karşılaştıkları pek çok tehlikeyi çok geride bıraktıkları için seviniyorlardı. Yol kenarında yeniden çitler görebiliyorlardı; ama bunlar yeşile boyanmıştı, belli ki bir çiftçinin oturduğu küçük bir eve geldiklerinde o da yeşile boyanmıştı. Öğleden sonra bu evlerden birkaçının önünden geçtiler; insanlar bazen kapılarına çıkıp sanki bir şeyler sormak istiyormuş gibi onlara bakıyordu; ama çok korktukları koca Aslan yüzünden kimse yanlarına gelmiyor, onlarla konuşmuyordu. İnsanların hepsi güzel bir zümrüt yeşili renginde giysiler giymişti ve Mançkinlerinkine benzeyen sivri şapkalar takıyorlardı.

"Burası Oz Ülkesi olmalı," dedi Dorothy, "Zümrüt Şehir'e kesinlikle yaklaşıyoruz."

"Evet," diye cevap verdi Korkuluk. "Burada her şey yeşil, oysa Mançkinlerin ülkesinde en sevilen renk maviydi. Ama buradakiler Mançkinler kadar dost canlısı görünmüyor; korkarım geceyi geçirecek bir yer bulamayacağız."

"Meyveden başka bir şeyler yemek isterdim," dedi kız, "Toto'nun da açlıktan ölmek üzere olduğundan eminim. Bir sonraki evde durup insanlarla konuşalım."

Böylece büyükçe bir çiftlik evine geldiklerinde Dorothy cesurca kapıya yürüdü ve kapıyı çaldı.

Bir kadın kapıyı ancak dışarıyı görebileceği kadar araladı ve, "Ne istiyorsun, çocuğum, o koca Aslan neden seninle?" dedi.

"İzin verirseniz geceyi sizin yanınızda geçirmek istiyoruz," diye cevap verdi Dorothy, "Aslan da benim dostum ve yol arkadaşım; dünyalar verseler size zarar vermez."

"Evcil mi?" diye sordu kadın, kapıyı biraz daha açarak.

"Ah, evet," dedi kız, "üstelik çok da korkak. Sizin ondan korktuğunuzdan çok o sizden korkar."

"Peki," dedi kadın, bunu bir süre düşünüp Aslan'a bir kez daha göz attıktan sonra, "durum buysa içeri girebilirsiniz; size biraz akşam yemeği ve yatacak bir yer veririm."

Böylece hepsi eve girdiler; evde kadının yanı sıra iki çocuk ve bir adam vardı. Adam bacağını incitmişti ve bir köşedeki sedirde yatıyordu. Böyle tuhaf bir topluluğu görünce çok şaşırmış göründüler; kadın sofrayı kurmakla meşgulken adam sordu:

"Hepiniz nereye gidiyorsunuz?"

"Zümrüt Şehir'e," dedi Dorothy, "Büyük Oz'u görmeye."

"Yok canım!" diye haykırdı adam. "Oz'un sizi kabul edeceğinden emin misiniz?"

"Neden etmesin?" diye karşılık verdi kız.

"Yahu, söylendiğine göre o hiç kimseyi huzuruna kabul etmezmiş. Ben Zümrüt Şehir'e pek çok kez gittim; güzel ve harika bir yerdir; ama Büyük Oz'u görmeme hiç izin verilmedi, onu görmüş yaşayan tek bir kişi de tanımıyorum."

"Hiç dışarı çıkmaz mı?" diye sordu Korkuluk.

"Asla. Günlerce sarayının büyük Taht Odası'nda oturur; ona hizmet edenler bile onu yüz yüze görmez."

"Neye benziyor?" diye sordu kız.

"Bunu söylemek zor," dedi adam düşünceli düşünceli. "Görüyorsunuz ya, Oz Büyük bir Büyücüdür ve istediği her kılığa girebilir. Bu yüzden kimine göre bir kuşa benzer; kimine göre bir file; kimine göre de bir kediye. Başkalarına güzel bir peri, bir cüce ya da hoşuna giden başka herhangi bir kılıkta görünür. Ama kendi kılığındayken gerçek Oz'un kim olduğunu yaşayan hiç kimse söyleyemez."

"Bu çok tuhaf," dedi Dorothy, "ama onu bir şekilde görmeye çalışmalıyız, yoksa bu yolculuğu boşuna yapmış olacağız."

"O korkunç Oz'u neden görmek istiyorsunuz?" diye sordu adam.

"Bana biraz beyin vermesini istiyorum," dedi Korkuluk hevesle.

"Ah, Oz bunu kolayca yapabilir," diye kestirip attı adam. "İhtiyacından fazla beyni var."

"Ben de bana bir kalp vermesini istiyorum," dedi Teneke Oduncu.

"Bu onu hiç zorlamaz," diye devam etti adam, "çünkü Oz'un her boyda ve biçimde kalplerden oluşan büyük bir koleksiyonu var."

"Ben de bana cesaret vermesini istiyorum," dedi Korkak Aslan.

"Oz Taht Odası'nda büyük bir kazan dolusu cesaret saklar," dedi adam, "taşmasın diye de üstünü altın bir tabakla örtmüştür. Sana biraz vermekten memnun olur."

"Ben de beni Kansas'a geri göndermesini istiyorum," dedi Dorothy.

"Kansas nerede?" diye sordu adam şaşkınlıkla.

"Bilmiyorum," diye cevap verdi Dorothy hüzünle, "ama orası benim evim ve bir yerde olduğundan eminim."

"Muhtemelen öyledir. Eh, Oz her şeyi yapabilir; sanırım senin için Kansas'ı da bulur. Ama önce onu görmeyi başarmalısın, bu da zor bir iş olacak; çünkü Büyük Büyücü kimseyi görmekten hoşlanmaz ve genellikle bildiğini okur. Peki sen ne istiyorsun?" diye devam etti, Toto'ya dönerek. Toto yalnızca kuyruğunu salladı, çünkü tuhaftır, konuşamıyordu.

Kadın şimdi onlara yemeğin hazır olduğunu seslendi; masanın etrafında toplandılar. Dorothy nefis bir yulaf lapası, bir tabak çırpılmış yumurta ve bir tabak güzel beyaz ekmek yedi; yemeğinin tadını çıkardı. Aslan lapadan biraz yedi ama beğenmedi; yulaftan yapıldığını, yulafın da aslanların değil atların yiyeceği olduğunu söyledi. Korkuluk ile Teneke Oduncu hiçbir şey yemediler. Toto her şeyden biraz yedi ve yeniden güzel bir akşam yemeğine kavuştuğu için sevindi.

Kadın şimdi Dorothy'ye uyuması için bir yatak verdi; Toto onun yanına uzandı, Aslan da rahatsız edilmesin diye odasının kapısında nöbet tuttu. Korkuluk ile Teneke Oduncu bir köşede ayakta durup bütün gece sessizce beklediler, çünkü elbette uyuyamazlardı.

Ertesi sabah güneş doğar doğmaz yola koyuldular ve çok geçmeden hemen önlerinde, gökyüzünde güzel, yeşil bir parıltı gördüler.

"Orası Zümrüt Şehir olmalı," dedi Dorothy.

Yürüdükçe yeşil parıltı gittikçe parlaklaştı; sonunda yolculuklarının sonuna yaklaşıyormuş gibi görünüyordu. Yine de şehri çevreleyen büyük surlara vardıklarında öğleden sonra olmuştu. Surlar yüksek, kalın ve parlak yeşil renkteydi.

Önlerinde, sarı tuğlalı yolun bittiği yerde, baştan aşağı zümrütlerle bezenmiş büyük bir kapı vardı; zümrütler güneşte öyle parıldıyordu ki Korkuluğun boyalı gözleri bile parıltılarından kamaştı.

Kapının yanında bir zil vardı; Dorothy düğmeye bastı ve içeride gümüşsü bir çınlama duydu. Sonra büyük kapı ağır ağır açıldı; hepsi içeri geçtiler ve kendilerini duvarları sayısız zümrütle ışıldayan, yüksek kemerli bir odada buldular.

Önlerinde aşağı yukarı Mançkinler boyunda küçük bir adam duruyordu. Tepeden tırnağa yeşiller giymişti, hatta teni bile yeşilimsi bir renkteydi. Yanında büyük, yeşil bir sandık vardı.

Dorothy'yi ve arkadaşlarını görünce adam sordu: "Zümrüt Şehir'de ne istiyorsunuz?"

"Buraya Büyük Oz'u görmeye geldik," dedi Dorothy.

Adam bu cevaba öyle şaşırdı ki düşünmek için oturdu.

"Biri benden Oz'u görmek istediğini söyleyeli yıllar oldu," dedi, şaşkınlıkla başını sallayarak. "O güçlü ve korkunçtur; Büyük Büyücü'nün bilgece düşüncelerini boş ya da aptalca bir iş için bölmeye gelirseniz öfkelenip hepinizi bir anda yok edebilir."

"Ama aptalca bir iş değil, boş bir iş de değil," diye cevap verdi Korkuluk, "önemli. Hem bize Oz'un iyi bir büyücü olduğu söylendi."

"Öyledir," dedi yeşil adam, "Zümrüt Şehir'i de akıllıca ve iyi yönetir. Ama dürüst olmayanlara ya da ona meraktan yaklaşanlara karşı son derece korkunçtur; pek az kişi yüzünü görmek istemeye cesaret etmiştir. Ben Kapıların Bekçisiyim; Büyük Oz'u görmek istediğinize göre sizi sarayına götürmeliyim. Ama önce gözlükleri takmalısınız."

"Neden?" diye sordu Dorothy.

"Çünkü gözlük takmazsanız Zümrüt Şehir'in parlaklığı ve görkemi gözlerinizi kör eder. Şehirde yaşayanlar bile gece gündüz gözlük takmak zorundadır. Hepsi kilitlidir, çünkü şehir ilk kurulduğunda Oz böyle emretti; onları açacak tek anahtar da bende."

Büyük sandığı açtı; Dorothy sandığın her boyda ve biçimde gözlükle dolu olduğunu gördü. Hepsinin camları yeşildi. Kapıların Bekçisi Dorothy'ye tam olacak bir gözlük bulup gözlerine taktı. Gözlüğe, başının arkasından dolanan iki altın şerit bağlıydı; şeritler orada, Kapıların Bekçisi'nin boynunda taşıdığı bir zincirin ucundaki küçük bir anahtarla birbirine kilitlendi. Gözlükler takılınca Dorothy istese de onları çıkaramazdı, ama elbette Zümrüt Şehir'in parıltısıyla kör olmak istemiyordu, bu yüzden hiçbir şey söylemedi.

Sonra yeşil adam Korkuluğa, Teneke Oduncu'ya, Aslan'a, hatta küçük Toto'ya bile gözlük taktı; hepsi anahtarla sımsıkı kilitlendi.

Sonra Kapıların Bekçisi kendi gözlüklerini taktı ve onları saraya götürmeye hazır olduğunu söyledi. Duvardaki bir askıdan büyük, altın bir anahtar alıp başka bir kapıyı açtı; hepsi onun peşinden kapıdan geçip Zümrüt Şehir'in sokaklarına çıktılar.$kitap$, 814) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 10, $kitap$XI. Harika Oz Şehri$kitap$, $kitap$Gözleri yeşil gözlüklerle korunmasına rağmen Dorothy ile arkadaşlarının gözleri ilk başta bu harika şehrin parlaklığından kamaştı. Sokakların iki yanı, hepsi yeşil mermerden yapılmış, her yeri ışıl ışıl zümrütlerle bezenmiş güzel evlerle doluydu. Aynı yeşil mermerden bir kaldırımda yürüyorlardı; taşların birleştiği yerlerde, sık sık dizilmiş, güneşin parlaklığında ışıldayan zümrüt sıraları vardı. Pencere camları yeşil camdandı; şehrin üstündeki gökyüzünün bile yeşil bir tonu vardı, güneşin ışınları da yeşildi.

Ortalıkta pek çok insan, kadınlar, erkekler ve çocuklar dolaşıyordu; hepsi yeşil giysiler giymişti ve tenleri yeşilimtıraktı. Dorothy'ye ve onun tuhaf karışımlı kafilesine hayretle baktılar; çocuklar Aslan'ı görünce kaçıp annelerinin arkasına saklandılar, ama kimse onlarla konuşmadı. Sokakta pek çok dükkân vardı; Dorothy içlerindeki her şeyin yeşil olduğunu gördü. Yeşil şekerlemeler ve yeşil patlamış mısırın yanı sıra yeşil ayakkabılar, yeşil şapkalar ve her türden yeşil giysi satılıyordu. Bir yerde bir adam yeşil limonata satıyordu; çocuklar limonata aldığında Dorothy parasını yeşil kuruşlarla ödediklerini gördü.

Görünüşe bakılırsa ne at vardı ne de başka bir hayvan; insanlar eşyaları önlerinde ittikleri küçük yeşil el arabalarıyla taşıyorlardı. Herkes mutlu, halinden memnun ve varlıklı görünüyordu.

Kapıların Bekçisi onları sokaklardan geçirip şehrin tam ortasındaki büyük bir binaya götürdü; burası Büyük Büyücü Oz'un sarayıydı. Kapının önünde yeşil üniforma giymiş, uzun yeşil bir sakalı olan bir asker duruyordu.

"Bunlar yabancılar," dedi Kapıların Bekçisi ona, "Büyük Oz'u görmek istiyorlar."

"İçeri buyurun," diye cevap verdi asker, "mesajınızı ona ileteyim."

Böylece saray kapılarından geçtiler ve yeşil halısı, zümrütlerle süslü güzel yeşil mobilyaları olan büyük bir odaya alındılar. Asker bu odaya girmeden önce hepsine ayaklarını yeşil bir paspasa sildirdi; oturduklarında da kibarca şöyle dedi:

"Lütfen rahatınıza bakın, ben de Taht Odası'nın kapısına gidip Oz'a geldiğinizi söyleyeyim."

Asker dönene kadar uzun süre beklemek zorunda kaldılar. Sonunda geri geldiğinde Dorothy sordu:

"Oz'u gördünüz mü?"

"Yok, hayır," diye cevap verdi asker, "onu hiç görmedim. Ama perdesinin arkasında otururken onunla konuştum ve mesajınızı ilettim. İsterseniz sizi huzuruna kabul edeceğini söyledi; ama her biriniz onun huzuruna tek başına girmeli, günde de yalnızca birinizi kabul edecek. Bu yüzden sarayda birkaç gün kalmanız gerekeceğinden, yolculuktan sonra rahatça dinlenebileceğiniz odalara götürülmenizi sağlayacağım."

"Teşekkür ederim," diye cevap verdi kız, "Oz çok nazikmiş."

Asker şimdi yeşil bir düdük öttürdü; hemen güzel yeşil ipek bir elbise giymiş genç bir kız odaya girdi. Güzel yeşil saçları ve yeşil gözleri vardı; Dorothy'nin önünde eğilerek, "Beni izleyin, size odanızı göstereyim," dedi.

Böylece Dorothy Toto dışında bütün arkadaşlarıyla vedalaştı ve köpeği kucağına alıp yeşil kızın peşinden yedi koridordan geçti, üç kat merdiven çıktı; sonunda sarayın ön tarafında bir odaya vardılar. Dünyanın en şirin küçük odasıydı; yeşil ipek çarşaflı ve yeşil kadife örtülü, yumuşacık, rahat bir yatağı vardı. Odanın ortasında havaya yeşil parfüm fışkırtan minicik bir çeşme vardı; parfüm güzelce oyulmuş yeşil mermer bir havuza geri dökülüyordu. Pencerelerde güzel yeşil çiçekler duruyordu; bir rafta da sıra sıra küçük yeşil kitaplar vardı. Dorothy bu kitapları açmaya vakit bulduğunda, içlerinin onu güldüren tuhaf yeşil resimlerle dolu olduğunu gördü, öyle komiktiler.

Bir giysi dolabında ipekten, satenden ve kadifeden yapılmış birçok yeşil elbise vardı; hepsi Dorothy'ye tam oluyordu.

"Kendini tamamen evinde hisset," dedi yeşil kız, "bir şey istersen zili çal. Oz yarın sabah seni çağıracak."

Dorothy'yi yalnız bırakıp ötekilerin yanına döndü. Onları da odalara götürdü; her biri kendini sarayın çok hoş bir köşesinde ağırlanırken buldu. Elbette bu incelik Korkuluk için boşa gitti; çünkü odasında yalnız kalınca sabahı beklemek için kapının hemen içinde, bir noktada aptal aptal dikilip kaldı. Uzanmak onu dinlendirmezdi, gözlerini de kapayamazdı; bu yüzden sanki dünyanın en harika odalarından birinde değilmiş gibi, bütün gece odanın bir köşesinde ağını ören küçük bir örümceğe bakıp durdu. Teneke Oduncu etten yapıldığı günleri hatırladığı için alışkanlıkla yatağına uzandı; ama uyuyamadığından geceyi, iyi çalışır durumda kaldıklarından emin olmak için eklemlerini aşağı yukarı oynatarak geçirdi. Aslan ormanda kuru yapraklardan bir yatağı tercih ederdi; bir odaya kapatılmaktan hoşlanmadı; ama bunu dert etmeyecek kadar akıllıydı, bu yüzden yatağa atladı, bir kedi gibi kıvrıldı ve mırlayarak bir dakikada uykuya daldı.

Ertesi sabah, kahvaltıdan sonra, yeşil kız Dorothy'yi almaya geldi ve ona en güzel elbiselerden birini, yeşil işlemeli satenden bir elbiseyi giydirdi. Dorothy yeşil ipek bir önlük taktı, Toto'nun boynuna da yeşil bir kurdele bağladı ve Büyük Oz'un Taht Odası'na doğru yola çıktılar.

Önce, hepsi zengin kıyafetler giymiş pek çok saray hanımı ve beyinin bulunduğu büyük bir salona geldiler. Bu insanların birbirleriyle sohbet etmekten başka yapacak işleri yoktu, ama Oz'u görmelerine hiçbir zaman izin verilmediği halde her sabah Taht Odası'nın önüne gelip beklerlerdi. Dorothy içeri girince ona merakla baktılar; içlerinden biri fısıldadı:

"Korkunç Oz'un yüzüne gerçekten bakacak mısın?"

"Elbette," diye cevap verdi kız, "beni kabul ederse."

"Ah, seni kabul edecek," dedi mesajını Büyücü'ye götürmüş olan asker, "gerçi insanların onu görmek istemesinden hoşlanmaz. Hatta ilk başta öfkelendi ve seni geldiğin yere geri göndermemi söyledi. Sonra bana neye benzediğini sordu; gümüş ayakkabılarından söz edince çok ilgilendi. Sonunda ona alnındaki izi anlattım, o da seni huzuruna kabul etmeye karar verdi."

Tam o sırada bir zil çaldı ve yeşil kız Dorothy'ye, "İşaret bu. Taht Odası'na tek başına girmelisin," dedi.

Küçük bir kapıyı açtı; Dorothy cesurca içeri yürüdü ve kendini harika bir yerde buldu. Yüksek kemerli tavanı olan büyük, yuvarlak bir odaydı; duvarlar, tavan ve zemin sık sık dizilmiş iri zümrütlerle kaplıydı. Tavanın ortasında güneş kadar parlak büyük bir ışık vardı; zümrütleri harika bir şekilde ışıldatıyordu.

Ama Dorothy'nin en çok ilgisini çeken, odanın ortasında duran yeşil mermerden büyük tahttı. Sandalye biçimindeydi ve her şey gibi o da mücevherlerle ışıldıyordu. Sandalyenin ortasında, onu taşıyacak bir gövdesi ya da hiçbir kolu, bacağı olmayan kocaman bir Baş vardı. Bu başın hiç saçı yoktu ama gözleri, burnu ve ağzı vardı; en iri devin başından bile çok daha büyüktü.

Dorothy buna hayret ve korkuyla bakarken gözler ağır ağır döndü ve ona keskin, dimdik bakmaya başladı. Sonra ağız kıpırdadı ve Dorothy bir sesin şöyle dediğini duydu:

"Ben Büyük ve Korkunç Oz'um. Sen kimsin, neden beni arıyorsun?"

Koca Baş'tan çıkmasını beklediği kadar korkunç bir ses değildi; bu yüzden cesaretini toplayıp cevap verdi:

"Ben Küçük ve Uysal Dorothy'yim. Yardım istemeye geldim."

Gözler tam bir dakika boyunca ona düşünceli düşünceli baktı. Sonra ses şöyle dedi:

"Gümüş ayakkabıları nereden buldun?"

"Evim Doğu'nun Kötü Cadısı'nın üstüne düşüp onu öldürdüğünde ondan aldım," diye cevap verdi kız.

"Alnındaki izi nereden aldın?" diye devam etti ses.

"Kuzey'in İyi Cadısı benimle vedalaşıp beni size gönderirken beni oradan öptü," dedi kız.

Gözler yeniden ona keskin keskin baktı ve doğruyu söylediğini gördü. Sonra Oz sordu: "Benden ne yapmamı istiyorsun?"

"Beni Em Teyze'yle Henry Amca'nın olduğu Kansas'a geri gönderin," diye cevap verdi kız içtenlikle. "Bu kadar güzel olsa da ülkenizi sevmiyorum. Hem Em Teyze'nin bu kadar uzun süre ortalıkta olmadığım için korkunç endişelendiğinden eminim."

Gözler üç kez göz kırptı, sonra tavana ve yere döndü ve öyle tuhaf bir şekilde dört bir yana yuvarlandı ki odanın her köşesini görüyormuş gibiydi. Sonunda yeniden Dorothy'ye baktılar.

"Bunu senin için neden yapayım?" diye sordu Oz.

"Çünkü siz güçlüsünüz, ben zayıfım; çünkü siz Büyük bir Büyücüsünüz, ben ise yalnızca küçük bir kızım."

"Ama Doğu'nun Kötü Cadısı'nı öldürecek kadar güçlüydün," dedi Oz.

"O öylesine oldu," diye karşılık verdi Dorothy saflıkla, "elimde değildi."

"Peki," dedi Baş, "sana cevabımı vereyim. Karşılığında benim için bir şey yapmadıkça seni Kansas'a geri göndermemi beklemeye hakkın yok. Bu ülkede herkes aldığı her şeyin bedelini ödemek zorundadır. Seni evine geri göndermek için sihirli gücümü kullanmamı istiyorsan önce benim için bir şey yapmalısın. Bana yardım et, ben de sana yardım edeyim."

"Ne yapmam gerekiyor?" diye sordu kız.

"Batı'nın Kötü Cadısı'nı öldür," diye cevap verdi Oz.

"Ama yapamam!" diye haykırdı Dorothy, çok şaşırarak.

"Doğu'nun Cadısı'nı öldürdün ve güçlü bir büyü taşıyan gümüş ayakkabıları giyiyorsun. Bütün bu ülkede artık yalnızca bir Kötü Cadı kaldı; onun öldüğünü bana söyleyebildiğinde seni Kansas'a geri göndereceğim, ama ondan önce değil."

Küçük kız öyle hayal kırıklığına uğramıştı ki ağlamaya başladı; gözler yeniden göz kırptı ve sanki Büyük Oz, kız isterse ona yardım edebileceğini hissediyormuş gibi endişeyle ona baktı.

"Ben hiçbir şeyi isteyerek öldürmedim," diye hıçkırdı kız. "İstesem bile Kötü Cadı'yı nasıl öldürebilirim? Büyük ve Korkunç olan siz onu kendiniz öldüremiyorsanız, benim bunu yapmamı nasıl beklersiniz?"

"Bilmiyorum," dedi Baş, "ama cevabım bu; Kötü Cadı ölene kadar amcanı ve teyzeni bir daha göremeyeceksin. Unutma, Cadı Kötüdür, hem de müthiş Kötüdür; öldürülmesi gerekir. Şimdi git ve görevini yapana kadar beni görmek isteme."

Dorothy hüzünle Taht Odası'ndan çıktı ve Oz'un ona ne dediğini duymak için bekleyen Aslan'ın, Korkuluğun ve Teneke Oduncu'nun yanına döndü. "Benim için hiç umut yok," dedi üzgün üzgün, "çünkü Oz, Batı'nın Kötü Cadısı'nı öldürmeden beni evime göndermeyecek; bunu da asla yapamam."

Arkadaşları üzüldüler, ama ona yardım etmek için yapabilecekleri bir şey yoktu; Dorothy de kendi odasına gidip yatağa uzandı ve ağlaya ağlaya uyudu.

Ertesi sabah yeşil bıyıklı asker Korkuluğun yanına gelip şöyle dedi:

"Benimle gel, Oz seni çağırıyor."

Böylece Korkuluk onu izledi ve büyük Taht Odası'na alındı; orada zümrüt tahtta oturan çok güzel bir Hanım gördü. Yeşil ipek tül giymişti, dalgalı yeşil buklelerinin üstünde mücevherlerden bir taç vardı. Omuzlarından renkleri göz alıcı, en ufak bir esinti ulaşsa titreşecek kadar hafif kanatlar çıkıyordu.

Korkuluk bu güzel yaratığın önünde, içindeki samanın elverdiği kadar zarifçe eğilip selam verince, Hanım ona tatlılıkla baktı ve şöyle dedi:

"Ben Büyük ve Korkunç Oz'um. Sen kimsin, neden beni arıyorsun?"

Dorothy'nin ona anlattığı koca Baş'ı görmeyi bekleyen Korkuluk çok şaşırdı, ama ona cesurca cevap verdi.

"Ben yalnızca samanla doldurulmuş bir Korkuluğum. Bu yüzden hiç beynim yok; kafama saman yerine beyin koymanız için size yalvarmaya geldim, böylece ülkenizdeki herkes kadar insan olabileyim."

"Bunu senin için neden yapayım?" diye sordu Hanım.

"Çünkü siz bilge ve güçlüsünüz, bana başka kimse yardım edemez," diye cevap verdi Korkuluk.

"Ben karşılıksız iyilik yapmam," dedi Oz, "ama şu kadarını vaat edebilirim. Benim için Batı'nın Kötü Cadısı'nı öldürürsen sana bol bol beyin bahşedeceğim, hem de öyle iyi beyin ki bütün Oz Ülkesi'nin en bilge adamı olacaksın."

"Cadı'yı öldürmesini Dorothy'den istediğinizi sanıyordum," dedi Korkuluk şaşkınlıkla.

"İstedim. Onu kimin öldürdüğü umurumda değil. Ama o ölene kadar dileğini yerine getirmeyeceğim. Şimdi git ve bu kadar çok istediğin beyni hak edene kadar beni yeniden arama."

Korkuluk hüzünle arkadaşlarının yanına döndü ve onlara Oz'un ne dediğini anlattı; Dorothy, Büyük Büyücü'nün kendisinin gördüğü gibi bir Baş değil de güzel bir Hanım olduğunu öğrenince şaşırdı.

"Yine de," dedi Korkuluk, "onun da Teneke Oduncu kadar bir kalbe ihtiyacı var."

Ertesi sabah yeşil bıyıklı asker Teneke Oduncu'nun yanına gelip şöyle dedi:

"Oz seni çağırıyor. Beni izle."

Böylece Teneke Oduncu onu izledi ve büyük Taht Odası'na geldi. Oz'u güzel bir Hanım olarak mı yoksa bir Baş olarak mı bulacağını bilmiyordu, ama güzel Hanım olmasını umuyordu. "Çünkü," dedi kendi kendine, "Baş olursa, bana kalp verilmeyeceğinden eminim, çünkü bir başın kendine ait bir kalbi yoktur, bu yüzden benim halimi anlayamaz. Ama güzel Hanım olursa bir kalp için çok yalvaracağım, çünkü bütün hanımların iyi kalpli olduğu söylenir."

Ama Oduncu büyük Taht Odası'na girdiğinde ne Baş'ı gördü ne de Hanım'ı, çünkü Oz son derece korkunç bir Canavar kılığına girmişti. Neredeyse bir fil kadar iriydi; yeşil taht onun ağırlığını taşıyacak kadar sağlam görünmüyordu. Canavarın gergedanınkine benzeyen bir başı vardı, yalnız yüzünde beş göz vardı. Gövdesinden beş uzun kol çıkıyordu, beş de uzun, ince bacağı vardı. Her yerini kalın, yünlü tüyler kaplıyordu; bundan daha korkunç görünüşlü bir canavar düşünülemezdi. Teneke Oduncu'nun o anda bir kalbi olmaması büyük şanstı, çünkü olsaydı dehşetten küt küt atardı. Ama yalnızca tenekeden olduğu için Oduncu hiç korkmadı, gerçi çok hayal kırıklığına uğramıştı.

"Ben Büyük ve Korkunç Oz'um," dedi Canavar, koca bir kükremeden ibaret bir sesle. "Sen kimsin, neden beni arıyorsun?"

"Ben bir Oduncuyum ve tenekeden yapılmışım. Bu yüzden kalbim yok ve sevemiyorum. Öteki insanlar gibi olabilmem için bana bir kalp vermenizi rica ediyorum."

"Bunu neden yapayım?" diye sordu Canavar.

"Çünkü ben istiyorum ve isteğimi yalnızca siz yerine getirebilirsiniz," diye cevap verdi Oduncu.

Oz buna alçak sesle hırladı, ama sertçe şöyle dedi: "Gerçekten bir kalp istiyorsan onu hak etmelisin."

"Nasıl?" diye sordu Oduncu.

"Dorothy'nin Batı'nın Kötü Cadısı'nı öldürmesine yardım et," diye cevap verdi Canavar. "Cadı ölünce bana gel, o zaman sana bütün Oz Ülkesi'nin en büyük, en iyi ve en sevgi dolu kalbini vereceğim."

Böylece Teneke Oduncu hüzünle arkadaşlarının yanına dönüp onlara gördüğü korkunç Canavar'ı anlatmak zorunda kaldı. Hepsi Büyük Büyücü'nün girebildiği bunca kılığa çok şaşırdılar; Aslan şöyle dedi:

"Onu görmeye gittiğimde Canavar olursa, olanca gücümle kükrerim ve onu öyle korkuturum ki istediğim her şeyi verir. Güzel Hanım olursa üstüne atılacakmış gibi yaparım, böylece onu dediğimi yapmaya zorlarım. Koca Baş olursa da elime düşmüş demektir, çünkü bize istediğimizi vereceğine söz verene kadar o başı odanın dört bir yanında yuvarlarım. Bu yüzden keyfinizi bozmayın, dostlarım, çünkü her şey yine de yoluna girecek."

Ertesi sabah yeşil bıyıklı asker Aslan'ı büyük Taht Odası'na götürdü ve Oz'un huzuruna girmesini söyledi.

Aslan hemen kapıdan geçti ve etrafına bakınca, şaşkınlıkla tahtın önünde öyle şiddetli, öyle kızıl kızıl yanan bir Ateş Topu olduğunu gördü ki ona bakmaya zor dayanıyordu. İlk aklına gelen, Oz'un yanlışlıkla tutuşup yanmakta olduğuydu; ama yaklaşmaya çalışınca sıcaklık öyle yoğundu ki bıyıklarını kavurdu, Aslan da titreyerek kapıya daha yakın bir yere geri süründü.

Sonra Ateş Topu'ndan alçak, sakin bir ses geldi; söylediği sözler şunlardı:

"Ben Büyük ve Korkunç Oz'um. Sen kimsin, neden beni arıyorsun?"

Aslan da cevap verdi: "Ben her şeyden korkan Korkak bir Aslan'ım. Bana cesaret vermeniz için yalvarmaya geldim, böylece insanların bana dediği gibi gerçekten Hayvanlar Kralı olabileyim."

"Sana neden cesaret vereyim?" diye sordu Oz.

"Çünkü bütün Büyücülerin en büyüğü sizsiniz, isteğimi yerine getirecek güç de yalnızca sizde var," diye cevap verdi Aslan.

Ateş Topu bir süre şiddetle yandı, sonra ses şöyle dedi: "Bana Kötü Cadı'nın öldüğünün kanıtını getir, o an sana cesaret vereceğim. Ama Cadı yaşadığı sürece korkak kalmak zorundasın."

Aslan bu sözlere öfkelendi ama karşılık olarak hiçbir şey söyleyemedi; sessizce Ateş Topu'na bakarken top öyle müthiş ısındı ki Aslan kuyruğunu kıstırıp odadan fırladı. Arkadaşlarını kendisini beklerken bulduğuna sevindi ve onlara Büyücü'yle yaptığı korkunç görüşmeyi anlattı.

"Şimdi ne yapacağız?" diye sordu Dorothy üzgün üzgün.

"Yapabileceğimiz tek bir şey var," diye karşılık verdi Aslan, "o da Vinkilerin ülkesine gidip Kötü Cadı'yı bulmak ve onu yok etmek."

"Ama ya yapamazsak?" dedi kız.

"O zaman asla cesaretim olmayacak," dedi Aslan.

"Benim de asla beynim olmayacak," diye ekledi Korkuluk.

"Benim de asla kalbim olmayacak," dedi Teneke Oduncu.

"Ben de Em Teyze'yle Henry Amca'yı asla göremeyeceğim," dedi Dorothy, ağlamaya başlayarak.

"Dikkat et!" diye bağırdı yeşil kız. "Gözyaşların yeşil ipek elbisene düşüp leke yapacak."

Bunun üzerine Dorothy gözlerini kuruladı ve şöyle dedi: "Sanırım denemek zorundayız; ama Em Teyze'yi yeniden görmek için bile olsa kimseyi öldürmek istemediğimden eminim."

"Seninle geleceğim; ama Cadı'yı öldüremeyecek kadar korkağım," dedi Aslan.

"Ben de geleceğim," dedi Korkuluk, "ama sana pek yardımım dokunmaz, o kadar aptalım ki."

"Bir Cadı'ya bile zarar verecek kadar kalbim yok," dedi Teneke Oduncu, "ama sen gidersen ben de mutlaka seninle gelirim."

Böylece ertesi sabah yola çıkmaya karar verildi; Oduncu baltasını yeşil bir bileği taşında biledi ve bütün eklemlerini güzelce yağlattı. Korkuluk içini taze samanla doldurdu, Dorothy de daha iyi görsün diye gözlerini yeniden boyadı. Onlara çok iyi davranan yeşil kız Dorothy'nin sepetini güzel yiyeceklerle doldurdu ve Toto'nun boynuna yeşil bir kurdeleyle küçük bir çıngırak bağladı.

Oldukça erken yattılar ve gün ağarana kadar mışıl mışıl uyudular; sarayın arka bahçesinde yaşayan yeşil bir horozun ötüşüyle ve yeşil bir yumurta yumurtlamış bir tavuğun gıdaklamasıyla uyandılar.$kitap$, 1517) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 11, $kitap$XII. Kötü Cadı'yı Aramak$kitap$, $kitap$Yeşil bıyıklı asker onları Zümrüt Şehir'in sokaklarından geçirip Kapıların Bekçisi'nin yaşadığı odaya kadar götürdü. Bekçi gözlüklerinin kilidini açıp onları büyük sandığına geri koydu, sonra dostlarımız için kibarca kapıyı açtı.

"Batı'nın Kötü Cadısı'na hangi yol gidiyor?" diye sordu Dorothy.

"Yol yok," diye cevap verdi Kapıların Bekçisi. "Hiç kimse o tarafa gitmek istemez."

"O halde onu nasıl bulacağız?" diye sordu kız.

"Bu kolay olacak," diye cevap verdi adam, "çünkü Vinkilerin ülkesinde olduğunuzu öğrenince o sizi bulur ve hepinizi kölesi yapar."

"Belki de yapamaz," dedi Korkuluk, "çünkü biz onu yok etmeye niyetliyiz."

"Ha, o başka," dedi Kapıların Bekçisi. "Onu daha önce kimse yok etmedi, bu yüzden ötekileri nasıl köle yaptıysa sizi de köle yapacağını düşündüm doğal olarak. Ama dikkatli olun, çünkü o kötü ve yırtıcıdır; kendini yok etmenize izin vermeyebilir. Güneşin battığı Batı'ya doğru gidin, onu bulamamanız imkânsız."

Ona teşekkür edip vedalaştılar ve Batı'ya döndüler; şurada burada papatyalar ve düğünçiçekleriyle bezenmiş yumuşak çimenli tarlaların üstünde yürüdüler. Dorothy hâlâ sarayda giydiği güzel ipek elbiseyi giyiyordu, ama şimdi şaşkınlıkla elbisenin artık yeşil değil, bembeyaz olduğunu fark etti. Toto'nun boynundaki kurdele de yeşil rengini yitirmiş, Dorothy'nin elbisesi kadar beyazlaşmıştı.

Zümrüt Şehir çok geçmeden çok geride kaldı. İlerledikçe toprak daha engebeli ve tepelik bir hal aldı, çünkü bu Batı ülkesinde ne çiftlik vardı ne ev; toprak işlenmemişti.

Öğleden sonra güneş yüzlerine sıcak sıcak vuruyordu, çünkü onlara gölge verecek hiç ağaç yoktu; bu yüzden gece olmadan Dorothy, Toto ve Aslan yoruldular, çimenlerin üstüne uzanıp uyudular; Oduncu ile Korkuluk da nöbet tuttular.

Batı'nın Kötü Cadısı'nın yalnızca bir gözü vardı, ama o göz bir dürbün kadar güçlüydü ve her yeri görebiliyordu. Kalesinin kapısında otururken tesadüfen etrafına bakındı ve arkadaşları çevresinde, uyuyan Dorothy'yi gördü. Çok uzaktaydılar, ama Kötü Cadı onları kendi ülkesinde bulunca öfkelendi; boynunda asılı gümüş bir düdüğü öttürdü.

Hemen dört bir yandan bir kocaman kurt sürüsü koşarak geldi. Uzun bacakları, yırtıcı gözleri ve keskin dişleri vardı.

"O insanların yanına gidin," dedi Cadı, "ve onları paramparça edin."

"Onları köleniz yapmayacak mısınız?" diye sordu kurtların önderi.

"Hayır," diye cevap verdi Cadı, "biri tenekeden, biri samandan; biri kız, biri de Aslan. Hiçbiri çalışmaya yaramaz, bu yüzden onları ufak ufak parçalayabilirsiniz."

"Pekâlâ," dedi kurt ve var hızıyla fırladı, ötekiler de peşinden.

Korkuluk ile Oduncunun tamamen uyanık olması ve kurtların geldiğini duyması büyük şanstı.

"Bu benim savaşım," dedi Oduncu, "arkama geçin, onları ben karşılayacağım."

İyice bilemiş olduğu baltasını kaptı; kurtların önderi üstüne gelirken Teneke Oduncu kolunu savurdu ve kurdun başını gövdesinden ayırdı, kurt anında öldü. Daha baltasını kaldırır kaldırmaz başka bir kurt geldi, o da Teneke Oduncu'nun silahının keskin ağzına kurban gitti. Kırk kurt vardı ve kırk kez bir kurt öldürüldü; sonunda hepsi Oduncunun önünde bir yığın halinde ölü yatıyordu.

Sonra Oduncu baltasını yere bırakıp Korkuluğun yanına oturdu; Korkuluk, "İyi dövüştün, dostum," dedi.

Dorothy ertesi sabah uyanana kadar beklediler. Küçük kız kocaman tüylü kurt yığınını görünce çok korktu, ama Teneke Oduncu ona her şeyi anlattı. Dorothy onları kurtardığı için ona teşekkür etti ve kahvaltıya oturdu; sonra yeniden yola koyuldular.

O sabah Kötü Cadı kalesinin kapısına geldi ve çok uzakları görebilen tek gözüyle dışarı baktı. Bütün kurtlarının ölü yattığını, yabancıların da hâlâ ülkesinde yol aldığını gördü. Bu onu eskisinden de çok öfkelendirdi; gümüş düdüğünü iki kez öttürdü.

Hemen göğü karartacak kadar büyük bir yaban kargası sürüsü ona doğru uçarak geldi.

Kötü Cadı Karga Kral'a şöyle dedi: "Hemen yabancıların yanına uçun; gözlerini oyun ve onları paramparça edin."

Yaban kargaları koca bir sürü halinde Dorothy'ye ve arkadaşlarına doğru uçtular. Küçük kız onların geldiğini görünce korktu.

Ama Korkuluk, "Bu benim savaşım, yanıma uzan, sana bir şey olmaz," dedi.

Böylece Korkuluk dışında hepsi yere uzandılar; o ise ayakta durup kollarını iki yana açtı. Kargalar onu görünce, bu kuşların korkuluklardan hep korktuğu gibi korktular ve daha fazla yaklaşmaya cesaret edemediler. Ama Karga Kral şöyle dedi:

"Bu içi doldurulmuş bir adamdan başka bir şey değil. Gözlerini ben oyacağım."

Karga Kral Korkuluğun üstüne uçtu; Korkuluk onu başından yakalayıp boynunu ölene kadar büktü. Sonra başka bir karga üstüne uçtu, Korkuluk onun da boynunu büktü. Kırk karga vardı ve Korkuluk kırk kez bir boyun büktü; sonunda hepsi yanında ölü yatıyordu. Sonra arkadaşlarına kalkmalarını seslendi ve yeniden yola koyuldular.

Kötü Cadı yeniden dışarı bakıp bütün kargalarının bir yığın halinde yattığını görünce korkunç bir öfkeye kapıldı ve gümüş düdüğünü üç kez öttürdü.

Hemen havada büyük bir vızıltı duyuldu ve bir siyah arı sürüsü ona doğru uçarak geldi.

"Yabancıların yanına gidin ve onları sokarak öldürün!" diye emretti Cadı; arılar dönüp Dorothy ile arkadaşlarının yürüdüğü yere varana kadar hızla uçtular. Ama Oduncu onların geldiğini görmüştü, Korkuluk da ne yapacağına karar vermişti.

"Samanımı çıkar ve küçük kızın, köpeğin ve Aslan'ın üstüne ser," dedi Oduncuya, "o zaman arılar onları sokamaz." Oduncu bunu yaptı; Dorothy Aslan'ın hemen yanına uzanıp Toto'yu kucağına aldığından saman onları tamamen örttü.

Arılar geldiler ve Oduncudan başka sokacak kimse bulamadılar; bu yüzden onun üstüne uçtular ve Oduncuya hiç zarar veremeden bütün iğnelerini tenekeye çarpıp kırdılar. Arılar da iğneleri kırılınca yaşayamadığından siyah arıların sonu bu oldu; Oduncunun etrafına ince kömür yığınları gibi sık sık saçılıp kaldılar.

Sonra Dorothy ile Aslan kalktılar; kız Teneke Oduncu'yla birlikte samanı yeniden Korkuluğun içine doldurdu, ta ki eskisi kadar iyi olana kadar. Böylece bir kez daha yola koyuldular.

Kötü Cadı siyah arılarını ince kömür yığınları halinde görünce öyle öfkelendi ki ayağını yere vurdu, saçını başını yoldu ve dişlerini gıcırdattı. Sonra kölelerinden, yani Vinkilerden bir düzinesini çağırdı, onlara keskin mızraklar verip yabancıların yanına gitmelerini ve onları yok etmelerini söyledi.

Vinkiler cesur bir halk değildi, ama kendilerine söyleneni yapmak zorundaydılar. Böylece Dorothy'ye yaklaşana kadar yürüdüler. Bunun üzerine Aslan müthiş bir kükreme koparıp onlara doğru atıldı; zavallı Vinkiler öyle korktular ki olabildiğince hızlı geri kaçtılar.

Kaleye döndüklerinde Kötü Cadı onları bir kayışla güzelce dövdü ve işlerinin başına geri gönderdi; sonra oturup bundan sonra ne yapması gerektiğini düşündü. Bu yabancıları yok etmek için yaptığı bütün planların nasıl boşa çıktığını anlayamıyordu; ama kötü olduğu kadar güçlü bir cadıydı da, nasıl davranacağına çok geçmeden karar verdi.

Dolabında, çevresini bir elmas ve yakut halkası dolanan bir Altın Başlık vardı. Bu Altın Başlığın bir büyüsü vardı. Ona sahip olan, kendisine verilen her emre uyan Kanatlı Maymunları üç kez çağırabilirdi. Ama hiç kimse bu tuhaf yaratıklara üç kezden fazla emir veremezdi. Kötü Cadı Başlığın büyüsünü daha önce iki kez kullanmıştı. Birincisi Vinkileri köle yapıp onların ülkesini yönetmeye başladığı zamandı. Kanatlı Maymunlar bunu yapmasına yardım etmişlerdi. İkincisi Büyük Oz'un ta kendisiyle savaşıp onu Batı ülkesinden kovduğu zamandı. Kanatlı Maymunlar bunda da ona yardım etmişlerdi. Bu Altın Başlığı yalnızca bir kez daha kullanabilirdi; bu yüzden bütün öteki güçleri tükenmeden bunu yapmak istemiyordu. Ama şimdi yırtıcı kurtları, yaban kargaları ve iğneli arıları yok olmuş, köleleri de Korkak Aslan tarafından korkutulup kaçırılmışken, Dorothy'yi ve arkadaşlarını yok etmenin geriye yalnızca bir yolu kaldığını gördü.

Böylece Kötü Cadı Altın Başlığı dolabından alıp başına taktı. Sonra sol ayağının üstünde durup ağır ağır şöyle dedi:

"Ep-pe, pep-pe, kak-ke!"

Sonra sağ ayağının üstünde durup şöyle dedi:

"Hil-lo, hol-lo, hel-lo!"

Bundan sonra iki ayağının üstünde durup yüksek sesle bağırdı:

"Ziz-zi, zuz-zi, zik!"

Şimdi büyü işlemeye başladı. Gökyüzü karardı ve havada alçak bir gürleme duyuldu. Pek çok kanadın hışırtısı, büyük bir cıvıltı ve kahkaha koptu; sonra güneş karanlık gökten çıkıp, her birinin omuzlarında kocaman, güçlü bir çift kanat bulunan bir maymun kalabalığıyla çevrili Kötü Cadı'yı gösterdi.

Ötekilerden çok daha iri olan biri onların önderi gibi görünüyordu. Cadı'nın yanına uçup şöyle dedi: "Bizi üçüncü ve son kez çağırdın. Ne emredersin?"

"Ülkemdeki yabancıların yanına gidin ve Aslan dışında hepsini yok edin," dedi Kötü Cadı. "O hayvanı bana getirin, çünkü onu bir at gibi koşup çalıştırmak niyetindeyim."

"Emirlerin yerine getirilecek," dedi önder. Sonra büyük bir cıvıltı ve gürültüyle Kanatlı Maymunlar Dorothy ile arkadaşlarının yürüdüğü yere uçtular.

Maymunların bir kısmı Teneke Oduncu'yu yakalayıp havada taşıdı, ta ki sivri kayalarla sık sık kaplı bir ülkenin üstüne gelene kadar. Orada zavallı Oduncuyu bıraktılar; Oduncu çok yüksekten kayaların üstüne düştü ve öyle ezilip çöktü ki ne kıpırdayabiliyor ne de inleyebiliyordu.

Maymunlardan başkaları Korkuluğu yakaladılar ve uzun parmaklarıyla giysilerindeki ve başındaki bütün samanı çekip çıkardılar. Şapkasını, çizmelerini ve giysilerini küçük bir bohça yapıp uzun bir ağacın en tepedeki dallarına fırlattılar.

Kalan Maymunlar Aslan'ın üstüne sağlam halat parçaları attılar ve gövdesine, başına ve bacaklarına öyle çok sardılar ki Aslan ne ısırabiliyor, ne tırmalayabiliyor ne de herhangi bir şekilde çırpınabiliyordu. Sonra onu kaldırıp Cadı'nın kalesine uçtular; orada kaçamasın diye etrafı yüksek demir parmaklıklarla çevrili küçük bir avluya kondu.

Ama Dorothy'ye hiç dokunmadılar. Kız, kucağında Toto, arkadaşlarının acıklı akıbetini seyrederek ve çok geçmeden sıranın kendisine geleceğini düşünerek dikiliyordu. Kanatlı Maymunların önderi uzun, kıllı kollarını uzatmış, çirkin yüzü korkunç bir sırıtışla ona doğru uçtu; ama alnında İyi Cadı'nın öpücüğünün izini görünce olduğu yerde durdu ve ötekilere ona dokunmamalarını işaret etti.

"Bu küçük kıza zarar vermeye cesaret edemeyiz," dedi onlara, "çünkü onu İyiliğin Gücü koruyor, o da Kötülüğün Gücü'nden büyüktür. Yapabileceğimiz tek şey onu Kötü Cadı'nın kalesine götürüp orada bırakmak."

Böylece dikkatle ve nazikçe Dorothy'yi kollarına alıp havada hızla taşıdılar; kaleye varınca onu ön kapının basamağına bıraktılar. Sonra önder Cadı'ya şöyle dedi:

"Elimizden geldiği kadar sana itaat ettik. Teneke Oduncu ile Korkuluk yok edildi, Aslan da avlunda bağlı. Küçük kıza da kucağındaki köpeğe de zarar vermeye cesaret edemeyiz. Bölüğümüz üzerindeki gücün şimdi sona erdi; bizi bir daha asla görmeyeceksin."

Sonra bütün Kanatlı Maymunlar büyük bir kahkaha, cıvıltı ve gürültüyle havalandılar ve çok geçmeden gözden kayboldular.

Kötü Cadı Dorothy'nin alnındaki izi görünce hem şaşırdı hem kaygılandı, çünkü ne Kanatlı Maymunların ne de kendisinin kıza herhangi bir şekilde zarar vermeye cesaret edemeyeceğini çok iyi biliyordu. Dorothy'nin ayaklarına baktı ve Gümüş Ayakkabıları görünce korkudan titremeye başladı, çünkü onlarda ne kadar güçlü bir büyü bulunduğunu biliyordu. İlk başta Cadı'nın içinden Dorothy'den kaçmak geldi; ama tesadüfen çocuğun gözlerine baktı ve onların ardındaki ruhun ne kadar saf olduğunu, küçük kızın Gümüş Ayakkabıların ona verdiği harika güçten habersiz olduğunu gördü. Bu yüzden Kötü Cadı içinden güldü ve şöyle düşündü: "Onu hâlâ kölem yapabilirim, çünkü gücünü nasıl kullanacağını bilmiyor." Sonra Dorothy'ye sert ve haşin bir sesle şöyle dedi:

"Benimle gel ve sana söylediğim her şeye uymaya bak, çünkü uymazsan Teneke Oduncu'yla Korkuluğa yaptığım gibi senin de işini bitiririm."

Dorothy onu kalesinin pek çok güzel odasından geçerek mutfağa kadar izledi; Cadı orada ona tencereleri ve kazanları temizlemesini, yeri süpürmesini ve ateşi odunla beslemesini söyledi.

Dorothy olabildiğince çok çalışmaya karar vermiş olarak uysalca işe koyuldu, çünkü Kötü Cadı'nın onu öldürmemeye karar vermesine seviniyordu.

Dorothy işe dalmışken Cadı avluya gidip Korkak Aslan'ı bir at gibi koşmayı düşündü; ne zaman gezintiye çıkmak istese arabasını ona çektirmenin kendisini çok eğlendireceğinden emindi. Ama kapıyı açtığında Aslan yüksek sesle kükreyip öyle vahşice üstüne atıldı ki Cadı korktu ve dışarı kaçıp kapıyı yeniden kapattı.

"Seni koşamıyorsam," dedi Cadı Aslan'a, kapının parmaklıkları arasından konuşarak, "aç bırakabilirim. Ben ne istersem onu yapana kadar yiyecek bir şey alamayacaksın."

Böylece ondan sonra hapsedilmiş Aslan'a hiç yiyecek götürmedi; ama her gün öğleyin kapıya gelip sordu: "Bir at gibi koşulmaya hazır mısın?"

Aslan da cevap verirdi: "Hayır. Bu avluya girersen seni ısırırım."

Aslan'ın Cadı'nın istediğini yapmak zorunda kalmamasının nedeni, her gece kadın uyurken Dorothy'nin dolaptan ona yiyecek götürmesiydi. Aslan yedikten sonra saman yatağına uzanır, Dorothy de yanına yatıp başını onun yumuşak, gür yelesine koyar, dertlerini konuşur ve kaçmanın bir yolunu planlamaya çalışırlardı. Ama kaleden çıkmanın hiçbir yolunu bulamıyorlardı, çünkü kale Kötü Cadı'nın köleleri olan ve onun söylediğini yapmamaktan çok korkan sarı Vinkiler tarafından sürekli korunuyordu.

Kız gün boyunca çok çalışmak zorundaydı; Cadı sık sık onu elinden hiç düşürmediği o eski şemsiyeyle dövmekle tehdit ediyordu. Ama aslında alnındaki iz yüzünden Dorothy'ye vurmaya cesaret edemiyordu. Çocuk bunu bilmiyordu; kendisi ve Toto için korku içindeydi. Bir keresinde Cadı şemsiyesiyle Toto'ya bir darbe indirdi, cesur küçük köpek de karşılık olarak üstüne atılıp bacağını ısırdı. Cadı'nın ısırıldığı yerden kan akmadı, çünkü öyle kötüydü ki içindeki kan yıllar önce kurumuştu.

Kansas'a ve Em Teyze'ye yeniden dönmenin her zamankinden daha zor olacağını anladıkça Dorothy'nin hayatı çok hüzünlü bir hal aldı. Bazen saatlerce acı acı ağlıyordu; Toto ayaklarının dibinde oturup yüzüne bakıyor, küçük sahibine ne kadar üzüldüğünü göstermek için acı acı inliyordu. Toto aslında Dorothy yanında olduğu sürece Kansas'ta mı yoksa Oz Ülkesi'nde mi olduğuna aldırmıyordu; ama küçük kızın mutsuz olduğunu biliyordu, bu da onu da mutsuz ediyordu.

Kötü Cadı kızın hep giydiği Gümüş Ayakkabılara sahip olmayı çok istiyordu. Arıları, kargaları ve kurtları yığınlar halinde yatıp kuruyordu; Altın Başlığın bütün gücünü de tüketmişti; ama Gümüş Ayakkabıları ele geçirebilirse, bunlar ona kaybettiği bütün öteki şeylerden daha fazla güç verecekti. Dorothy'yi, ayakkabılarını çıkarıp çıkarmadığını görmek için dikkatle gözetliyordu, onları çalabileceğini düşünüyordu. Ama çocuk güzel ayakkabılarıyla öyle gurur duyuyordu ki geceleri ve banyo yaparken dışında onları hiç çıkarmıyordu. Cadı karanlıktan öyle korkuyordu ki ayakkabıları almak için geceleri Dorothy'nin odasına girmeye cesaret edemiyordu; sudan korkusu ise karanlıktan korkusundan da büyüktü, bu yüzden Dorothy yıkanırken hiç yanına yaklaşmıyordu. Hatta yaşlı Cadı suya hiç dokunmaz, suyun kendisine herhangi bir şekilde değmesine asla izin vermezdi.

Ama kötü yaratık çok kurnazdı ve sonunda istediğini elde etmesini sağlayacak bir hile düşündü. Mutfak zemininin ortasına bir demir çubuk koydu, sonra sihir sanatlarıyla demiri insan gözüne görünmez yaptı. Böylece Dorothy zeminden geçerken göremediği çubuğa takıldı ve boylu boyunca yere kapaklandı. Pek canı yanmadı, ama düşerken Gümüş Ayakkabılardan biri ayağından çıktı; daha uzanıp alamadan Cadı onu kaptı ve kendi sıska ayağına geçirdi.

Kötü kadın hilesinin başarısından çok memnun kaldı, çünkü ayakkabılardan biri kendisindeyken büyülerinin gücünün yarısına sahipti; Dorothy bilse bile bunu ona karşı kullanamazdı.

Küçük kız güzel ayakkabılarından birini kaybettiğini görünce öfkelendi ve Cadı'ya, "Ayakkabımı geri ver!" dedi.

"Vermem," diye çıkıştı Cadı, "çünkü o artık benim ayakkabım, senin değil."

"Sen kötü bir yaratıksın!" diye bağırdı Dorothy. "Ayakkabımı benden almaya hakkın yok."

"Ne olursa olsun onu saklayacağım," dedi Cadı, onunla alay ederek, "bir gün ötekini de senden alacağım."

Bu Dorothy'yi öyle çok öfkelendirdi ki yakında duran su kovasını kapıp Cadı'nın üstüne boşalttı ve onu tepeden tırnağa ıslattı.

Kötü kadın anında korkuyla yüksek sesle bağırdı; sonra, Dorothy ona hayretle bakarken, Cadı büzülüp erimeye başladı.

"Bak ne yaptın!" diye çığlık attı. "Bir dakika içinde eriyip gideceğim."

"Gerçekten çok üzgünüm," dedi Cadı'nın gözlerinin önünde esmer şeker gibi eriyip gittiğini görünce gerçekten korkmuş olan Dorothy.

"Suyun sonum olacağını bilmiyor muydun?" diye sordu Cadı, feryat eden, umutsuz bir sesle.

"Tabii ki bilmiyordum," diye cevap verdi Dorothy. "Nereden bileyim?"

"Eh, birkaç dakika içinde tamamen eriyeceğim ve kale sana kalacak. Zamanında çok kötülük yaptım, ama senin gibi küçük bir kızın bir gün beni eritip kötülüklerime son verebileceğini hiç düşünmezdim. Dikkat et, işte gidiyorum!"

Bu sözlerle Cadı esmer, erimiş, biçimsiz bir yığın halinde yere çöktü ve mutfak zemininin temiz tahtalarına yayılmaya başladı. Onun gerçekten eriyip yok olduğunu görünce Dorothy bir kova su daha çekip pisliğin üstüne döktü. Sonra hepsini kapıdan dışarı süpürdü. Yaşlı kadından geriye kalan tek şey olan gümüş ayakkabıyı alıp bir bezle temizleyip kuruladı ve yeniden ayağına giydi. Sonra, sonunda istediğini yapmakta özgür olduğundan, Batı'nın Kötü Cadısı'nın sonunun geldiğini ve artık yabancı bir diyarda tutsak olmadıklarını söylemek için koşarak avluya, Aslan'ın yanına gitti.$kitap$, 1522) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 12, $kitap$XIII. Kurtarma$kitap$, $kitap$Korkak Aslan Kötü Cadı'nın bir kova suyla eritildiğini duyunca çok sevindi; Dorothy de hemen hapishanesinin kapısının kilidini açıp onu serbest bıraktı. Birlikte kaleye girdiler; Dorothy'nin ilk işi bütün Vinkileri toplayıp onlara artık köle olmadıklarını söylemek oldu.

Sarı Vinkiler arasında büyük bir sevinç koptu, çünkü yıllar boyunca onlara hep büyük bir acımasızlıkla davranan Kötü Cadı için ağır işlerde çalıştırılmışlardı. O günü o zaman da, ondan sonra da hep bayram olarak kutladılar; günü ziyafetler ve danslarla geçirdiler.

"Arkadaşlarımız Korkuluk ile Teneke Oduncu da yanımızda olsaydı," dedi Aslan, "tamamen mutlu olurdum."

"Sence onları kurtaramaz mıyız?" diye sordu kız kaygıyla.

"Deneyebiliriz," diye cevap verdi Aslan.

Böylece sarı Vinkileri çağırıp arkadaşlarını kurtarmaya yardım edip etmeyeceklerini sordular; Vinkiler de onları esaretten kurtaran Dorothy için ellerinden gelen her şeyi yapmaktan mutluluk duyacaklarını söylediler. Dorothy en bilgili görünen Vinkilerden birkaçını seçti ve hep birlikte yola çıktılar. O gün ve ertesi günün bir kısmı boyunca yol alıp Teneke Oduncu'nun ezilmiş, bükülmüş halde yattığı kayalık ovaya vardılar. Baltası yanındaydı, ama ağzı paslanmış, sapı da kısa bir yerden kırılmıştı.

Vinkiler onu şefkatle kollarına alıp yeniden Sarı Kale'ye taşıdılar; Dorothy yolda eski dostunun acıklı haline birkaç damla gözyaşı döktü, Aslan da ciddi ve üzgün görünüyordu. Kaleye vardıklarında Dorothy Vinkilere şöyle dedi:

"Aranızda tenekeci var mı?"

"Ah, evet. Bazılarımız çok iyi tenekecidir," dediler.

"O halde onları bana getirin," dedi. Tenekeciler bütün aletlerini sepetlere koyup gelince sordu: "Teneke Oduncu'nun üstündeki o çöküntüleri düzeltip onu yeniden eski şekline sokabilir, kırık yerlerini lehimleyebilir misiniz?"

Tenekeciler Oduncuyu dikkatle inceledikten sonra onu eskisi kadar iyi olacak şekilde onarabileceklerini düşündüklerini söylediler. Böylece kalenin büyük sarı odalarından birinde işe koyuldular; üç gün dört gece boyunca Teneke Oduncu'nun bacaklarını, gövdesini ve başını çekiçlediler, büktüler, eğdiler, lehimlediler, parlattılar ve dövdüler; sonunda Oduncu düzelip eski haline döndü, eklemleri de eskisi kadar iyi çalışıyordu. Gerçi üstünde birkaç yama vardı, ama tenekeciler iyi iş çıkarmıştı; Oduncu da kendini beğenmiş biri olmadığı için yamalara hiç aldırmadı.

Sonunda Dorothy'nin odasına yürüyüp onu kurtardığı için teşekkür ettiğinde öyle sevinçliydi ki sevinç gözyaşları döktü; Dorothy de eklemleri paslanmasın diye her damlayı önlüğüyle yüzünden dikkatle silmek zorunda kaldı. Aynı zamanda eski dostuna yeniden kavuşmanın sevinciyle kendi gözyaşları da sel gibi akıyordu, ama bu gözyaşlarının silinmesine gerek yoktu. Aslan'a gelince, gözlerini kuyruğunun ucuyla o kadar sık sildi ki kuyruğu iyice ıslandı; avluya çıkıp kuruyana kadar onu güneşe tutmak zorunda kaldı.

"Korkuluk da yeniden yanımızda olsaydı," dedi Teneke Oduncu, Dorothy ona olup biten her şeyi anlatmayı bitirince, "tamamen mutlu olurdum."

"Onu bulmaya çalışmalıyız," dedi kız.

Böylece Vinkileri yardıma çağırdı; o bütün gün ve ertesi günün bir kısmı boyunca yürüyüp Kanatlı Maymunların Korkuluğun giysilerini dallarına fırlattığı uzun ağaca vardılar.

Çok uzun bir ağaçtı, gövdesi de o kadar pürüzsüzdü ki kimse tırmanamazdı; ama Oduncu hemen, "Ben onu keserim, sonra Korkuluğun giysilerini alırız," dedi.

Tenekeciler Oduncunun kendisini onarmakla meşgulken, kuyumcu olan başka bir Vinki som altından bir balta sapı yapmış ve onu eski kırık sapın yerine Oduncunun baltasına takmıştı. Başkaları da baltanın ağzını bütün pası gidene ve cilalı gümüş gibi parlayana kadar parlatmışlardı.

Teneke Oduncu sözünü bitirir bitirmez kesmeye başladı; kısa sürede ağaç gürültüyle devrildi, bunun üzerine Korkuluğun giysileri dallardan düşüp yere yuvarlandı.

Dorothy onları topladı ve Vinkilere kaleye taşıttı; orada giysiler güzel, temiz samanla dolduruldu ve işte! karşılarında Korkuluk duruyordu, eskisi kadar iyi; onu kurtardıkları için onlara tekrar tekrar teşekkür ediyordu.

Yeniden bir araya geldiklerine göre Dorothy ile arkadaşları Sarı Kale'de birkaç mutlu gün geçirdiler; orada rahat etmeleri için gereken her şeyi buldular.

Ama bir gün kız Em Teyze'yi düşündü ve şöyle dedi: "Oz'a geri dönüp sözünü yerine getirmesini istemeliyiz."

"Evet," dedi Oduncu, "sonunda kalbime kavuşacağım."

"Ben de beynime kavuşacağım," diye ekledi Korkuluk sevinçle.

"Ben de cesaretime kavuşacağım," dedi Aslan düşünceli düşünceli.

"Ben de Kansas'a döneceğim," diye bağırdı Dorothy el çırparak. "Ah, yarın Zümrüt Şehir'e doğru yola çıkalım!"

Bunu yapmaya karar verdiler. Ertesi gün Vinkileri bir araya toplayıp onlarla vedalaştılar. Vinkiler gitmelerine üzüldüler; Teneke Oduncu'yu da öyle sevmişlerdi ki kalıp kendilerini ve Batı'nın Sarı Ülkesi'ni yönetmesi için ona yalvardılar. Gitmeye kararlı olduklarını görünce Vinkiler Toto'yla Aslan'a birer altın tasma; Dorothy'ye elmaslarla bezeli güzel bir bilezik; Korkuluğa tökezlemesin diye altın başlı bir baston; Teneke Oduncu'ya da altın kakmalı, değerli taşlarla süslü gümüş bir yağdanlık armağan ettiler.

Yolcuların her biri karşılık olarak Vinkilere güzel bir konuşma yaptı; hepsi kolları ağrıyana kadar onlarla tokalaştılar.

Dorothy yolculuk için sepetini yiyecekle doldurmak üzere Cadı'nın dolabına gitti ve orada Altın Başlığı gördü. Başlığı kendi başına denedi ve tam olduğunu gördü. Altın Başlığın büyüsü hakkında hiçbir şey bilmiyordu, ama güzel olduğunu gördü; bu yüzden onu takmaya ve güneş şapkasını sepette taşımaya karar verdi.

Sonra, yolculuğa hazır olarak hep birlikte Zümrüt Şehir'e doğru yola çıktılar; Vinkiler onları üç kez alkışlayıp yanlarına bir sürü iyi dilek kattılar.$kitap$, 495) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 13, $kitap$XIV. Kanatlı Maymunlar$kitap$, $kitap$Hatırlarsınız, Kötü Cadı'nın kalesiyle Zümrüt Şehir arasında hiç yol, hatta patika bile yoktu. Dört yolcu Cadı'yı aramaya çıktığında Cadı onların geldiğini görmüş, onları kendisine getirmeleri için Kanatlı Maymunları göndermişti. Düğünçiçekleri ve sarı papatyalarla dolu büyük tarlalardan geçerek geri dönüş yolunu bulmak, taşınarak gitmekten çok daha zordu. Elbette dosdoğru doğuya, doğan güneşe doğru gitmeleri gerektiğini biliyorlardı; doğru yönde de yola çıktılar. Ama öğleyin güneş tepelerindeyken hangi yönün doğu, hangisinin batı olduğunu bilemediler; büyük tarlalarda kaybolmalarının nedeni buydu. Yine de yürümeye devam ettiler; gece olunca ay çıkıp parlak parlak ışıdı. Böylece tatlı kokulu sarı çiçeklerin arasına uzanıp sabaha kadar mışıl mışıl uyudular; Korkuluk ile Teneke Oduncu hariç.

Ertesi sabah güneş bir bulutun arkasındaydı, ama sanki hangi yöne gittiklerinden tamamen eminmiş gibi yola koyuldular.

"Yeterince uzağa yürürsek," dedi Dorothy, "bir gün bir yere varacağımızdan eminim."

Ama günler birbirini kovaladı ve önlerinde hâlâ kızıl tarlalardan başka bir şey göremiyorlardı. Korkuluk biraz söylenmeye başladı.

"Kesinlikle yolumuzu kaybettik," dedi, "Zümrüt Şehir'e varmak için onu zamanında yeniden bulamazsak asla beynime kavuşamayacağım."

"Ben de kalbime," dedi Teneke Oduncu. "Oz'a varana kadar sabredemeyecekmişim gibi geliyor; bunun çok uzun bir yolculuk olduğunu kabul etmelisiniz."

"Görüyorsunuz ya," dedi Korkak Aslan, mızırdanarak, "hiçbir yere varmadan sonsuza kadar yürümeye devam edecek cesaretim yok."

Bunun üzerine Dorothy'nin cesareti kırıldı. Çimenlerin üstüne oturup arkadaşlarına baktı; onlar da oturup ona baktılar. Toto ise ömründe ilk kez başının yanından geçen bir kelebeği kovalayamayacak kadar yorgun olduğunu fark etti. Böylece dilini çıkarıp soluk soluğa Dorothy'ye baktı, sanki şimdi ne yapacaklarını soruyordu.

"Tarla farelerini çağırsak," diye önerdi kız. "Herhalde bize Zümrüt Şehir'in yolunu söyleyebilirler."

"Elbette söyleyebilirler," diye bağırdı Korkuluk. "Bunu neden daha önce düşünmedik?"

Dorothy, Fareler Kraliçesi ona verdiğinden beri hep boynunda taşıdığı küçük düdüğü öttürdü. Birkaç dakika içinde minik ayakların tıpırtısını duydular ve küçük gri farelerden pek çoğu koşarak yanına geldi. Aralarında Kraliçe'nin kendisi de vardı; ince, cırlak sesiyle sordu:

"Dostlarım için ne yapabilirim?"

"Yolumuzu kaybettik," dedi Dorothy. "Bize Zümrüt Şehir'in nerede olduğunu söyleyebilir misin?"

"Elbette," diye cevap verdi Kraliçe, "ama çok uzakta, çünkü bunca zaman ona sırtınızı dönmüş yürüyordunuz." Sonra Dorothy'nin Altın Başlığını fark edip şöyle dedi: "Neden Başlığın büyüsünü kullanıp Kanatlı Maymunları çağırmıyorsun? Sizi bir saatten kısa sürede Oz'un Şehri'ne taşırlar."

"Bir büyüsü olduğunu bilmiyordum," diye cevap verdi Dorothy şaşkınlıkla. "Nedir?"

"Altın Başlığın içinde yazılı," diye cevap verdi Fareler Kraliçesi. "Ama Kanatlı Maymunları çağıracaksan biz kaçmalıyız, çünkü onlar çok yaramazdır ve bize eziyet etmeyi çok eğlenceli bulurlar."

"Bana zarar vermezler mi?" diye sordu kız kaygıyla.

"Yok, hayır. Başlığı takana itaat etmek zorundalar. Hoşça kal!" Ve bütün fareler peşinden koşuşturarak seke seke gözden kayboldu.

Dorothy Altın Başlığın içine baktı ve astarına yazılmış bazı sözler gördü. Büyünün bu olması gerektiğini düşündü; talimatları dikkatle okudu ve Başlığı başına taktı.

"Ep-pe, pep-pe, kak-ke!" dedi, sol ayağının üstünde durarak.

"Ne dedin?" diye sordu ne yaptığını bilmeyen Korkuluk.

"Hil-lo, hol-lo, hel-lo!" diye devam etti Dorothy, bu kez sağ ayağının üstünde durarak.

"Hel-lo!" diye cevap verdi Teneke Oduncu sakince.

"Ziz-zi, zuz-zi, zik!" dedi şimdi iki ayağının üstünde duran Dorothy. Büyünün söylenişi böylece bitti; Kanatlı Maymunlar bölüğü yanlarına uçarken büyük bir cıvıltı ve kanat çırpışı duydular.

Kral Dorothy'nin önünde eğilerek selam verdi ve sordu: "Emrin nedir?"

"Zümrüt Şehir'e gitmek istiyoruz," dedi çocuk, "ama yolumuzu kaybettik."

"Sizi taşırız," diye cevap verdi Kral; daha sözünü bitirir bitirmez iki Maymun Dorothy'yi kollarına alıp onunla birlikte uçtu. Başkaları Korkuluğu, Oduncuyu ve Aslan'ı aldılar; küçük bir Maymun da Toto'yu kaptı ve köpek onu ısırmak için çok uğraşmasına rağmen peşlerinden uçtu.

Korkuluk ile Teneke Oduncu ilk başta biraz korktular, çünkü Kanatlı Maymunların daha önce onlara ne kadar kötü davrandığını hatırlıyorlardı; ama kötü bir niyet olmadığını görünce havada oldukça neşeyle yolculuk ettiler ve çok aşağıdaki güzel bahçeleri ve korulukları seyrederek hoş vakit geçirdiler.

Dorothy kendini en iri iki Maymunun arasında, rahatça yolculuk ederken buldu; bunlardan biri Kral'ın ta kendisiydi. Elleriyle bir sandalye yapmışlardı ve onun canını yakmamaya özen gösteriyorlardı.

"Altın Başlığın büyüsüne neden itaat etmek zorundasınız?" diye sordu kız.

"Bu uzun bir hikâye," diye cevap verdi Kral, kanatlı bir kahkahayla, "ama önümüzde uzun bir yol olduğuna göre, istersen sana anlatarak vakit geçireyim."

"Dinlemekten mutluluk duyarım," diye cevap verdi kız.

"Bir zamanlar," diye başladı önder, "özgür bir halktık; büyük ormanda mutlu mesut yaşar, ağaçtan ağaca uçar, ceviz ve meyve yer, kimseye efendi demeden canımız ne isterse onu yapardık. Belki aramızda bazen fazlasıyla yaramaz olanlar vardı; aşağı uçup kanatsız hayvanların kuyruklarını çeker, kuşları kovalar, ormanda yürüyen insanlara ceviz atardık. Ama kaygısız, mutlu ve neşe doluyduk; günün her anının tadını çıkarırdık. Bu yıllar yıllar önceydi, Oz bulutların arasından çıkıp bu ülkeyi yönetmeye gelmeden çok önce.

"O zamanlar burada, uzak Kuzey'de, aynı zamanda güçlü bir büyücü olan güzel bir prenses yaşıyordu. Bütün sihrini insanlara yardım etmek için kullanırdı; iyi olan hiç kimseye zarar verdiği hiç duyulmamıştı. Adı Gayelette'ti ve büyük yakut bloklarından yapılmış görkemli bir sarayda yaşıyordu. Herkes onu severdi, ama en büyük derdi, karşılık olarak sevebileceği kimseyi bulamamasıydı; çünkü bütün erkekler bu kadar güzel ve bilge biriyle evlenemeyecek kadar aptal ve çirkindi. Ne var ki sonunda yakışıklı, mert ve yaşından çok daha bilge bir oğlan buldu. Gayelette oğlan büyüyüp adam olunca onunla evlenmeye karar verdi; onu yakut sarayına götürdü ve bütün sihirli güçlerini kullanarak onu bir kadının isteyebileceği kadar güçlü, iyi ve sevimli yaptı. Adı Quelala olan bu oğlan büyüyüp yetişkin olduğunda ülkenin en iyi ve en bilge adamı olduğu söyleniyordu; erkeksi güzelliği de öyle büyüktü ki Gayelette onu çok sevdi ve düğün için her şeyi hazırlamakta acele etti.

"Dedem o zamanlar Gayelette'in sarayının yakınındaki ormanda yaşayan Kanatlı Maymunların Kralıydı; ihtiyar şakayı güzel bir yemekten daha çok severdi. Bir gün, düğünden hemen önce, dedem bölüğüyle birlikte uçarken Quelala'yı nehir kıyısında yürürken gördü. Quelala pembe ipek ve mor kadifeden zengin bir kıyafet giymişti; dedem de bir muziplik yapmaya karar verdi. Onun bir sözüyle bölük aşağı uçtu, Quelala'yı yakaladı, nehrin ortasının üstüne gelene kadar kollarında taşıdı ve sonra suya bıraktı.

"'Yüz de çık bakalım, yakışıklı,' diye bağırdı dedem, 'su giysilerini lekelemiş mi, bir bak.' Quelala yüzmeyecek kadar akılsız değildi; bütün o talihi de onu hiç şımartmamıştı. Suyun yüzüne çıkınca güldü ve yüzerek kıyıya geldi. Ama Gayelette ona koşup geldiğinde, ipeklerinin ve kadifelerinin nehirde tamamen mahvolduğunu gördü.

"Prenses öfkelendi ve elbette bunu kimin yaptığını biliyordu. Bütün Kanatlı Maymunları huzuruna getirtti ve ilk başta kanatlarının bağlanmasını, onların da Quelala'ya davrandıkları gibi nehre atılmasını istediğini söyledi. Ama dedem çok yalvardı, çünkü kanatları bağlıyken Maymunların nehirde boğulacağını biliyordu; Quelala da onlar için iyi bir söz söyledi; böylece Gayelette sonunda, Kanatlı Maymunların bundan böyle Altın Başlığın sahibinin üç emrini yerine getirmesi şartıyla onları bağışladı. Bu Başlık Quelala'ya düğün hediyesi olarak yapılmıştı; prensese krallığının yarısına mal olduğu söylenir. Elbette dedem ve öteki bütün Maymunlar bu şartı hemen kabul ettiler; işte bu yüzden Altın Başlığın sahibi kim olursa olsun, onun üç kez kölesiyiz."

"Peki onlara ne oldu?" diye sordu hikâyeyle çok ilgilenmiş olan Dorothy.

"Altın Başlığın ilk sahibi Quelala olduğu için," diye cevap verdi Maymun, "isteklerini bize ilk o buyurdu. Gelini bizi görmeye dayanamadığından, evlendikten sonra hepimizi ormanda yanına çağırdı ve gelininin bir daha asla bir Kanatlı Maymun görmeyeceği bir yerde durmamızı emretti; biz de bunu memnuniyetle yaptık, çünkü hepimiz ondan korkuyorduk.

"Altın Başlık Batı'nın Kötü Cadısı'nın eline geçene kadar yapmak zorunda olduğumuz tek şey buydu; o da bize Vinkileri köle yaptırdı, ardından Oz'un kendisini Batı Ülkesi'nden kovdurdu. Şimdi Altın Başlık senin; bize üç kez isteğini buyurma hakkın var."

Maymun Kral hikâyesini bitirirken Dorothy aşağı baktı ve önlerinde Zümrüt Şehir'in yeşil, parlak surlarını gördü. Maymunların bu kadar hızlı uçmasına şaştı, ama yolculuğun bittiğine sevindi. Tuhaf yaratıklar yolcuları şehrin kapısının önüne dikkatle bıraktılar; Kral Dorothy'nin önünde eğilip selam verdi, sonra bütün bölüğü peşinde, hızla uçup gitti.

"İyi bir yolculuktu," dedi küçük kız.

"Evet, dertlerimizden de çabucak kurtulmanın yolu oldu," diye cevap verdi Aslan. "O harika Başlığı yanına alman ne büyük şans!"$kitap$, 810) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 14, $kitap$XV. Korkunç Oz'un İç Yüzü$kitap$, $kitap$Dört yolcu Zümrüt Şehir'in büyük kapısına yürüyüp zili çaldılar. Birkaç kez çaldıktan sonra kapıyı daha önce tanıştıkları Kapıların Bekçisi açtı.

"Ne! Geri mi döndünüz?" diye sordu şaşkınlıkla.

"Görmüyor musun bizi?" diye cevap verdi Korkuluk.

"Ama ben sizin Batı'nın Kötü Cadısı'nı ziyarete gittiğinizi sanıyordum."

"Ziyaret ettik," dedi Korkuluk.

"Ve sizi bıraktı mı?" diye sordu adam hayretle.

"Elinde değildi, çünkü eridi," diye açıkladı Korkuluk.

"Eridi mi! Eh, bu gerçekten iyi haber," dedi adam. "Kim eritti onu?"

"Dorothy," dedi Aslan ciddiyetle.

"Aman Tanrım!" diye haykırdı adam ve kızın önünde yerlere kadar eğildi.

Sonra onları küçük odasına götürdü ve daha önce yaptığı gibi büyük sandıktan çıkardığı gözlükleri hepsinin gözlerine taktı. Ardından kapıdan geçip Zümrüt Şehir'e girdiler. Halk Kapıların Bekçisi'nden Dorothy'nin Batı'nın Kötü Cadısı'nı erittiğini duyunca hepsi yolcuların etrafında toplandı ve kocaman bir kalabalık halinde peşlerinden Oz'un sarayına kadar gitti.

Yeşil bıyıklı asker hâlâ kapının önünde nöbetteydi, ama onları hemen içeri aldı; yine güzel yeşil kız tarafından karşılandılar, o da Büyük Oz onları kabule hazır olana kadar dinlensinler diye her birini hemen eski odasına götürdü.

Asker, Dorothy ile öteki yolcuların Kötü Cadı'yı yok ettikten sonra geri döndükleri haberini doğruca Oz'a ilettirdi; ama Oz hiç cevap vermedi. Büyük Büyücü'nün onları hemen çağıracağını sanıyorlardı, ama çağırmadı. Ertesi gün ondan hiç haber gelmedi, ondan sonraki gün de, ondan sonraki gün de. Beklemek sıkıcı ve yıpratıcıydı; sonunda Oz'un, onları çilelere ve esarete katlanmaya gönderdikten sonra kendilerine bu kadar kötü davranmasına kızdılar. Bu yüzden Korkuluk sonunda yeşil kızdan Oz'a bir mesaj daha götürmesini istedi: onları hemen huzuruna kabul etmezse yardım için Kanatlı Maymunları çağıracaklar ve sözünü tutup tutmadığını öğreneceklerdi. Büyücü'ye bu mesaj iletilince öyle korktu ki ertesi sabah saat dokuzu dört geçe Taht Odası'na gelmelerini bildirdi. Bir zamanlar Batı Ülkesi'nde Kanatlı Maymunlarla karşılaşmıştı ve onlarla bir daha karşılaşmak istemiyordu.

Dört yolcu, her biri Oz'un kendisine bahşetmeye söz verdiği armağanı düşünerek uykusuz bir gece geçirdi. Dorothy yalnızca bir kez uyuyabildi; rüyasında Kansas'taydı ve Em Teyze ona küçük kızının yeniden evde olmasına ne kadar sevindiğini anlatıyordu.

Ertesi sabah saat tam dokuzda yeşil bıyıklı asker yanlarına geldi; dört dakika sonra hepsi Büyük Oz'un Taht Odası'na girdiler.

Elbette her biri Büyücü'yü daha önce girdiği kılıkta görmeyi bekliyordu; etraflarına bakınıp odada hiç kimseyi göremeyince hepsi çok şaşırdı. Kapıya yakın durdular, birbirlerine daha da yakın; çünkü boş odanın sessizliği, Oz'un girdiğini gördükleri kılıkların hepsinden daha korkunçtu.

Az sonra büyük kubbenin tepesine yakın bir yerden geliyormuş gibi görünen ağırbaşlı bir Ses duydular; Ses şöyle dedi:

"Ben Büyük ve Korkunç Oz'um. Neden beni arıyorsunuz?"

Odanın her köşesine yeniden baktılar, sonra kimseyi göremeyince Dorothy sordu: "Neredesiniz?"

"Ben her yerdeyim," diye cevap verdi Ses, "ama sıradan ölümlülerin gözüne görünmem. Şimdi benimle konuşabilmeniz için tahtıma oturacağım." Gerçekten de Ses o anda doğruca tahttan geliyormuş gibiydi; bu yüzden tahta doğru yürüyüp yan yana dizildiler; Dorothy şöyle dedi:

"Sözünüzü yerine getirmenizi istemeye geldik, ey Oz."

"Hangi sözü?" diye sordu Oz.

"Kötü Cadı yok edildiğinde beni Kansas'a geri göndereceğinize söz vermiştiniz," dedi kız.

"Bana da beyin vereceğinize söz vermiştiniz," dedi Korkuluk.

"Bana da kalp vereceğinize söz vermiştiniz," dedi Teneke Oduncu.

"Bana da cesaret vereceğinize söz vermiştiniz," dedi Korkak Aslan.

"Kötü Cadı gerçekten yok edildi mi?" diye sordu Ses; Dorothy sesin biraz titrediğini düşündü.

"Evet," diye cevap verdi, "onu bir kova suyla erittim."

"Vay canına," dedi Ses, "ne kadar ani! Eh, yarın gelin, bunu düşünmek için zamana ihtiyacım var."

"Zaten bol bol zamanınız oldu," dedi Teneke Oduncu öfkeyle.

"Bir gün daha beklemeyeceğiz," dedi Korkuluk.

"Bize verdiğiniz sözleri tutmalısınız!" diye haykırdı Dorothy.

Aslan Büyücü'yü korkutmanın iyi olabileceğini düşündü; bu yüzden öyle büyük, öyle yüksek, öyle vahşi ve korkunç bir kükreme kopardı ki Toto telaşla yanından fırladı ve bir köşede duran paravanı devirdi. Paravan gürültüyle düşerken o tarafa baktılar ve bir sonraki anda hepsi hayretler içinde kaldı. Çünkü paravanın gizlediği yerde, kel kafalı, kırışık yüzlü, en az onlar kadar şaşırmış görünen küçük, yaşlı bir adamın durduğunu gördüler. Teneke Oduncu baltasını kaldırıp küçük adama doğru atıldı ve bağırdı: "Sen kimsin?"

"Ben Büyük ve Korkunç Oz'um," dedi küçük adam titrek bir sesle. "Ama bana vurmayın, lütfen vurmayın, ne isterseniz yaparım."

Dostlarımız ona şaşkınlık ve dehşetle baktılar.

"Ben Oz'u kocaman bir Baş sanıyordum," dedi Dorothy.

"Ben de Oz'u güzel bir Hanım sanıyordum," dedi Korkuluk.

"Ben de Oz'u korkunç bir Canavar sanıyordum," dedi Teneke Oduncu.

"Ben de Oz'u bir Ateş Topu sanıyordum," diye haykırdı Aslan.

"Hayır, hepiniz yanılıyorsunuz," dedi küçük adam uysalca. "Ben rol yapıyordum."

"Rol mü yapıyordunuz!" diye bağırdı Dorothy. "Büyük bir Büyücü değil misiniz?"

"Şşş, yavrum," dedi adam. "Bu kadar yüksek sesle konuşma, yoksa duyulursun, o zaman da mahvolurum. Herkes benim Büyük bir Büyücü olduğumu sanıyor."

"Değil misiniz yani?" diye sordu kız.

"Zerre kadar değilim, yavrum; ben sıradan bir adamım."

"Bundan da fazlasısın," dedi Korkuluk kırgın bir sesle, "sen bir sahtekârsın."

"Aynen öyle!" dedi küçük adam, hoşuna gitmiş gibi ellerini ovuşturarak. "Ben bir sahtekârım."

"Ama bu korkunç," dedi Teneke Oduncu. "Ben kalbime nasıl kavuşacağım?"

"Ya ben cesaretime?" diye sordu Aslan.

"Ya ben beynime?" diye feryat etti Korkuluk, ceketinin koluyla gözyaşlarını silerek.

"Sevgili dostlarım," dedi Oz, "size yalvarırım, bu küçük şeylerden söz etmeyin. Beni düşünün; sırrım ortaya çıktığı için ne korkunç bir belanın içindeyim."

"Senin sahtekâr olduğunu başka kimse bilmiyor mu?" diye sordu Dorothy.

"Siz dördünüzden ve benden başka kimse bilmiyor," diye cevap verdi Oz. "Herkesi o kadar uzun zamandır kandırıyorum ki sırrımın asla ortaya çıkmayacağını sanıyordum. Sizi Taht Odası'na almam büyük bir hataydı. Genellikle tebaamı bile görmem, bu yüzden benim korkunç bir şey olduğuma inanırlar."

"Ama anlamıyorum," dedi Dorothy şaşkınlıkla. "Bana nasıl kocaman bir Baş olarak göründünüz?"

"O benim numaralarımdan biriydi," diye cevap verdi Oz. "Lütfen bu taraftan gelin, size hepsini anlatayım."

Taht Odası'nın arkasındaki küçük bir bölmeye götürdü onları; hepsi peşinden gittiler. Bir köşeyi gösterdi; orada kat kat kâğıttan yapılmış, yüzü özenle boyanmış o kocaman Baş yatıyordu.

"Bunu tavana bir telle asmıştım," dedi Oz. "Ben paravanın arkasında durup bir ip çekiyordum, gözler kıpırdasın, ağız açılsın diye."

"Peki ya ses?" diye sordu kız.

"Ah, ben vantrilokum," dedi küçük adam. "Sesimi istediğim yere aktarabilirim, sen de sesin Baş'tan geldiğini sandın. İşte sizi kandırmak için kullandığım öteki şeyler." Korkuluğa güzel Hanım gibi göründüğünde giydiği elbiseyi ve maskeyi gösterdi. Teneke Oduncu da korkunç Canavar'ının, yanları dışarı doğru dursun diye içine çıtalar konmuş, birbirine dikilmiş bir yığın postan başka bir şey olmadığını gördü. Ateş Topu'na gelince, sahte Büyücü onu da tavandan asmıştı. Aslında bir pamuk yumağıydı, ama üstüne yağ dökülünce şiddetle yanıyordu.

"Gerçekten," dedi Korkuluk, "böyle bir sahtekâr olduğun için kendinden utanmalısın."

"Utanıyorum, gerçekten utanıyorum," diye cevap verdi küçük adam hüzünle, "ama yapabileceğim tek şey buydu. Lütfen oturun, bir sürü sandalye var; size hikâyemi anlatayım."

Böylece oturdular ve o şu hikâyeyi anlatırken dinlediler.

"Omaha'da doğdum..."

"Aa, orası Kansas'a pek uzak değil ki!" diye bağırdı Dorothy.

"Değil, ama buraya daha uzak," dedi adam, başını ona üzgün üzgün sallayarak. "Büyüyünce vantrilok oldum, bu konuda büyük bir usta tarafından çok iyi yetiştirildim. Her türlü kuşun ya da hayvanın taklidini yapabilirim." Burada öyle bir kedi yavrusu gibi miyavladı ki Toto kulaklarını dikip yavrunun nerede olduğunu görmek için her yere bakındı. "Bir süre sonra," diye devam etti Oz, "bundan sıkıldım ve balonla gösteri yapmaya başladım."

"O ne demek?" diye sordu Dorothy.

"Sirk günü balonla göğe yükselen, böylece kalabalığı toplayıp onları sirki görmek için para ödemeye çeken adam," diye açıkladı.

"Ha," dedi kız, "biliyorum."

"İşte bir gün balonla yükseldim ve halatlar dolandı, bir türlü yeniden inemedim. Balon bulutların ta üstüne çıktı, o kadar yükseğe ki bir hava akımına kapılıp kilometrelerce, kilometrelerce uzağa sürüklendi. Bir gün bir gece havada yol aldım; ikinci günün sabahı uyandığımda balonun tuhaf ve güzel bir ülkenin üstünde süzüldüğünü gördüm.

"Balon yavaş yavaş indi ve hiç canım yanmadı. Ama kendimi tuhaf bir halkın ortasında buldum; beni bulutlardan gelirken görünce büyük bir Büyücü olduğumu sandılar. Elbette öyle sanmalarına izin verdim, çünkü benden korkuyorlardı ve ne istersem yapacaklarına söz veriyorlardı.

"Sırf eğlenmek ve bu iyi insanları meşgul etmek için onlara bu şehri ve sarayımı yapmalarını emrettim; hepsini isteyerek ve güzelce yaptılar. Sonra, ülke bu kadar yeşil ve güzel olduğuna göre buraya Zümrüt Şehir diyeyim, diye düşündüm; adı daha iyi uysun diye de bütün halka yeşil gözlükler taktım, böylece gördükleri her şey yeşil oldu."

"Ama burada her şey yeşil değil mi?" diye sordu Dorothy.

"Başka herhangi bir şehirden daha yeşil değil," diye cevap verdi Oz, "ama yeşil gözlük takınca gördüğün her şey sana elbette yeşil görünür. Zümrüt Şehir çok uzun yıllar önce yapıldı, çünkü balon beni buraya getirdiğinde gençtim, şimdiyse çok yaşlı bir adamım. Ama halkım gözlerinde o kadar uzun zamandır yeşil gözlük taşıyor ki çoğu burasının gerçekten bir Zümrüt Şehir olduğunu sanıyor; hem burası kesinlikle güzel bir yer, mücevherler, değerli madenler ve insanı mutlu etmek için gereken her güzel şeyle dolu. Halka iyi davrandım, onlar da beni seviyor; ama bu saray yapıldığından beri kendimi içeri kapattım ve hiçbirini görmek istemedim.

"En büyük korkularımdan biri Cadılardı, çünkü benim hiçbir sihirli gücüm olmadığı halde Cadıların gerçekten harika şeyler yapabildiğini çok geçmeden öğrendim. Bu ülkede dört Cadı vardı; Kuzey'de, Güney'de, Doğu'da ve Batı'da yaşayan halkları yönetiyorlardı. Neyse ki Kuzey'in ve Güney'in Cadıları iyiydi, bana zarar vermeyeceklerini biliyordum; ama Doğu'nun ve Batı'nın Cadıları korkunç derecede kötüydü; benim kendilerinden daha güçlü olduğumu sanmasalardı beni kesinlikle yok ederlerdi. Bu yüzden yıllarca onların ölümcül korkusu içinde yaşadım; evinin Doğu'nun Kötü Cadısı'nın üstüne düştüğünü duyduğumda ne kadar sevindiğimi tahmin edebilirsin. Bana geldiğinde, yeter ki öteki Cadı'yı ortadan kaldır diye her şeye söz vermeye razıydım; ama şimdi onu erittiğine göre, söylemekten utanıyorum, sözlerimi tutamam."

"Bence çok kötü bir adamsın," dedi Dorothy.

"Yok, yavrum; ben aslında çok iyi bir adamım, ama çok kötü bir Büyücüyüm, bunu kabul etmeliyim."

"Bana beyin veremez misin?" diye sordu Korkuluk.

"Sana beyin gerekmez. Her gün bir şey öğreniyorsun. Bir bebeğin beyni vardır ama pek bir şey bilmez. Bilgi getiren tek şey deneyimdir; dünyada ne kadar uzun kalırsan o kadar çok deneyim kazanırsın."

"Bunların hepsi doğru olabilir," dedi Korkuluk, "ama bana beyin vermezsen çok mutsuz olacağım."

Sahte Büyücü ona dikkatle baktı.

"Peki," dedi iç geçirerek, "dediğim gibi pek büyücü sayılmam; ama yarın sabah yanıma gelirsen kafanı beyinle doldururum. Gerçi onları nasıl kullanacağını sana söyleyemem; bunu kendin bulmalısın."

"Ah, teşekkür ederim, teşekkür ederim!" diye bağırdı Korkuluk. "Onları kullanmanın bir yolunu bulurum, hiç merak etme!"

"Peki ya benim cesaretim?" diye sordu Aslan kaygıyla.

"Senin bol bol cesaretin var, eminim," diye cevap verdi Oz. "Senin tek ihtiyacın kendine güvenmek. Tehlikeyle karşılaştığında korkmayan hiçbir canlı yoktur. Gerçek cesaret, korkarken tehlikeyle yüzleşmektir; o türden cesaret de sende bol bol var."

"Belki vardır, ama yine de korkuyorum," dedi Aslan. "İnsana korktuğunu unutturan türden bir cesaret vermezsen gerçekten çok mutsuz olacağım."

"Pekâlâ, yarın sana o türden bir cesaret vereceğim," diye cevap verdi Oz.

"Peki ya benim kalbim?" diye sordu Teneke Oduncu.

"Ona gelince," diye cevap verdi Oz, "bence kalp istemekle yanılıyorsun. Kalp çoğu insanı mutsuz eder. Bir bilsen, kalbin olmadığı için şanslısın."

"Bu bir görüş meselesi olsa gerek," dedi Teneke Oduncu. "Bana gelince, kalbi verirsen bütün mutsuzluğa hiç sızlanmadan katlanırım."

"Pekâlâ," diye cevap verdi Oz uysalca. "Yarın yanıma gel, bir kalbin olacak. Bunca yıl Büyücü rolü oynadım; bu rolü biraz daha sürdürsem de olur."

"Peki şimdi," dedi Dorothy, "ben Kansas'a nasıl döneceğim?"

"Bunu düşünmemiz gerekecek," diye cevap verdi küçük adam. "Meseleyi düşünmem için bana iki üç gün ver, seni çölün öbür yanına taşımanın bir yolunu bulmaya çalışayım. Bu arada hepiniz benim konuğum olarak ağırlanacaksınız; sarayda yaşadığınız sürece halkım size hizmet edecek ve en küçük isteğinize uyacak. Yardımımın karşılığında, değeri ne kadarsa artık, istediğim tek bir şey var. Sırrımı saklamalı ve kimseye sahtekâr olduğumu söylememelisiniz."

Öğrendiklerini kimseye söylememeyi kabul ettiler ve keyifle odalarına döndüler. Dorothy bile, kendi deyişiyle "Büyük ve Korkunç Sahtekâr"ın onu Kansas'a geri göndermenin bir yolunu bulacağını umuyordu; bulursa ona her şeyi bağışlamaya hazırdı.$kitap$, 1179) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 15, $kitap$XVI. Büyük Sahtekârın Sihir Sanatı$kitap$, $kitap$Ertesi sabah Korkuluk arkadaşlarına şöyle dedi:

"Beni tebrik edin. Sonunda beynimi almak için Oz'a gidiyorum. Döndüğümde öteki insanlar gibi olacağım."

"Ben seni hep olduğun gibi sevdim," dedi Dorothy saflıkla.

"Bir Korkuluğu sevmen çok incelik," diye cevap verdi Korkuluk. "Ama yeni beynimin üreteceği muhteşem düşünceleri duyunca bana daha da çok değer vereceksin, eminim." Sonra hepsiyle neşeli bir sesle vedalaşıp Taht Odası'na gitti ve kapıyı tıklattı.

"Gir," dedi Oz.

Korkuluk içeri girdi ve küçük adamı pencerenin yanında oturmuş, derin düşüncelere dalmış buldu.

"Beynimi almaya geldim," dedi Korkuluk, biraz tedirgin.

"Ah, evet; şu sandalyeye otur lütfen," diye cevap verdi Oz. "Başını çıkardığım için beni bağışlamalısın, ama beynini yerli yerine koymak için bunu yapmak zorundayım."

"Hiç önemli değil," dedi Korkuluk. "Yerine geri taktığında daha iyi bir baş olacaksa başımı çıkarmakta serbestsin."

Böylece Büyücü onun başını çözüp samanı boşalttı. Sonra arka odaya girip bir ölçek kepek aldı ve onu bir sürü toplu iğne ve dikiş iğnesiyle karıştırdı. Hepsini iyice çalkaladıktan sonra Korkuluğun başının üst kısmını bu karışımla doldurdu; yerinde dursun diye de geri kalan boşluğu samanla doldurdu.

Korkuluğun başını yeniden gövdesine tutturunca ona şöyle dedi: "Bundan böyle büyük bir adam olacaksın, çünkü sana bir sürü yepyeni, kepekten beyin verdim."

Korkuluk en büyük dileğinin gerçekleşmesinden hem memnun hem de gururluydu; Oz'a candan teşekkür ettikten sonra arkadaşlarının yanına döndü.

Dorothy ona merakla baktı. Başı beyinden dolayı tepesinde epeyce şişkinleşmişti.

"Nasıl hissediyorsun?" diye sordu.

"Gerçekten bilge hissediyorum," diye cevap verdi Korkuluk ciddiyetle. "Beynime alışınca her şeyi bileceğim."

"O iğneler kafandan neden dışarı çıkıyor?" diye sordu Teneke Oduncu.

"Zekâsının keskin olduğunun kanıtı," dedi Aslan.

"Eh, ben de gidip Oz'dan kalbimi almalıyım," dedi Oduncu. Böylece Taht Odası'na yürüyüp kapıyı çaldı.

"Gir," diye seslendi Oz; Oduncu içeri girip, "Kalbimi almaya geldim," dedi.

"Pekâlâ," diye cevap verdi küçük adam. "Ama kalbini doğru yere koyabilmek için göğsünde bir delik açmam gerekecek. Umarım canın yanmaz."

"Yok, hayır," diye cevap verdi Oduncu. "Hiç hissetmem."

Böylece Oz bir tenekeci makası getirip Teneke Oduncu'nun göğsünün sol tarafında küçük, kare bir delik açtı. Sonra bir çekmeceli dolaba gidip baştan aşağı ipekten yapılmış, içi talaşla doldurulmuş güzel bir kalp çıkardı.

"Ne güzel, değil mi?" diye sordu.

"Gerçekten öyle!" diye cevap verdi çok memnun olan Oduncu. "Ama iyi bir kalp mi?"

"Ah, hem de nasıl!" diye cevap verdi Oz. Kalbi Oduncunun göğsüne yerleştirdi, sonra teneke kareyi yerine koyup kesildiği yerden düzgünce lehimledi.

"İşte," dedi, "artık herkesin gurur duyabileceği bir kalbin var. Göğsüne yama yapmak zorunda kaldığım için üzgünüm, ama gerçekten başka çaresi yoktu."

"Yamayı boş ver," diye haykırdı mutlu Oduncu. "Sana çok minnettarım, iyiliğini asla unutmayacağım."

"Lafını bile etme," diye cevap verdi Oz.

Sonra Teneke Oduncu arkadaşlarının yanına döndü; onlar da bu güzel talihi için ona her türlü mutluluğu dilediler.

Şimdi Aslan Taht Odası'na yürüyüp kapıyı çaldı.

"Gir," dedi Oz.

"Cesaretimi almaya geldim," dedi Aslan, odaya girerken.

"Pekâlâ," diye cevap verdi küçük adam, "hemen getiriyorum."

Bir dolaba gidip yüksek bir rafa uzandı ve kare biçimli yeşil bir şişe indirdi; içindekini güzelce oyulmuş, yeşil yaldızlı bir kaseye boşalttı. Kaseyi, beğenmemiş gibi koklayan Korkak Aslan'ın önüne koyarak Büyücü şöyle dedi:

"İç."

"Nedir bu?" diye sordu Aslan.

"Şey," diye cevap verdi Oz, "içinde olsaydı cesaret olurdu. Biliyorsun tabii, cesaret her zaman insanın içindedir; bu yüzden sen bunu yutana kadar buna gerçekten cesaret denemez. O yüzden bir an önce içmeni tavsiye ederim."

Aslan daha fazla duraksamadı ve kase boşalana kadar içti.

"Şimdi nasıl hissediyorsun?" diye sordu Oz.

"Cesaret dolu," diye cevap verdi Aslan ve güzel talihini anlatmak için sevinçle arkadaşlarının yanına döndü.

Kendi başına kalan Oz, Korkuluğa, Teneke Oduncu'ya ve Aslan'a tam da istediklerini sandıkları şeyi vermekteki başarısını düşünerek gülümsedi. "Herkesin yapılamayacağını bildiği şeyleri bütün bu insanlar bana yaptırmaya kalkınca," dedi, "sahtekâr olmaktan nasıl kurtulayım? Korkuluğu, Aslan'ı ve Oduncuyu mutlu etmek kolaydı, çünkü her şeyi yapabileceğimi hayal ediyorlardı. Ama Dorothy'yi Kansas'a geri taşımak için hayal gücünden fazlası gerekecek; bunun nasıl yapılabileceğini ben de bilmiyorum, orası kesin."$kitap$, 395) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 16, $kitap$XVII. Balon Nasıl Uçuruldu$kitap$, $kitap$Dorothy üç gün boyunca Oz'dan hiçbir haber alamadı. Arkadaşlarının hepsi gayet mutlu ve hallerinden memnun olsa da bunlar küçük kız için hüzünlü günlerdi. Korkuluk onlara kafasında harika düşünceler olduğunu söylüyordu; ama ne olduklarını söylemiyordu, çünkü onları kendisinden başka kimsenin anlayamayacağını biliyordu. Teneke Oduncu yürürken kalbinin göğsünde tıngırdadığını hissediyordu; Dorothy'ye, kalbinin etten yapıldığı zamanlarda sahip olduğu kalpten daha iyi ve daha şefkatli olduğunu keşfettiğini söyledi. Aslan da dünyada hiçbir şeyden korkmadığını, bir orduyla ya da bir düzine yırtıcı Kalidahla seve seve yüzleşeceğini söylüyordu.

Böylece küçük kafilenin her biri halinden memnundu; Kansas'a dönmeyi her zamankinden daha çok özleyen Dorothy hariç.

Dördüncü gün, kızın büyük sevincine, Oz onu çağırttı; Dorothy Taht Odası'na girince onu güler yüzle karşıladı:

"Otur, yavrum; sanırım seni bu ülkeden çıkarmanın yolunu buldum."

"Kansas'a geri mi?" diye sordu kız hevesle.

"Şey, Kansas'tan emin değilim," dedi Oz, "çünkü ne tarafta olduğuna dair en ufak bir fikrim yok. Ama yapılacak ilk iş çölü geçmek; ondan sonra evinin yolunu bulmak kolay olmalı."

"Çölü nasıl geçebilirim?" diye sordu kız.

"Bak, ne düşündüğümü sana anlatayım," dedi küçük adam. "Görüyorsun ya, ben bu ülkeye bir balonla geldim. Sen de havadan geldin, bir kasırga tarafından taşınarak. Bu yüzden çölü geçmenin en iyi yolunun havadan olacağına inanıyorum. Bir kasırga yaratmak benim gücümün çok ötesinde; ama meseleyi düşünüp taşındım ve bir balon yapabileceğime inanıyorum."

"Nasıl?" diye sordu Dorothy.

"Balon," dedi Oz, "ipekten yapılır, içindeki gaz kaçmasın diye de ipek tutkalla kaplanır. Sarayda bol bol ipek var, bu yüzden balonu yapmak hiç zor olmayacak. Ama bütün bu ülkede balonu doldurup uçuracak gaz yok."

"Uçmazsa," dedi Dorothy, "bizim hiçbir işimize yaramaz."

"Doğru," diye cevap verdi Oz. "Ama onu uçurmanın başka bir yolu var, o da sıcak havayla doldurmak. Sıcak hava gaz kadar iyi değildir, çünkü hava soğursa balon çöle iner ve kayboluruz."

"Kayboluruz mu!" diye haykırdı kız. "Siz de benimle mi geliyorsunuz?"

"Evet, elbette," diye cevap verdi Oz. "Böyle bir sahtekâr olmaktan bıktım. Bu saraydan dışarı çıksam halkım çok geçmeden benim Büyücü olmadığımı anlar, sonra da onları kandırdığım için bana kızarlar. Bu yüzden bütün gün bu odalara kapanıp kalmak zorundayım, bu da insanı bıktırıyor. Seninle Kansas'a dönüp yeniden bir sirkte çalışmayı çok daha çok isterim."

"Yol arkadaşlığınızdan memnun olurum," dedi Dorothy.

"Teşekkür ederim," diye cevap verdi Oz. "Şimdi ipeği birbirine dikmeme yardım edersen balonumuz üzerinde çalışmaya başlarız."

Böylece Dorothy bir iğne iplik aldı; Oz ipek şeritleri uygun biçimde kestikçe kız onları düzgünce birbirine dikti. Önce açık yeşil bir ipek şerit, sonra koyu yeşil bir şerit, sonra da zümrüt yeşili bir şerit geldi; çünkü Oz balonu etraflarındaki rengin farklı tonlarında yapmaya heveslenmişti. Bütün şeritleri birbirine dikmek üç gün sürdü, ama bittiğinde altı metreden uzun, yeşil ipekten kocaman bir torbaları olmuştu.

Sonra Oz onu hava geçirmesin diye içinden ince bir kat tutkalla boyadı; ardından balonun hazır olduğunu ilan etti.

"Ama içine binecek bir sepetimiz olmalı," dedi. Böylece yeşil bıyıklı askeri büyük bir çamaşır sepeti almaya gönderdi ve sepeti birçok halatla balonun altına bağladı.

Her şey hazır olunca Oz halkına, bulutlarda yaşayan büyük bir Büyücü kardeşini ziyarete gideceğini bildirdi. Haber şehirde hızla yayıldı ve herkes bu harika manzarayı görmeye geldi.

Oz balonun sarayın önüne çıkarılmasını emretti; insanlar ona büyük bir merakla baktılar. Teneke Oduncu kocaman bir yığın odun kesmişti; şimdi onlarla bir ateş yaktı; Oz da ateşten yükselen sıcak hava ipek torbaya dolsun diye balonun ağzını ateşin üstünde tuttu. Balon yavaş yavaş şişip havaya yükseldi, sonunda sepet ancak yere değecek kadar kaldı.

Sonra Oz sepete bindi ve bütün halka yüksek sesle şöyle dedi:

"Şimdi bir ziyarete gidiyorum. Ben yokken sizi Korkuluk yönetecek. Bana nasıl itaat ediyorsanız ona da öyle itaat etmenizi emrediyorum."

Balon artık onu yere bağlayan halatı sertçe çekiştiriyordu, çünkü içindeki hava sıcaktı; bu da onu dışarıdaki havadan o kadar hafif yapıyordu ki göğe yükselmek için var gücüyle çekiyordu.

"Gel, Dorothy!" diye bağırdı Büyücü. "Acele et, yoksa balon uçup gidecek."

"Toto'yu hiçbir yerde bulamıyorum," diye cevap verdi küçük köpeğini geride bırakmak istemeyen Dorothy. Toto bir kedi yavrusuna havlamak için kalabalığın içine dalmıştı; Dorothy sonunda onu buldu. Kucağına alıp baloya doğru koştu.

Birkaç adım kalmıştı, Oz da sepete binmesine yardım etmek için ellerini uzatmıştı ki, çat! diye halatlar koptu ve balon Dorothy'siz havaya yükseldi.

"Geri gelin!" diye çığlık attı kız. "Ben de gitmek istiyorum!"

"Geri gelemem, yavrum," diye seslendi Oz sepetten. "Hoşça kal!"

"Hoşça kalın!" diye bağırdı herkes; bütün gözler, Büyücü'nün sepetin içinde her an göğe biraz daha yükseldiği yukarıya çevrildi.

Ve bu, hiçbirinin Harika Büyücü Oz'u son görüşü oldu; gerçi kim bilir, belki de Omaha'ya sağ salim varmıştır ve şimdi oradadır. Ama halk onu sevgiyle andı ve birbirlerine şöyle dediler:

"Oz her zaman dostumuzdu. Buradayken bize bu güzel Zümrüt Şehir'i yaptı, şimdi gittiğinde de bizi yönetsin diye Bilge Korkuluğu bıraktı."

Yine de günlerce Harika Büyücü'nün kaybının yasını tuttular ve teselli bulamadılar.$kitap$, 471) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 17, $kitap$XVIII. Güney'e Doğru$kitap$, $kitap$Dorothy Kansas'taki evine yeniden dönme umudunun uçup gitmesine acı acı ağladı; ama her şeyi düşünüp taşınınca balonla göğe yükselmediğine sevindi. Oz'u kaybettiği için de üzülüyordu, arkadaşları da öyle.

Teneke Oduncu yanına gelip şöyle dedi:

"Bana güzel kalbimi veren adamın yasını tutmasam gerçekten nankörlük etmiş olurum. Oz gittiği için biraz ağlamak isterim, tabii sen paslanmayayım diye gözyaşlarımı silme inceliğini gösterirsen."

"Memnuniyetle," diye cevap verdi Dorothy ve hemen bir havlu getirdi. Sonra Teneke Oduncu birkaç dakika ağladı; Dorothy gözyaşlarını dikkatle izleyip havluyla sildi. Oduncu ağlamayı bitirince ona içtenlikle teşekkür etti ve bir kaza olmasın diye mücevherli yağdanlığıyla kendini iyice yağladı.

Korkuluk artık Zümrüt Şehir'in yöneticisiydi; bir Büyücü olmasa da halk onunla gurur duyuyordu. "Çünkü," diyorlardı, "bütün dünyada içi doldurulmuş bir adam tarafından yönetilen başka bir şehir yok." Bildikleri kadarıyla da tamamen haklıydılar.

Balonun Oz'la birlikte yükseldiği günün ertesi sabahı dört yolcu Taht Odası'nda buluşup durumu konuştular. Korkuluk büyük tahtta oturdu, ötekiler de saygıyla önünde durdular.

"O kadar da talihsiz değiliz," dedi yeni yönetici, "çünkü bu saray ve Zümrüt Şehir bizim, canımız ne isterse yapabiliriz. Kısa süre önce bir çiftçinin mısır tarlasında bir direğin tepesinde olduğumu, şimdi de bu güzel şehrin yöneticisi olduğumu düşününce halimden tamamen memnunum."

"Ben de," dedi Teneke Oduncu, "yeni kalbimden çok memnunum; aslında bütün dünyada istediğim tek şey de oydu."

"Bana gelince, şimdiye kadar yaşamış her hayvan kadar, hatta onlardan daha cesur olduğumu bilmek bana yetiyor," dedi Aslan alçakgönüllülükle.

"Dorothy de Zümrüt Şehir'de yaşamaya razı olsa," diye devam etti Korkuluk, "hep birlikte mutlu olabilirdik."

"Ama ben burada yaşamak istemiyorum," diye bağırdı Dorothy. "Kansas'a gitmek, Em Teyze'yle Henry Amca'yla yaşamak istiyorum."

"Peki o zaman ne yapılabilir?" diye sordu Oduncu.

Korkuluk düşünmeye karar verdi ve öyle sıkı düşündü ki toplu iğneler ve dikiş iğneleri beyninden dışarı fırlamaya başladı. Sonunda şöyle dedi:

"Neden Kanatlı Maymunları çağırıp seni çölün öbür yanına taşımalarını istemiyorsun?"

"Bunu hiç düşünmemiştim!" dedi Dorothy sevinçle. "Tam da gereken şey. Hemen gidip Altın Başlığı getireyim."

Başlığı Taht Odası'na getirince sihirli sözleri söyledi; çok geçmeden Kanatlı Maymunlar bölüğü açık pencereden uçarak içeri girip yanında durdu.

"Bizi ikinci kez çağırıyorsun," dedi Maymun Kral, küçük kızın önünde eğilerek. "Ne istiyorsun?"

"Benimle Kansas'a uçmanızı istiyorum," dedi Dorothy.

Ama Maymun Kral başını iki yana salladı.

"Bu olamaz," dedi. "Biz yalnızca bu ülkeye aitiz, buradan ayrılamayız. Kansas'ta bugüne kadar hiç Kanatlı Maymun olmadı, sanırım hiç olmayacak da, çünkü onlar oraya ait değil. Sana elimizden gelen her şekilde hizmet etmekten mutluluk duyarız, ama çölü geçemeyiz. Hoşça kal."

Ve bir kez daha eğilerek Maymun Kral kanatlarını açtı ve bütün bölüğü peşinde, pencereden uçup gitti.

Dorothy hayal kırıklığından ağlayacak gibiydi. "Altın Başlığın büyüsünü boşu boşuna harcadım," dedi, "çünkü Kanatlı Maymunlar bana yardım edemiyor."

"Gerçekten çok yazık!" dedi yufka yürekli Oduncu.

Korkuluk yine düşünüyordu; başı öyle korkunç şişmişti ki Dorothy patlayacağından korktu.

"Yeşil bıyıklı askeri çağırıp ona danışalım," dedi.

Böylece asker çağrıldı; Taht Odası'na çekinerek girdi, çünkü Oz yaşarken kapıdan öteye geçmesine hiç izin verilmezdi.

"Bu küçük kız," dedi Korkuluk askere, "çölü geçmek istiyor. Bunu nasıl yapabilir?"

"Bilemem," diye cevap verdi asker, "çünkü belki Oz'un kendisi dışında çölü hiç kimse geçmedi."

"Bana yardım edebilecek hiç kimse yok mu?" diye sordu Dorothy içtenlikle.

"Glinda edebilir," diye önerdi asker.

"Glinda kim?" diye sordu Korkuluk.

"Güney'in Cadısı. Bütün Cadıların en güçlüsüdür ve Kuadlingleri yönetir. Üstelik kalesi çölün kıyısında duruyor, bu yüzden çölü geçmenin bir yolunu biliyor olabilir."

"Glinda İyi bir Cadı, değil mi?" diye sordu çocuk.

"Kuadlingler onun iyi olduğunu düşünüyor," dedi asker, "herkese de iyi davranır. Duyduğuma göre Glinda, yaşadığı onca yıla rağmen genç kalmayı bilen güzel bir kadınmış."

"Onun kalesine nasıl gidebilirim?" diye sordu Dorothy.

"Yol dosdoğru Güney'e gidiyor," diye cevap verdi asker, "ama yolcular için tehlikelerle dolu olduğu söylenir. Ormanlarda yabani hayvanlar var, bir de yabancıların ülkelerinden geçmesinden hoşlanmayan tuhaf bir insan soyu. Bu yüzden Kuadlinglerden hiçbiri Zümrüt Şehir'e gelmez."

Sonra asker yanlarından ayrıldı ve Korkuluk şöyle dedi:

"Görünüşe göre, tehlikelere rağmen Dorothy'nin yapabileceği en iyi şey Güney Ülkesi'ne gidip Glinda'dan yardım istemek. Çünkü Dorothy burada kalırsa elbette Kansas'a asla dönemez."

"Yine düşünmüş olmalısın," dedi Teneke Oduncu.

"Düşündüm," dedi Korkuluk.

"Ben Dorothy'yle gideceğim," dedi Aslan, "çünkü şehrinizden bıktım, ormanları ve kırları yeniden özlüyorum. Ne de olsa ben aslında yabani bir hayvanım. Üstelik Dorothy'nin onu koruyacak birine ihtiyacı olacak."

"Doğru," diye katıldı Oduncu. "Baltam onun işine yarayabilir; bu yüzden ben de onunla Güney Ülkesi'ne gideceğim."

"Ne zaman yola çıkıyoruz?" diye sordu Korkuluk.

"Sen de mi geliyorsun?" diye sordular şaşkınlıkla.

"Elbette. Dorothy olmasaydı asla beynim olmazdı. Beni mısır tarlasındaki direkten o indirdi ve Zümrüt Şehir'e getirdi. Yani bütün bu şansımı ona borçluyum; o Kansas'a temelli dönmek için yola çıkana kadar onu asla bırakmayacağım."

"Teşekkür ederim," dedi Dorothy minnetle. "Hepiniz bana çok iyi davranıyorsunuz. Ama bir an önce yola çıkmak isterim."

"Yarın sabah gideriz," diye karşılık verdi Korkuluk. "O halde şimdi hepimiz hazırlanalım, çünkü uzun bir yolculuk olacak."$kitap$, 502) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 18, $kitap$XIX. Savaşçı Ağaçların Saldırısı$kitap$, $kitap$Ertesi sabah Dorothy güzel yeşil kızı öperek onunla vedalaştı; hepsi de kapıya kadar onlarla yürüyen yeşil bıyıklı askerle tokalaştılar. Kapı Bekçisi onları yeniden görünce, güzel şehirden ayrılıp yeni belalara atılabilmelerine çok şaştı. Ama hemen gözlüklerinin kilidini açıp onları yeşil sandığa geri koydu ve yanlarına bir sürü iyi dilek kattı.

"Artık bizim yöneticimizsin," dedi Korkuluğa, "bu yüzden bir an önce yanımıza dönmelisin."

"Elimden gelirse mutlaka dönerim," diye cevap verdi Korkuluk, "ama önce Dorothy'nin evine dönmesine yardım etmeliyim."

Dorothy iyi huylu Bekçi'ye son kez veda ederken şöyle dedi:

"Güzel şehrinizde bana çok iyi davranıldı, herkes bana karşı iyi kalpliydi. Ne kadar minnettar olduğumu size anlatamam."

"Anlatmaya çalışma, yavrum," diye cevap verdi Bekçi. "Seni yanımızda tutmak isterdik, ama Kansas'a dönmek istiyorsan umarım bir yolunu bulursun." Sonra dış surun kapısını açtı; dışarı yürüyüp yolculuklarına başladılar.

Dostlarımız yüzlerini Güney Ülkesi'ne çevirdiklerinde güneş parlak parlak ışıyordu. Hepsinin keyfi yerindeydi; birlikte gülüp sohbet ediyorlardı. Dorothy bir kez daha evine dönme umuduyla dolmuştu; Korkuluk ile Teneke Oduncu da ona yardımları dokunabileceği için seviniyorlardı. Aslan'a gelince, temiz havayı zevkle kokluyor, yeniden kırlarda olmanın saf sevinciyle kuyruğunu bir o yana bir bu yana sallıyordu; Toto ise etraflarında koşturup güveleri ve kelebekleri kovalıyor, durmadan neşeyle havlıyordu.

"Şehir hayatı bana hiç yaramıyor," dedi Aslan, çevik adımlarla yürürlerken. "Orada yaşadığımdan beri epey zayıfladım; şimdi öteki hayvanlara ne kadar cesur olduğumu göstermek için fırsat kolluyorum."

Şimdi dönüp Zümrüt Şehir'e son bir kez baktılar. Görebildikleri tek şey yeşil surların ardında bir yığın kule ve çan kulesi, her şeyin çok üstünde de Oz'un sarayının sivri tepeleri ve kubbesiydi.

"Ne de olsa Oz o kadar da kötü bir Büyücü değildi," dedi Teneke Oduncu, kalbinin göğsünde tıngırdadığını hissederken.

"Bana beyin vermeyi bildi, hem de çok iyi bir beyin," dedi Korkuluk.

"Oz bana verdiği cesaretten kendisi de bir yudum alsaydı," diye ekledi Aslan, "cesur bir adam olurdu."

Dorothy hiçbir şey söylemedi. Oz ona verdiği sözü tutmamıştı, ama elinden geleni yapmıştı; bu yüzden onu bağışladı. Kendisinin dediği gibi, kötü bir Büyücü olsa da iyi bir adamdı.

İlk günün yolculuğu Zümrüt Şehir'in her yanına uzanan yeşil çayırların ve parlak çiçeklerin arasından geçti. O gece üstlerinde yıldızlardan başka hiçbir şey olmadan çimenlerin üstünde uyudular; gerçekten de çok iyi dinlendiler.

Sabah sık bir ormana varana kadar yol aldılar. Etrafından dolaşmanın hiçbir yolu yoktu, çünkü göz alabildiğine sağa sola uzanıyor gibiydi; üstelik kaybolmaktan korktukları için yolculuklarının yönünü değiştirmeye de cesaret edemediler. Bu yüzden ormana girmenin en kolay olacağı yeri aradılar.

En önde giden Korkuluk sonunda dalları o kadar geniş yayılmış büyük bir ağaç buldu ki kafilenin altından geçmesine yetecek yer vardı. Böylece ağaca doğru yürüdü; ama tam ilk dalların altına geldiğinde dallar aşağı eğilip etrafına sarıldı; bir sonraki dakika yerden kaldırılıp tepetaklak yol arkadaşlarının arasına fırlatıldı.

Bu Korkuluğun canını yakmadı, ama onu şaşırttı; Dorothy onu kaldırdığında epeyce sersemlemiş görünüyordu.

"Ağaçların arasında başka bir boşluk var," diye seslendi Aslan.

"Önce ben deneyeyim," dedi Korkuluk, "çünkü oraya buraya fırlatılmak benim canımı yakmaz." Bunu söylerken başka bir ağaca doğru yürüdü, ama onun dalları da hemen onu yakalayıp geri fırlattı.

"Bu çok tuhaf," diye haykırdı Dorothy. "Ne yapacağız?"

"Ağaçlar bizimle savaşıp yolculuğumuzu durdurmaya karar vermiş gibi," dedi Aslan.

"Sanırım ben kendim deneyeceğim," dedi Oduncu ve baltasını omzuna alıp Korkuluğa öyle kaba davranan ilk ağaca doğru yürüdü. Büyük bir dal onu yakalamak için aşağı eğilince Oduncu dala öyle şiddetle balta vurdu ki onu ikiye ayırdı. Ağaç hemen sanki acı çekiyormuş gibi bütün dallarını sallamaya başladı; Teneke Oduncu da altından sağ salim geçti.

"Haydi gelin!" diye bağırdı ötekilere. "Çabuk olun!" Hepsi ileri koşup ağacın altından zarar görmeden geçtiler; Toto hariç; onu küçük bir dal yakaladı ve uluyana kadar salladı. Ama Oduncu dalı hemen kesip küçük köpeği kurtardı.

Ormanın öteki ağaçları onları durdurmak için hiçbir şey yapmadı; bu yüzden yalnızca ilk sıradaki ağaçların dallarını eğebildiğine, bunların muhtemelen ormanın bekçileri olduğuna ve yabancıları ormandan uzak tutmak için onlara bu harika gücün verildiğine karar verdiler.

Dört yolcu ağaçların arasında rahatça yürüyüp ormanın öbür kıyısına vardılar. Sonra şaşkınlıkla önlerinde beyaz porselenden yapılmış gibi görünen yüksek bir duvar buldular. Duvar bir tabağın yüzeyi gibi pürüzsüzdü ve boylarından yüksekti.

"Şimdi ne yapacağız?" diye sordu Dorothy.

"Bir merdiven yapacağım," dedi Teneke Oduncu, "çünkü duvarın üstünden tırmanıp geçmemiz gerektiği kesin."$kitap$, 429) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 19, $kitap$XX. Zarif Porselen Ülkesi$kitap$, $kitap$Oduncu ormanda bulduğu tahtalardan merdiven yaparken Dorothy uzanıp uyudu, çünkü uzun yürüyüş onu yormuştu. Aslan da uyumak için kıvrıldı, Toto da yanına uzandı.

Korkuluk çalışırken Oduncuyu seyretti ve ona şöyle dedi:

"Bu duvarın burada neden olduğunu da, neyden yapıldığını da aklım almıyor."

"Beynini dinlendir de duvarı dert etme," diye cevap verdi Oduncu. "Üstüne tırmanınca öbür tarafta ne olduğunu öğreniriz."

Bir süre sonra merdiven bitti. Biçimsiz görünüyordu, ama Teneke Oduncu sağlam olduğundan ve işlerini göreceğinden emindi. Korkuluk Dorothy'yi, Aslan'ı ve Toto'yu uyandırıp merdivenin hazır olduğunu söyledi. Merdivene önce Korkuluk tırmandı, ama öyle beceriksizdi ki Dorothy hemen arkasından gidip onu düşmekten korumak zorunda kaldı. Başını duvarın tepesinden uzatınca Korkuluk, "Vay canına!" dedi.

"Devam et," diye haykırdı Dorothy.

Böylece Korkuluk biraz daha tırmanıp duvarın tepesine oturdu; Dorothy de başını uzattı ve tıpkı Korkuluk gibi, "Vay canına!" diye bağırdı.

Sonra Toto yukarı çıktı ve hemen havlamaya başladı, ama Dorothy onu susturdu.

Ardından merdivene Aslan tırmandı, en son da Teneke Oduncu geldi; ama ikisi de duvarın üstünden bakar bakmaz, "Vay canına!" diye bağırdılar. Hepsi duvarın tepesinde yan yana oturunca aşağı baktılar ve tuhaf bir manzara gördüler.

Önlerinde, zemini büyük bir servis tabağının dibi kadar pürüzsüz, parlak ve beyaz olan geniş bir ülke uzanıyordu. Etrafa baştan aşağı porselenden yapılmış, en parlak renklere boyanmış pek çok ev serpiştirilmişti. Bu evler oldukça küçüktü; en büyüğü ancak Dorothy'nin beline kadar geliyordu. Etrafları porselen çitlerle çevrili güzel küçük ahırlar da vardı; hepsi porselenden yapılmış pek çok inek, koyun, at, domuz ve tavuk gruplar halinde ortalıkta duruyordu.

Ama hepsinden tuhafı bu acayip ülkede yaşayan insanlardı. Parlak renkli korseleri olan, elbiselerinin her yeri altın beneklerle bezeli sütçü kızlar ve çoban kızlar vardı; gümüş, altın ve mor renkli çok gösterişli elbiseler giymiş prensesler; pembe, sarı ve mavi çizgili diz pantolonları giymiş, ayakkabılarında altın tokalar olan çobanlar; başlarında mücevherli taçlar, sırtlarında kakım kürklü cüppeler ve saten yelekler olan prensler; yanaklarında yuvarlak kırmızı benekler, başlarında uzun sivri külahlar olan, fırfırlı giysili komik palyaçolar. Ve hepsinden tuhafı, bu insanların hepsi, giysilerine varana kadar porselenden yapılmıştı; öyle küçüktüler ki en uzunu bile Dorothy'nin dizini geçmiyordu.

İlk başta yolculara kimse bakmadı bile; yalnızca başı fazlasıyla büyük, küçük mor bir porselen köpek duvarın dibine gelip incecik bir sesle onlara havladı, sonra yeniden kaçıp gitti.

"Nasıl ineceğiz?" diye sordu Dorothy.

Merdiveni yukarı çekemeyecekleri kadar ağır buldular; bu yüzden Korkuluk kendini duvardan aşağı attı, ötekiler de sert zemin ayaklarını acıtmasın diye onun üstüne atladılar. Elbette başının üstüne düşüp ayaklarına iğne batırmamaya özen gösterdiler. Hepsi sağ salim inince gövdesi iyice yassılmış olan Korkuluğu kaldırdılar ve samanını vurup vurup yeniden şekle soktular.

"Öbür tarafa geçmek için bu tuhaf yerden geçmeliyiz," dedi Dorothy, "çünkü dosdoğru Güney dışında başka bir yöne gitmemiz akıllıca olmaz."

Porselen insanların ülkesinde yürümeye başladılar; ilk rastladıkları şey, porselen bir ineği sağan porselen bir sütçü kızdı. Yaklaşınca inek birden bir tekme savurdu ve tabureyi, kovayı, hatta sütçü kızın kendisini bile devirdi; hepsi büyük bir şangırtıyla porselen zemine düştü.

Dorothy ineğin bacağının kırıldığını, kovanın birkaç küçük parçaya ayrıldığını, zavallı sütçü kızın da sol dirseğinin çentildiğini görünce dehşete düştü.

"İşte!" diye bağırdı sütçü kız öfkeyle. "Bak ne yaptın! İneğimin bacağı kırıldı, onu tamirciye götürüp bacağını yeniden yapıştırtmam gerekecek. Buraya gelip ineğimi korkutmakla ne demek istiyorsun?"

"Çok üzgünüm," diye cevap verdi Dorothy. "Lütfen bizi bağışla."

Ama güzel sütçü kız cevap veremeyecek kadar kızgındı. Somurtarak bacağı yerden aldı ve zavallı hayvan üç bacağının üstünde topallarken ineğini alıp götürdü. Giderken çentilmiş dirseğini yanına bastırarak beceriksiz yabancılara omzunun üstünden sitemli bakışlar fırlatıp durdu.

Dorothy bu kazaya çok üzüldü.

"Burada çok dikkatli olmalıyız," dedi iyi kalpli Oduncu, "yoksa bu güzel küçük insanlara bir daha asla iyileşemeyecekleri şekilde zarar verebiliriz."

Biraz ileride Dorothy son derece güzel giyinmiş genç bir Prensesle karşılaştı; Prenses yabancıları görünce olduğu yerde durdu ve kaçmaya başladı.

Dorothy Prensesi daha yakından görmek istiyordu, bu yüzden arkasından koştu. Ama porselen kız bağırdı:

"Kovalama beni! Kovalama beni!"

Öyle korkmuş, incecik bir sesi vardı ki Dorothy durup, "Neden?" dedi.

"Çünkü," diye cevap verdi Prenses, o da güvenli bir mesafede durarak, "koşarsam düşüp kırılabilirim."

"Ama tamir edilemez misin?" diye sordu kız.

"Ah, edilebilirim; ama biliyorsun, insan tamir edildikten sonra asla eskisi kadar güzel olmaz," diye cevap verdi Prenses.

"Herhalde olmaz," dedi Dorothy.

"Mesela şu Şakacı Bey var, palyaçolarımızdan biri," diye devam etti porselen hanım, "hep başının üstünde durmaya çalışır. O kadar sık kırılmış ki yüz yerinden tamir edilmiş ve hiç de güzel görünmüyor. İşte şimdi geliyor, kendin görebilirsin."

Gerçekten de neşeli küçük bir palyaço onlara doğru yürüyordu; Dorothy kırmızı, sarı ve yeşil renkli güzel giysilerine rağmen her yerinin dört bir yana uzanan çatlaklarla kaplı olduğunu, pek çok yerinden tamir edildiğinin açıkça belli olduğunu görebiliyordu.

Palyaço ellerini ceplerine soktu; yanaklarını şişirip onlara şımarıkça başını salladıktan sonra şöyle dedi:

"Güzel hanım, bakma öyle
Şu zavallı Şakacı'ya böyle!
Sen de kaskatı, burnu havada
Maşa yutmuş gibisin sanki ya!"

"Sus bakalım, beyefendi!" dedi Prenses. "Bunların yabancı olduğunu, onlara saygı gösterilmesi gerektiğini görmüyor musun?"

"Eh, işte saygı, ne var bunda kaygı," dedi Palyaço ve hemen başının üstüne dikildi.

"Şakacı Bey'e aldırma," dedi Prenses Dorothy'ye. "Kafası epeyce çatlak, bu da onu aptal yapıyor."

"Ah, ona hiç aldırmıyorum," dedi Dorothy. "Ama sen o kadar güzelsin ki," diye devam etti, "seni çok sevebileceğimden eminim. Seni Kansas'a götürüp Em Teyze'nin şömine rafına koymama izin vermez misin? Seni sepetimde taşıyabilirim."

"Bu beni çok mutsuz eder," diye cevap verdi porselen Prenses. "Görüyorsun ya, burada kendi ülkemizde mutlu mesut yaşıyoruz, istediğimiz gibi konuşup dolaşabiliyoruz. Ama içimizden biri ne zaman başka bir yere götürülse eklemleri hemen kaskatı kesiliyor, yalnızca dimdik durup güzel görünebiliyoruz. Elbette şömine raflarında, vitrinlerde ve salon masalarında bizden beklenen de bundan ibaret, ama burada, kendi ülkemizde hayatımız çok daha hoş."

"Dünyalar verseler seni mutsuz etmem!" diye haykırdı Dorothy. "O halde yalnızca hoşça kal diyeyim."

"Hoşça kal," diye cevap verdi Prenses.

Porselen ülkesinden dikkatle geçtiler. Küçük hayvanlar ve bütün insanlar yabancıların kendilerini kırmasından korkarak yollarından kaçıştılar; bir saat kadar sonra yolcular ülkenin öbür tarafına ulaştı ve başka bir porselen duvara geldiler.

Ama bu duvar ilki kadar yüksek değildi; Aslan'ın sırtına çıkarak hepsi tepeye tırmanmayı başardılar. Sonra Aslan bacaklarını altına toplayıp duvara sıçradı; ama tam sıçrarken kuyruğuyla porselen bir kiliseyi devirdi ve paramparça etti.

"Çok yazık oldu," dedi Dorothy, "ama gerçekten, bu küçük insanlara bir ineğin bacağını ve bir kiliseyi kırmaktan daha fazla zarar vermediğimiz için şanslıyız bence. Hepsi o kadar kırılgan ki!"

"Gerçekten öyleler," dedi Korkuluk, "ben de samandan yapıldığıma ve kolay kolay zarar görmediğime şükrediyorum. Dünyada Korkuluk olmaktan daha kötü şeyler var."$kitap$, 671) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 20, $kitap$XXI. Aslan Hayvanlar Kralı Oluyor$kitap$, $kitap$Porselen duvardan indikten sonra yolcular kendilerini bataklıklar ve sazlıklarla dolu, uzun ve gür otlarla kaplı tatsız bir ülkede buldular. Çamurlu çukurlara düşmeden yürümek zordu, çünkü otlar o kadar sıktı ki çukurları gözden saklıyordu. Yine de yollarını dikkatle seçerek sağlam toprağa varana kadar sağ salim ilerlediler. Ama burada ülke her zamankinden daha vahşi görünüyordu; çalılıkların arasında uzun ve yorucu bir yürüyüşten sonra, ağaçları şimdiye kadar gördükleri bütün ağaçlardan daha büyük ve daha yaşlı olan başka bir ormana girdiler.

"Bu orman tek kelimeyle harika," dedi Aslan, sevinçle etrafına bakınarak. "Daha güzel bir yer görmedim."

"Bana kasvetli görünüyor," dedi Korkuluk.

"Hiç de değil," diye cevap verdi Aslan. "Bütün ömrümü burada geçirmek isterdim. Bakın, ayağınızın altındaki kuru yapraklar ne kadar yumuşak, şu yaşlı ağaçlara yapışan yosun ne kadar gür ve yeşil. Hiçbir yabani hayvan bundan daha hoş bir yuva isteyemez."

"Belki şu anda ormanda yabani hayvanlar vardır," dedi Dorothy.

"Herhalde vardır," diye karşılık verdi Aslan, "ama ortalıkta hiçbirini görmüyorum."

Daha fazla ilerleyemeyecek kadar karanlık basana kadar ormanda yürüdüler. Dorothy, Toto ve Aslan uyumak için uzandılar; Oduncu ile Korkuluk da her zamanki gibi onları bekledi.

Sabah olunca yeniden yola koyuldular. Daha fazla gitmeden pek çok yabani hayvanın hırlamasına benzeyen alçak bir gürültü duydular. Toto biraz inledi, ama ötekilerden hiçbiri korkmadı; iyice çiğnenmiş patikada, ormanın içinde her türden yüzlerce hayvanın toplandığı bir açıklığa varana kadar yürüdüler. Kaplanlar, filler, ayılar, kurtlar, tilkiler ve doğa tarihi kitabındaki öteki bütün hayvanlar oradaydı; Dorothy bir an korktu. Ama Aslan hayvanların bir toplantı yaptığını açıkladı; hırlamalarından ve homurdanmalarından büyük bir dertte olduklarını anladığını söyledi.

O konuşurken hayvanlardan birkaçı onu gördü ve büyük kalabalık sanki bir büyüyle anında sustu. Kaplanların en irisi Aslan'a yaklaşıp eğilerek selam verdi ve şöyle dedi:

"Hoş geldin, ey Hayvanlar Kralı! Düşmanımızla savaşıp ormanın bütün hayvanlarına yeniden huzur getirmek için tam zamanında geldin."

"Derdiniz nedir?" diye sordu Aslan sakince.

"Hepimizi," diye cevap verdi kaplan, "son zamanlarda bu ormana gelen yırtıcı bir düşman tehdit ediyor. Kocaman bir örümceğe benzeyen, son derece müthiş bir canavar; gövdesi bir fil kadar büyük, bacakları bir ağaç gövdesi kadar uzun. Böyle uzun sekiz bacağı var; canavar ormanda sürünürken bir bacağıyla bir hayvanı yakalayıp ağzına sürüklüyor ve bir örümceğin sineği yediği gibi onu yiyor. Bu yırtıcı yaratık yaşadığı sürece hiçbirimiz güvende değiliz; sen aramıza geldiğinde kendimizi nasıl koruyacağımıza karar vermek için toplanmıştık."

Aslan bir an düşündü.

"Bu ormanda başka aslan var mı?" diye sordu.

"Hayır; vardı, ama canavar hepsini yedi. Üstelik hiçbiri senin kadar iri ve cesur değildi."

"Düşmanınızın işini bitirirsem önümde eğilip bana Orman Kralı olarak itaat edecek misiniz?" diye sordu Aslan.

"Seve seve," diye karşılık verdi kaplan; öteki bütün hayvanlar da müthiş bir kükremeyle bağırdılar: "Edeceğiz!"

"Sizin bu koca örümceğiniz şimdi nerede?" diye sordu Aslan.

"Şurada, meşe ağaçlarının arasında," dedi kaplan, ön ayağıyla göstererek.

"Bu dostlarıma iyi bakın," dedi Aslan, "ben de hemen gidip canavarla savaşacağım."

Arkadaşlarıyla vedalaştı ve düşmanla savaşmak için gururla yürüyüp gitti.

Aslan onu bulduğunda koca örümcek uyuyordu; öyle çirkin görünüyordu ki hasmı tiksintiyle burnunu kırıştırdı. Bacakları gerçekten de kaplanın dediği kadar uzundu, gövdesi de kaba siyah kıllarla kaplıydı. Otuz santim uzunluğunda bir sıra keskin dişle dolu kocaman bir ağzı vardı; ama başı tombul gövdesine bir eşek arısının beli kadar ince bir boyunla bağlıydı. Bu, Aslan'a yaratığa saldırmanın en iyi yolu hakkında bir ipucu verdi; onunla uyurken savaşmanın uyanıkken savaşmaktan daha kolay olduğunu bildiği için büyük bir sıçrayışla doğruca canavarın sırtına kondu. Sonra keskin pençelerle donanmış ağır ayağının tek darbesiyle örümceğin başını gövdesinden ayırdı. Aşağı atlayıp uzun bacaklar kıpırdamayı bırakana kadar onu izledi; bacaklar durunca örümceğin tamamen öldüğünü anladı.

Aslan orman hayvanlarının kendisini beklediği açıklığa döndü ve gururla şöyle dedi:

"Artık düşmanınızdan korkmanıza gerek yok."

Bunun üzerine hayvanlar Aslan'ın önünde Kralları olarak eğildiler; o da Dorothy Kansas'a doğru sağ salim yola çıkar çıkmaz geri dönüp onları yöneteceğine söz verdi.$kitap$, 391) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 21, $kitap$XXII. Kuadlinglerin Ülkesi$kitap$, $kitap$Dört yolcu ormanın geri kalanını sağ salim geçti; ormanın kasvetinden çıkınca önlerinde baştan aşağı iri kaya parçalarıyla kaplı dik bir tepe gördüler.

"Zor bir tırmanış olacak," dedi Korkuluk, "ama ne olursa olsun tepeyi aşmalıyız."

Böylece önden gitti, ötekiler de onu izledi. İlk kayaya neredeyse varmışlardı ki kaba bir sesin, "Geri durun!" diye bağırdığını duydular.

"Sen kimsin?" diye sordu Korkuluk.

Bunun üzerine kayanın üstünden bir baş göründü ve aynı ses şöyle dedi: "Bu tepe bizim, kimsenin üstünden geçmesine izin vermeyiz."

"Ama geçmek zorundayız," dedi Korkuluk. "Kuadlinglerin ülkesine gidiyoruz."

"Ama geçemeyeceksiniz!" diye cevap verdi ses ve kayanın arkasından yolcuların şimdiye kadar gördüğü en tuhaf adam çıktı.

Oldukça kısa ve tıknazdı; tepesi düz, kırışıklarla dolu kalın bir boynun taşıdığı iri bir başı vardı. Ama hiç kolu yoktu; bunu gören Korkuluk böyle çaresiz bir yaratığın onların tepeye tırmanmasını engelleyebileceğinden korkmadı. Bu yüzden, "İstediğini yapamadığım için üzgünüm, ama hoşuna gitse de gitmese de tependen geçmek zorundayız," dedi ve cesurca ileri yürüdü.

Adamın başı yıldırım hızıyla ileri fırladı; boynu öyle uzadı ki başın düz tepesi Korkuluğun tam ortasına çarptı ve onu taklalar attırarak tepeden aşağı yuvarladı. Baş, geldiği kadar hızla neredeyse gövdeye geri döndü; adam sert sert gülerek, "Sandığın kadar kolay değil!" dedi.

Öteki kayalardan bir gürültülü kahkaha korosu yükseldi; Dorothy yamaçta her kayanın arkasında bir tane olmak üzere yüzlerce kolsuz Çekiçbaş gördü.

Korkuluğun başına gelen kazanın yol açtığı kahkahalara Aslan çok öfkelendi; gök gürültüsü gibi yankılanan yüksek bir kükreme kopararak tepeye doğru atıldı.

Yine bir baş hızla fırladı ve koca Aslan sanki bir top güllesiyle vurulmuş gibi tepeden aşağı yuvarlandı.

Dorothy aşağı koştu ve Korkuluğun kalkmasına yardım etti; Aslan da her yeri çürük çürük, sızlayarak yanına geldi ve şöyle dedi: "Başını fırlatan insanlarla savaşmak boşuna; kimse onlara karşı koyamaz."

"O halde ne yapabiliriz?" diye sordu kız.

"Kanatlı Maymunları çağır," diye önerdi Teneke Oduncu. "Onlara bir kez daha emir verme hakkın var."

"Pekâlâ," diye cevap verdi kız ve Altın Başlığı takıp sihirli sözleri söyledi. Maymunlar her zamanki gibi çabuk davrandılar; birkaç dakika içinde bütün bölük önündeydi.

"Emirlerin nedir?" diye sordu Maymunların Kralı, yerlere kadar eğilerek.

"Bizi tepenin üstünden Kuadlinglerin ülkesine taşıyın," diye cevap verdi kız.

"Hemen," dedi Kral; Kanatlı Maymunlar dört yolcuyu ve Toto'yu hemen kucaklarına alıp onlarla birlikte uçtular. Tepenin üstünden geçerken Çekiçbaşlar öfkeyle bağırıp başlarını havaya fırlattılar, ama Dorothy'yi ve arkadaşlarını tepenin üstünden sağ salim taşıyan ve onları Kuadlinglerin güzel ülkesine bırakan Kanatlı Maymunlara ulaşamadılar.

"Bizi çağırabildiğin son seferdi bu," dedi önder Dorothy'ye, "o yüzden hoşça kal, yolun açık olsun."

"Hoşça kal, çok teşekkür ederim," diye karşılık verdi kız; Maymunlar havalandılar ve göz açıp kapayıncaya kadar gözden kayboldular.

Kuadlinglerin ülkesi bereketli ve mutlu görünüyordu. Olgunlaşmakta olan tahıllarla dolu tarla tarla araziler, aralarından geçen iyi döşenmiş yollar, üstlerinde sağlam köprüler olan güzel, çağıl çağıl dereler vardı. Çitler, evler ve köprüler, Vinkilerin ülkesinde sarıya, Mançkinlerin ülkesinde maviye boyandıkları gibi burada da parlak kırmızıya boyanmıştı. Kısa boylu, şişman, tombul ve iyi huylu görünen Kuadlinglerin kendileri de baştan aşağı kırmızılar giymişti; bu renk yeşil çimenlerin ve sararan tahılların üstünde parlak parlak göze çarpıyordu.

Maymunlar onları bir çiftlik evinin yakınına bırakmıştı; dört yolcu eve yürüyüp kapıyı çaldı. Kapıyı çiftçinin karısı açtı; Dorothy yiyecek bir şey isteyince kadın hepsine üç çeşit kek ve dört çeşit kurabiyeyle güzel bir yemek, Toto'ya da bir kâse süt verdi.

"Glinda'nın Kalesi buraya ne kadar uzak?" diye sordu çocuk.

"Çok uzak değil," diye cevap verdi çiftçinin karısı. "Güney'e giden yolu tutun, çok geçmeden varırsınız."

İyi kalpli kadına teşekkür ederek yeniden yola koyuldular ve tarlaların yanından, güzel köprülerin üstünden yürüyüp sonunda önlerinde çok güzel bir Kale gördüler. Kapıların önünde altın kordonlarla süslenmiş şık kırmızı üniformalar giymiş üç genç kız duruyordu; Dorothy yaklaşınca içlerinden biri ona şöyle dedi:

"Güney Ülkesi'ne neden geldiniz?"

"Burayı yöneten İyi Cadı'yı görmek için," diye cevap verdi kız. "Beni ona götürür müsünüz?"

"Bana adını söyle, ben de Glinda'ya seni kabul edip etmeyeceğini sorayım." Kim olduklarını söylediler; asker kız Kale'ye girdi. Birkaç dakika sonra geri gelip Dorothy'nin ve ötekilerin hemen içeri alınacağını söyledi.$kitap$, 408) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 22, $kitap$XXIII. İyi Cadı Glinda Dorothy'nin Dileğini Yerine Getiriyor$kitap$, $kitap$Ama Glinda'yı görmeye gitmeden önce Kale'nin bir odasına götürüldüler; orada Dorothy yüzünü yıkayıp saçını taradı, Aslan yelesinin tozunu silkti, Korkuluk kendini vurup vurup en güzel şekline soktu, Oduncu da tenekesini parlatıp eklemlerini yağladı.

Hepsi iyice göze hoş görünür hale gelince asker kızın peşinden, Cadı Glinda'nın yakut bir tahtta oturduğu büyük bir odaya gittiler.

Glinda onların gözünde hem güzel hem gençti. Saçları koyu kızıl renkteydi ve omuzlarına dalga dalga bukleler halinde dökülüyordu. Elbisesi bembeyazdı, gözleri ise maviydi; küçük kıza şefkatle bakıyordu.

"Senin için ne yapabilirim, yavrum?" diye sordu.

Dorothy Cadı'ya bütün hikâyesini anlattı: kasırganın onu Oz Ülkesi'ne nasıl getirdiğini, arkadaşlarını nasıl bulduğunu ve yaşadıkları harika maceraları.

"Şimdi en büyük dileğim," diye ekledi, "Kansas'a dönmek, çünkü Em Teyze kesinlikle başıma korkunç bir şey geldiğini düşünüyordur, bu da onu yas tutmaya, siyahlar giymeye itecek; bu yılın ürünü geçen yılınkinden iyi olmazsa da Henry Amca'nın buna gücü yetmeyeceğinden eminim."

Glinda öne eğilip bu sevgi dolu küçük kızın kendisine kaldırdığı tatlı yüzünü öptü.

"Senin o güzel kalbine kurban olayım," dedi, "Kansas'a dönmenin bir yolunu sana söyleyebileceğimden eminim." Sonra ekledi: "Ama söylersem bana Altın Başlığı vermelisin."

"Seve seve!" diye haykırdı Dorothy. "Zaten artık benim hiçbir işime yaramıyor; sizde olunca Kanatlı Maymunlara üç kez emir verebilirsiniz."

"Sanırım onların hizmetine tam da o üç kez ihtiyacım olacak," diye cevap verdi Glinda gülümseyerek.

Bunun üzerine Dorothy ona Altın Başlığı verdi; Cadı da Korkuluğa şöyle dedi: "Dorothy bizden ayrılınca sen ne yapacaksın?"

"Zümrüt Şehir'e döneceğim," diye cevap verdi Korkuluk, "çünkü Oz beni onun yöneticisi yaptı ve halk beni seviyor. Beni kaygılandıran tek şey Çekiçbaşların tepesini nasıl aşacağım."

"Altın Başlık aracılığıyla Kanatlı Maymunlara seni Zümrüt Şehir'in kapılarına taşımalarını emredeceğim," dedi Glinda, "çünkü halkı böyle harika bir yöneticiden mahrum etmek yazık olur."

"Gerçekten harika mıyım?" diye sordu Korkuluk.

"Sıradışısın," diye cevap verdi Glinda.

Teneke Oduncu'ya dönüp sordu: "Dorothy bu ülkeden ayrılınca sana ne olacak?"

Oduncu baltasına dayandı ve bir an düşündü. Sonra şöyle dedi: "Vinkiler bana çok iyi davrandılar ve Kötü Cadı öldükten sonra onları yönetmemi istediler. Vinkileri seviyorum; Batı Ülkesi'ne yeniden dönebilirsem onları sonsuza kadar yönetmekten daha çok istediğim bir şey olmaz."

"Kanatlı Maymunlara ikinci emrim," dedi Glinda, "seni Vinkilerin ülkesine sağ salim taşımaları olacak. Beynin görünüşte Korkuluğunki kadar büyük olmayabilir, ama aslında ondan daha parlaksın, iyice parlatıldığında tabii; Vinkileri akıllıca ve iyi yöneteceğinden eminim."

Sonra Cadı iri, gür yeleli Aslan'a bakıp sordu: "Dorothy kendi evine döndüğünde sana ne olacak?"

"Çekiçbaşların tepesinin ötesinde," diye cevap verdi Aslan, "görkemli, yaşlı bir orman var; orada yaşayan bütün hayvanlar beni Kralları yaptılar. O ormana yeniden dönebilirsem hayatımı orada çok mutlu geçiririm."

"Kanatlı Maymunlara üçüncü emrim," dedi Glinda, "seni ormanına taşımaları olacak. Sonra Altın Başlığın güçlerini tükettikten sonra onu Maymunların Kralı'na vereceğim, böylece o ve bölüğü bundan böyle sonsuza dek özgür olacaklar."

Korkuluk, Teneke Oduncu ve Aslan şimdi İyi Cadı'ya iyiliği için içtenlikle teşekkür ettiler; Dorothy de şöyle haykırdı:

"Siz kesinlikle güzel olduğunuz kadar iyisiniz! Ama bana hâlâ Kansas'a nasıl döneceğimi söylemediniz."

"Gümüş Ayakkabıların seni çölün öbür yanına taşıyacak," diye cevap verdi Glinda. "Onların gücünü bilseydin, bu ülkeye geldiğin ilk gün Em Teyze'nin yanına dönebilirdin."

"Ama o zaman harika beynim olmazdı!" diye bağırdı Korkuluk. "Bütün ömrümü çiftçinin mısır tarlasında geçirebilirdim."

"Benim de güzel kalbim olmazdı," dedi Teneke Oduncu. "Dünyanın sonuna kadar ormanda dikilip paslanabilirdim."

"Ben de sonsuza kadar korkak olarak yaşardım," dedi Aslan, "bütün ormanda hiçbir hayvan bana güzel bir söz söylemezdi."

"Bunların hepsi doğru," dedi Dorothy, "bu iyi dostlarıma faydam dokunduğu için de mutluyum. Ama şimdi her biri en çok istediği şeye kavuştuğuna, üstelik her biri yönetecek bir krallığı olduğu için mutlu olduğuna göre, sanırım Kansas'a dönmek isterim."

"Gümüş Ayakkabıların," dedi İyi Cadı, "harika güçleri var. Onlarla ilgili en ilginç şeylerden biri de, seni dünyanın herhangi bir yerine üç adımda götürebilmeleri; her adım da göz açıp kapayıncaya kadar atılır. Tek yapman gereken topuklarını üç kez birbirine vurmak ve ayakkabılara seni gitmek istediğin yere götürmelerini emretmek."

"Öyleyse," dedi çocuk sevinçle, "onlardan beni hemen Kansas'a götürmelerini isteyeceğim."

Kollarını Aslan'ın boynuna dolayıp onu öptü, kocaman başını şefkatle okşadı. Sonra eklemleri için son derece tehlikeli bir şekilde ağlayan Teneke Oduncu'yu öptü. Korkuluğun ise boyalı yüzünü öpmek yerine yumuşak, içi doldurulmuş gövdesine sımsıkı sarıldı ve sevgi dolu arkadaşlarından bu hüzünlü ayrılış yüzünden kendisinin de ağladığını fark etti.

İyi Glinda küçük kıza bir veda öpücüğü vermek için yakut tahtından indi; Dorothy de ona, arkadaşlarına ve kendisine gösterdiği bütün iyilikler için teşekkür etti.

Dorothy şimdi Toto'yu ağırbaşlılıkla kucağına aldı ve son bir kez veda ettikten sonra ayakkabılarının topuklarını üç kez birbirine vurarak şöyle dedi:

"Beni eve, Em Teyze'nin yanına götürün!"

Anında havada dönerek uçmaya başladı; o kadar hızlı ki görebildiği ya da hissedebildiği tek şey kulaklarının yanından ıslık çalarak geçen rüzgârdı.

Gümüş Ayakkabılar yalnızca üç adım attı, sonra Dorothy öyle aniden durdu ki nerede olduğunu anlayamadan çimenlerin üstünde birkaç kez yuvarlandı.

Ama sonunda doğrulup oturdu ve etrafına bakındı.

"Aman Tanrım!" diye bağırdı.

Çünkü uçsuz bucaksız Kansas kırında oturuyordu; hemen önünde de, kasırga eskisini alıp götürdükten sonra Henry Amca'nın yaptığı yeni çiftlik evi vardı. Henry Amca ahır avlusunda inekleri sağıyordu; Toto ise Dorothy'nin kucağından fırlamış, deli gibi havlayarak ahıra doğru koşuyordu.

Dorothy ayağa kalktı ve çoraplarıyla durduğunu fark etti. Çünkü Gümüş Ayakkabılar havadaki uçuşu sırasında ayağından düşmüş ve çölde sonsuza dek kaybolmuştu.$kitap$, 545) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('wizard-of-oz', 'tr', 23, $kitap$XXIV. Yeniden Evde$kitap$, $kitap$Em Teyze lahanaları sulamak için evden yeni çıkmıştı ki başını kaldırıp Dorothy'nin kendisine doğru koştuğunu gördü.

"Canım yavrum!" diye bağırdı, küçük kızı kollarına alıp yüzünü öpücüklere boğarak. "Nereden geldin sen, Allah aşkına?"

"Oz Ülkesi'nden," dedi Dorothy ciddiyetle. "Toto da burada. Ah, Em Teyze! Yeniden evde olduğuma o kadar sevindim ki!"$kitap$, 31) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- looking-glass [en, tr]
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('looking-glass', $kitap$Lewis Carroll$kitap$, array['klasik', 'fantastik']::text[], '#3A2E6A', '#EEEAFA', null, $kitap${"tr": "Alice Harikalar Diyarında'nın devamı: Alice salondaki aynadan geçip her şeyin tersine işlediği bir dünyaya girer. Dev bir satranç tahtasında piyon olarak yola çıkar; Tweedledum ile Tweedledee, Humpty Dumpty ve Kırmızı Kraliçe onu bekler.", "en": "The sequel to Alice's Adventures in Wonderland: Alice steps through the looking-glass into a world where everything runs backwards, and sets out as a pawn on a giant chessboard.", "uz": "«Alisa mo‘jizalar mamlakatida»ning davomi: Alisa ko‘zgudan o‘tib hamma narsa teskari ishlaydigan dunyoga kiradi va ulkan shaxmat taxtasida piyoda bo‘lib yo‘lga chiqadi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('looking-glass', 'en', $kitap$Through the Looking-Glass, and What Alice Found There$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'looking-glass' and lang = 'en' and idx >= 12;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 0, $kitap$Child of the pure unclouded brow$kitap$, $kitap$Child of the pure unclouded brow
And dreaming eyes of wonder!
Though time be fleet, and I and thou
Are half a life asunder,
Thy loving smile will surely hail
The love-gift of a fairy-tale.

I have not seen thy sunny face,
Nor heard thy silver laughter;
No thought of me shall find a place
In thy young life's hereafter——
Enough that now thou wilt not fail
To listen to my fairy-tale.

A tale begun in other days,
When summer suns were glowing——
A simple chime, that served to time
The rhythm of our rowing——
Whose echoes live in memory yet,
Though envious years would say 'forget.'

Come, hearken then, ere voice of dread,
With bitter tidings laden,
Shall summon to unwelcome bed
A melancholy maiden!
We are but older children, dear,
Who fret to find our bedtime near.

Without, the frost, the blinding snow.
The storm-wind's moody madness——
Within, the firelight's ruddy glow.
And childhood's nest of gladness.
The magic words shall hold thee fast:
Thou shalt not heed the raving blast.

And though the shadow of a sigh
May tremble through the story,
For 'happy summer days' gone by,
And vanish'd summer glory——
It shall not touch with breath of bale
The pleasance of our fairy-tale.$kitap$, 103) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 1, $kitap$I. Looking-Glass House$kitap$, $kitap$One thing was certain, that the white kitten had had nothing to do with it:—it was the black kitten's fault entirely. For the white kitten had been having its face washed by the old cat for the last quarter of an hour (and bearing it pretty well, considering); so you see that it couldn't have had any hand in the mischief.

The way Dinah washed her children's faces was this: first she held the poor thing down by its ear with one paw, and then with the other paw she rubbed its face all over, the wrong way, beginning at the nose: and just now, as I said, she was hard at work on the white kitten, which was lying quite still and trying to purr—no doubt feeling that it was all meant for its good.

But the black kitten had been finished with earlier in the afternoon, and so, while Alice was sitting curled up in a corner of the great armchair, half talking to herself and half asleep, the kitten had been having a grand game of romps with the ball of worsted Alice had been trying to wind up, and had been rolling it up and down till it had all come undone again; and there it was, spread over the hearth-rug, all knots and tangles, with the kitten running after its own tail in the middle.

"Oh, you wicked wicked little thing!" cried Alice, catching up the kitten, and giving it a little kiss to make it understand that it was in disgrace. "Really, Dinah ought to have taught you better manners! You ought, Dinah, you know you ought!" she added, looking reproachfully at the old cat, and speaking in as cross a voice as she could manage—and then she scrambled back into the arm-chair, taking the kitten and the worsted with her, and began winding up the ball again. But she didn't get on very fast, as she was talking all the time, sometimes to the kitten, and sometimes to herself. Kitty sat very demurely on her knee, pretending to watch the progress of the winding, and now and then putting out one paw and gently touching the ball, as if it would be glad to help if it might.

"Do you know what to-morrow is, Kitty?" Alice began. "You'd have guessed if you'd been up in the window with me—only Dinah was making you tidy, so you couldn't. I was watching the boys getting in sticks for the bonfire—and it wants plenty of sticks, Kitty! Only it got so cold, and it snowed so, they had to leave off. Never mind, Kitty, we'll go and see the bonfire to-morrow." Here Alice wound two or three turns of the worsted round the kitten's neck, just to see how it would look: this led to a scramble, in which the ball rolled down upon the floor, and yards and yards of it got unwound again.

"Do you know, I was so angry, Kitty," Alice went on, as soon as they were comfortably settled again, " when I saw all the mischief you had been doing, I was very nearly opening the window, and putting you out into the snow! And you'd have deserved it, you little mischievous darling! What have you got to say for yourself? Now don't interrupt me!" she went on, holding up one finger. "I'm going to tell you all your faults. Number one: you squeaked twice while Dinah was washing your face this morning. Now you can't deny it, Kitty: I heard you! What's that you say?" (pretending that the kitten was speaking.) "Her paw went into your eye? Well, that's your fault, for keeping your eyes open—if you'd shut them tight up, it wouldn't have happened. Now don't make any more excuses, but listen! Number two: you pulled Snowdrop away by the tail just as I had put down the saucer of milk before her! What, you were thirsty, were you? How do you know she wasn't thirsty too? Now for number three: you unwound every bit of the worsted while I wasn't looking!

"That's three faults, Kitty, and you've not been punished for any of them yet. You know I'm saving up all your punishments for Wednesday week—Suppose they had saved up all my punishments!" she went on, talking more to herself than the kitten. "What would they do at the end of a year? I should be sent to prison, I suppose, when the day came. Or—let me see—suppose each punishment was to be going without a dinner: then, when the miserable day came, I should have to go without fifty dinners at once! Well, I shouldn't mind that much! I'd far rather go without them than eat them!

"Do you hear the snow against the windowpanes, Kitty? How nice and soft it sounds! Just as if some one was kissing the window all over outside. I wonder if the snow loves the trees and fields, that it kisses them so gently? And then it covers them up snug, you know, with a white quilt; and perhaps it says, 'Go to sleep, darlings, till the summer comes again.' And when they wake up in the summer, Kitty, they dress themselves all in green, and dance about—whenever the wind blows—oh, that's very pretty!" cried Alice, dropping the ball of worsted to clap her hands. "And I do so wish it was true! I'm sure the woods look sleepy in the autumn, when the leaves are getting brown.

"Kitty, can you play chess? Now, don't smile, my dear, I'm asking it seriously. Because, when we were playing just now, you watched just as if you understood it: and when I said 'Check!' you purred! Well, it was a nice check, Kitty, and really I might have won, if it hadn't been for that nasty Knight, that came wriggling down among my pieces. Kitty, dear, let's pretend—" And here I wish I could tell you half the things Alice used to say, beginning with her favourite phrase "Let's pretend." She had had quite a long argument with her sister only the day before—all because Alice had begun with "Let's pretend we're kings and queens:" and her sister, who liked being very exact, had argued that they couldn't, because there were only two of them, and Alice had been reduced at last to say, "Well, you can be one of them then, and I'll be all the rest." And once she had really frightened her old nurse by shouting suddenly in her ear, "Nurse! Do let's pretend that I'm a hungry hyæna, and you're a bone!"

But this is taking us away from Alice's speech to the kitten. "Let's pretend that you're the Red Queen, Kitty! Do you know, I think if you sat up and folded your arms, you'd look exactly like her. Now do try, there's a dear!" And Alice got the Red Queen off the table, and set it up before the kitten as a model for it to imitate: however, the thing didn't succeed, principally, Alice said, because the kitten wouldn't fold its arms properly. So, to punish it, she held it up to the Looking-glass, that it might see how sulky it was—"and if you're not good directly," she added, "I'll put you through into Looking-glass House. How would you like that?

"Now, if you'll only attend, Kitty, and not talk so much, I'll tell you all my ideas about Looking-glass House. First, there's the room you can see through the glass—that's just the same as our drawing-room, only the things go the other way. I can see all of it when I get upon a chair—all but the bit just behind the fireplace. Oh! I do so wish I could see that bit! I want so much to know whether they've a fire in the winter: you never can tell, you know, unless our fire smokes, and then smoke comes up in that room too—but that may be only pretence, just to make it look as if they had a fire. Well then, the books are something like our books, only the words go the wrong way; I know that, because I've held up one of our books to the glass, and then they hold up one in the other room.

"How would you like to live in Looking-glass House, Kitty? I wonder if they'd give you milk in there? Perhaps Looking-glass milk isn't good to drink—But oh, Kitty! now we come to the passage. You can just see a little peep of the passage in Looking-glass House, if you leave the door of our drawing-room wide open: and it's very like our passage as far as you can see, only you know it may be quite different on beyond. Oh, Kitty! how nice it would be if we could only get through into Looking-glass House! I'm sure it's got, oh! such beautiful things in it! Let's pretend there's a way of getting through into it, somehow, Kitty. Let's pretend the glass has got all soft like gauze, so that we can get through. Why, it's turning into a sort of mist now, I declare! It'll be easy enough to get through—" She was up on the chimney-piece while she said this, though she hardly knew how she had got there. And certainly the glass was beginning to melt away, just like a bright silvery mist.

In another moment Alice was through the glass, and had jumped lightly down into the Looking-glass room. The very first thing she did was to look whether there was a fire in the fireplace, and she was quite pleased to find that there was a real one, blazing away as brightly as the one she had left behind. "So I shall be as warm here as I was in the old room," thought Alice: "warmer, in fact, because there'll be no one here to scold me away from the fire. Oh, what fun it'll be, when they see me through the glass in here, and can't get at me!"

Then she began looking about, and noticed that what could be seen from the old room was quite common and uninteresting, but that all the rest was as different as possible. For instance, the pictures on the wall next the fire seemed to be all alive, and the very clock on the chimney-piece (you know you can only see the back of it in the Looking-glass) had got the face of a little old man, and grinned at her.

"They don't keep this room so tidy as the other," Alice thought to herself, as she noticed several of the chessmen down in the hearth among the cinders: but in another moment, with a little "Oh!" of surprise, she was down on her hands and knees watching them. The chessmen were walking about, two and two!

"Here are the Red King and the Red Queen," Alice said (in a whisper, for fear of frightening them), "and there are the White King and the White Queen sitting on the edge of the shovel—and here are two Castles walking arm in arm—I don't think they can hear me," she went on, as she put her head closer down, "and I'm nearly sure they can't see me. I feel somehow as if I were invisible—"

Here something began squeaking on the table behind Alice, and made her turn her head just in time to see one of the White Pawns roll over and begin kicking: she watched it with great curiosity to see what would happen next.

"It is the voice of my child!" the White Queen cried out, as she rushed past the King, so violently that she knocked him over among the cinders. "My precious Lily! My imperial kitten!" and she began scrambling wildly up the side of the fender.

"Imperial fiddlestick!" said the King, rubbing his nose, which had been hurt by the fall. He had a right to be a little annoyed with the Queen, for he was covered with ashes from head to foot.

Alice was very anxious to be of use, and, as the poor little Lily was nearly screaming herself into a fit, she hastily picked up the Queen and set her on the table by the side of her noisy little daughter.

The Queen gasped, and sat down: the rapid journey through the air had quite taken away her breath, and for a minute or two she could do nothing but hug the little Lily in silence. As soon as she had recovered her breath a little, she called out to the White King, who was sitting sulkily among the ashes, "Mind the volcano!"

"What volcano?" said the King, looking up anxiously into the fire, as if he thought that was the most likely place to find one.

"Blew—me—up," panted the Queen, who was still a little out of breath. "Mind you come up—the regular way—don't get blown up!"

Alice watched the White King as he slowly struggled up from bar to bar, till at last she said, "Why, you'll be hours and hours getting to the table, at that rate. I'd far better help you, hadn't I?" But the King took no notice of the question: it was quite clear that he could neither hear her nor see her.

So Alice picked him up very gently, and lifted him across more slowly than she had lifted the Queen, that she mightn't take his breath away: but, before she put him on the table, she thought she might as well dust him a little, he was so covered with ashes.

She said afterwards that she had never seen in all her life such a face as the King made, when he found himself held in the air by an invisible hand, and being dusted: he was far too much astonished to cry out, but his eyes and his mouth went on getting larger and larger, and rounder and rounder, till her hand shook so with laughing that she nearly let him drop upon the floor.

"Oh! please don't make such faces, my dear!" she cried out, quite forgetting that the King couldn't hear her. "You make me laugh so that I can hardly hold you! And don't keep your mouth so wide open! All the ashes will get into it—there, now I think you're tidy enough!" she added, as she smoothed his hair, and set him upon the table near the Queen.

The King immediately fell flat on his back, and lay perfectly still: and Alice was a little alarmed at what she had done, and went round the room to see if she could find any water to throw over him. However, she could find nothing but a bottle of ink, and when she got back with it she found he had recovered, and he and the Queen were talking together in a frightened whisper—so low, that Alice could hardly hear what they said.

The King was saying, "I assure you, my dear, I turned cold to the very ends of my whiskers!"

To which the Queen replied, "You haven't got any whiskers."

"The horror of that moment," the King went on, "I shall never, never forget!"

"You will, though," the Queen said, "if you don't make a memorandum of it."

Alice looked on with great interest as the King took an enormous memorandum-book out of his pocket, and began writing. A sudden thought struck her, and she took hold of the end of the pencil, which came some way over his shoulder, and began writing for him.

The poor King looked puzzled and unhappy, and struggled with the pencil for some time without saying anything; but Alice was too strong for him, and at last he panted out, "My dear! I really must get a thinner pencil. I can't manage this one a bit; it writes all manner of things that I don't intend—"

"What manner of things?" said the Queen, looking over the book (in which Alice had put 'The White Knight is sliding down the poker. He balances very badly'). "That's not a memorandum of your feelings!"

There was a book lying near Alice on the table, and while she sat watching the White King (for she was still a little anxious about him, and had the ink all ready to throw over him, in case he fainted again), she turned over the leaves, to find some part that she could read, "—for it's all in some language I don't know," she said to herself.

It was like this.

JABBERWOCKY.

’Twas brillig, and the slithy toves
Did gyre and gimble in the wabe;
All mimsy were the borogoves,
And the mome raths outgrabe.

She puzzled over this for some time, but at last a bright thought struck her. "Why, it's a Looking-glass book, of course! And if I hold it up to a glass, the words will all go the right way again."

This was the poem that Alice read.

JABBERWOCKY.

’Twas brillig, and the slithy toves
Did gyre and gimble in the wabe;
All mimsy were the borogoves,
And the mome raths outgrabe.

"Beware the Jabberwock, my son!
The jaws that bite, the claws that catch!
Beware the Jubjub bird, and shun
The frumious Bandersnatch!"

He took his vorpal sword in hand:
Long time the manxome foe he sought—
So rested he by the Tumtum tree,
And stood awhile in thought.

And as in uffish thought he stood,
The Jabberwock, with eyes of flame,
Came whiffling through the tulgey wood,
And burbled as it came!

One, two! One, two! And through and through
The vorpal blade went snicker-snack!
He left it dead, and with its head
He went galumphing back.

"And hast thou slain the Jabberwock?
Come to my arms, my beamish boy!
O frabjous day! Callooh! Callay!"
He chortled in his joy.

’Twas brillig, and the slithy toves
Did gyre and gimble in the wabe;
All mimsy were the borogoves,
And the mome raths outgrabe.

"It seems very pretty," she said when she had finished it, "but it's rather hard to understand!" (You see she didn't like to confess, even to herself, that she couldn't make it out at all.) "Somehow it seems to fill my head with ideas—only I don't exactly know what they are! However, somebody killed something: that's clear, at any rate—"

"But oh!" thought Alice, suddenly jumping up, "if I don't make haste I shall have to go back through the Looking-glass, before I've seen what the rest of the house is like! Let's have a look at the garden first!" She was out of the room in a moment, and ran down stairs—or, at least, it wasn't exactly running, but a new invention for getting down stairs quickly and easily, as Alice said to herself. She just kept the tips of her fingers on the hand-rail, and floated gently down without even touching the stairs with her feet; then she floated on through the hall, and would have gone straight out at the door in the same way, if she hadn't caught hold of the door-post. She was getting a little giddy with so much floating in the air, and was rather glad to find herself walking again in the natural way.$kitap$, 1487) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 2, $kitap$II. The Garden Of Live Flowers$kitap$, $kitap$"I should see the garden far better," said Alice to herself, "if I could get to the top of that hill: and here's a path that leads straight to it—at least, no, it doesn't do that—" (after going a few yards along the path, and turning several sharp corners), "but I suppose it will at last. But how curiously it twists! It's more like a corkscrew than a path! Well, this turn goes to the hill, I suppose—no, it doesn't! This goes straight back to the house! Well then, I'll try it the other way."

And so she did: wandering up and down, and trying turn after turn, but always coming back to the house, do what she would. Indeed, once, when she turned a corner rather more quickly than usual, she ran against it before she could stop herself.

"It's no use talking about it," Alice said, looking up at the house and pretending it was arguing with her. "I'm not going in again yet. I know I should have to get through the Looking-glass again—back into the old room—and there'd be an end of all my adventures!"

So, resolutely turning her back upon the house, she set out once more down the path, determined to keep straight on till she got to the hill. For a few minutes all went on well, and she was just saying, "I really shall do it this time—" when the path gave a sudden twist and shook itself (as she described it afterwards), and the next moment she found herself actually walking in at the door.

"Oh, it's too bad!" she cried. "I never saw such a house for getting in the way! Never!"

However, there was the hill full in sight, so there was nothing to be done but start again. This time she came upon a large flowerbed, with a border of daisies, and a willow-tree growing in the middle.

"O Tiger-lily," said Alice, addressing herself to one that was waving gracefully about in the wind, "I wish you could talk!"

"We can talk," said the Tiger-lily: "when there's anybody worth talking to."

Alice was so astonished that she couldn't speak for a minute: it quite seemed to take her breath away. At length, as the Tiger-lily only went on waving about, she spoke again, in a timid voice—almost in a whisper. "And can all the flowers talk?"

"As well as you can," said the Tiger-lily. "And a great deal louder."

"It isn't manners for us to begin, you know," said the Rose, "and I really was wondering when you'd speak! Said I to myself, 'Her face has got some sense in it, though it's not a clever one!' Still, you're the right colour, and that goes a long way."

"I don't care about the colour," the Tiger-lily remarked. "If only her petals curled up a little more, she'd be all right."

Alice didn't like being criticised, so she began asking questions. "Aren't you sometimes frightened at being planted out here, with nobody to take care of you?"

"There's the tree in the middle," said the Rose: "what else is it good for?"

"But what could it do, if any danger came?" Alice asked.

"It could bark," said the Rose.

"It says 'Bough-wough!'" cried a Daisy: "that's why its branches are called boughs!"

"Didn't you know that?" cried another Daisy, and here they all began shouting together, till the air seemed quite full of little shrill voices. "Silence, every one of you!" cried the Tiger-lily, waving itself passionately from side to side, and trembling with excitement.

"They know I can't get at them!" it panted, bending its quivering head towards Alice, "or they wouldn't dare to do it!"

"Never mind!" Alice said in a soothing tone, and stooping down to the daisies, who were just beginning again, she whispered, "If you don't hold your tongues, I'll pick you!"

There was silence in a moment, and several of the pink daisies turned white.

"That's right!" said the Tiger-lily. "The daisies are worst of all. When one speaks, they all begin together, and it's enough to make one wither to hear the way they go on!"

"How is it you can all talk so nicely?" Alice said, hoping to get it into a better temper by a compliment. "I've been in many gardens before, but none of the flowers could talk."

"Put your hand down, and feel the ground," said the Tiger-lily. "Then you'll know why."

Alice did so. "It's very hard," she said, "but I don't see what that has to do with it."

"In most gardens," the Tiger-lily said, "they make the beds too soft—so that the flowers are always asleep."

This sounded a very good reason, and Alice was quite pleased to know it. "I never thought of that before!" she said.

"It's my opinion that you never think at all," the Rose said in a rather severe tone.

"I never saw anybody that looked stupider," a Violet said, so suddenly, that Alice quite jumped; for it hadn't spoken before.

"Hold your tongue!" cried the Tiger-lily. "As if you ever saw anybody! You keep your head under the leaves, and snore away there, till you know no more what's going on in the world, than if you were a bud!"

"Are there any more people in the garden besides me?" Alice said, not choosing to notice the Rose's last remark.

"There's one other flower in the garden that can move about like you," said the Rose. "I wonder how you do it—" ("You're always wondering," said the Tiger-lily), "but she's more bushy than you are."

"Is she like me?" Alice asked eagerly, for the thought crossed her mind, "There's another little girl in the garden, somewhere!"

"Well, she has the same awkward shape as you," the Rose said, "but she's redder—and her petals are shorter, I think."

"Her petals are done up close, almost like a dahlia," the Tiger-lily interrupted: "not tumbled about anyhow, like yours."

"But that's not your fault," the Rose added kindly: "you're beginning to fade, you know—and then one can't help one's petals getting a little untidy."

Alice didn't like this idea at all: so, to change the subject, she asked "Does she ever come out here?"

"I daresay you'll see her soon," said the Rose. "She's one of the thorny kind."

"Where does she wear the thorns?" Alice asked with some curiosity.

"Why, all round her head, of course," the Rose replied. "I was wondering you hadn't got some too. I thought it was the regular rule."

"She's coming!" cried the Larkspur. "I hear her footstep, thump, thump, along the gravel-walk!"

Alice looked round eagerly, and found that it was the Red Queen. "She's grown a good deal!" was her first remark. She had indeed: when Alice first found her in the ashes, she had been only three inches high—and here she was, half a head taller than Alice herself!

"It's the fresh air that does it," said the Rose: "wonderfully fine air it is, out here."

"I think I'll go and meet her," said Alice, for, though the flowers were interesting enough, she felt that it would be far grander to have a talk with a real Queen.

"You can't possibly do that," said the Rose: "I should advise you to walk the other way."

This sounded nonsense to Alice, so she said nothing, but set off at once towards the Red Queen. To her surprise, she lost sight of her in a moment, and found herself walking in at the front-door again.

A little provoked, she drew back, and after looking everywhere for the Queen (whom she spied out at last, a long way off), she thought she would try the plan, this time, of walking in the opposite direction.

It succeeded beautifully. She had not been walking a minute before she found herself face to face with the Red Queen, and full in sight of the hill she had been so long aiming at.

"Where do you come from?" said the Red Queen. "And where are you going? Look up, speak nicely, and don't twiddle your fingers all the time."

Alice attended to all these directions, and explained, as well as she could, that she had lost her way.

"I don't know what you mean by your way," said the Queen: "all the ways about here belong to me—but why did you come out here at all?" she added in a kinder tone. "Curtsey while you're thinking what to say. It saves time."

Alice wondered a little at this, but she was too much in awe of the Queen to disbelieve it. "I'll try it when I go home," she thought to herself, "the next time I'm a little late for dinner."

"It's time for you to answer now," the Queen said, looking at her watch: "open your mouth a little wider when you speak, and always say 'your Majesty.'"

"I only wanted to see what the garden was like, your Majesty—"

"That's right," said the Queen, patting her on the head, which Alice didn't like at all, "though, when you say 'garden.'—I've seen gardens, compared with which this would be a wilderness."

Alice didn't dare to argue the point, but went on: "—and I thought I'd try and find my way to the top of that hill—"

"When you say 'hill,'" the Queen interrupted, "I could show you hills, in comparison with which you'd call that a valley."

"No, I shouldn't," said Alice, surprised into contradicting her at last: "a hill can't be a valley, you know. That would be nonsense—"

The Red Queen shook her head. "You may call it 'nonsense' if you like," she said, "but I've heard nonsense, compared with which that would be as sensible as a dictionary!"

Alice curtseyed again, as she was afraid from the Queen's tone that she was a little offended: and they walked on in silence till they got to the top of the little hill.

For some minutes Alice stood without speaking, looking out in all directions over the country—and a most curious country it was. There were a number of tiny little brooks running straight across it from side to side, and the ground between was divided up into squares by a number of little green hedges, that reached from brook to brook.

"I declare it's marked out just like a large chess-board!" Alice said at last. "There ought to be some men moving about somewhere—and so there are!" she added in a tone of delight, and her heart began to beat quick with excitement as she went on. "It's a great huge game of chess that's being played—all over the world—if this is the world at all, you know. Oh, what fun it is! How I wish I was one of them! I wouldn't mind being a Pawn, if only I might join—though of course I should like to be a Queen, best."

She glanced rather shyly at the real Queen as she said this, but her companion only smiled pleasantly, and said, "That's easily managed. You can be the White Queen's Pawn, if you like, as Lily's too young to play; and you're in the Second Square to begin with: when you get to the Eighth Square you'll be a Queen—" Just at this moment, somehow or other, they began to run.

Alice never could quite make out, in thinking it over afterwards, how it was that they began: all she remembers is, that they were running hand in hand, and the Queen went so fast that it was all she could do to keep up with her: and still the Queen kept crying "Faster! Faster!" but Alice felt she could not go faster, though she had no breath left to say so.

The most curious part of the thing was, that the trees and the other things round them never changed their places at all: however fast they went, they never seemed to pass anything. "I wonder if all the things move along with us?" thought poor puzzled Alice. And the Queen seemed to guess her thoughts, for she cried, "Faster! Don't try to talk!"

Not that Alice had any idea of doing that. She felt as if she would never be able to talk again, she was getting so much out of breath: and still the Queen cried "Faster! Faster!" and dragged her along. "Are we nearly there?" Alice managed to pant out at last.

"Nearly there!" the Queen repeated. "Why, we passed it ten minutes ago! Faster!" And they ran on for a time in silence, with the wind whistling in Alice's ears, and almost blowing her hair off her head, she fancied.

"Now! Now!" cried the Queen. "Faster! Faster!" And they went so fast that at last they seemed to skim through the air, hardly touching the ground with their feet, till suddenly, just as Alice was getting quite exhausted, they stopped, and she found herself sitting on the ground, breathless and giddy.

The Queen propped her up against a tree, and said kindly, "You may rest a little now," Alice looked round her in great surprise. "Why, I do believe we've been under this tree the whole time! Everything's just as it was!"

"Of course it is," said the Queen: "what would you have it?"

"Well, in our country," said Alice, still panting a little, "you'd generally get to somewhere else—if you ran very fast for a long time, as we've been doing."

"A slow sort of country!" said the Queen. "Now, here, you see, it takes all the running you can do, to keep in the same place. If you want to get somewhere else, you must run at least twice as fast as that!"

"I'd rather not try, please!" said Alice. "I'm quite content to stay here—only I am so hot and thirsty!"

"I know what you'd like!" the Queen said good-naturedly, taking a little box out of her pocket. "Have a biscuit?"

Alice thought it would not be civil to say "No," though it wasn't at all what she wanted. So she took it, and ate it as well as she could: and it was very dry; and she thought she had never been so nearly choked in all her life.

"While you're refreshing yourself," said the Queen, "I'll just take the measurements." And she took a ribbon out of her pocket, marked in inches, and began measuring the ground, and sticking little pegs in here and there.

"At the end of two yards," she said, putting in a peg to mark the distance, "I shall give you your directions—have another biscuit?"

"No, thank you," said Alice: "one's quite enough!"

"Thirst quenched, I hope?" said the Queen.

Alice did not know what to say to this, but luckily the Queen did not wait for an answer, but went on. "At the end of three yards I shall repeat them—for fear of your forgetting them. At the end of four, I shall say good-bye. And at the end of five, I shall go!"

She had got all the pegs put in by this time, and Alice looked on with great interest as she returned to the tree, and then began slowly walking down the row.

At the two-yard peg she faced round, and said, "A pawn goes two squares in its first move, you know. So you'll go very quickly through the Third Square—by railway, I should think—and you'll find yourself in the Fourth Square in no time. Well, that square belongs to Tweedledum and Tweedledee—the Fifth is mostly water—the Sixth belongs to Humpty Dumpty—But you make no remark?"

"I—I didn't know I had to make one—just then," Alice faltered out.

"You should have said," the Queen went on in a tone of grave reproof, "'It's extremely kind of you to tell me all this'—however, we'll suppose it said—the Seventh Square is all forest—however, one of the Knights will show you the way—and in the Eighth Square we shall be Queens together, and it's all feasting and fun!" Alice got up and curtseyed, and sat down again.

At the next peg the Queen turned again, and this time she said, "Speak in French when you can't think of the English for a thing—turn out your toes as you walk—and remember who you are!" She did not wait for Alice to curtsey this time, but walked on quickly to the next peg, where she turned for a moment to say "good-bye," and then hurried on to the last.

How it happened, Alice never knew, but exactly as she came to the last peg, she was gone. Whether she vanished into the air, or whether she ran quickly into the wood ("and she can run very fast!" thought Alice), there was no way of guessing, but she was gone, and Alice began to remember that she was a Pawn, and that it would soon be time for her to move.$kitap$, 1339) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 3, $kitap$III. Looking-Glass Insects$kitap$, $kitap$Of course the first thing to do was to make a grand survey of the country she was going to travel through. "It's something very like learning geography," thought Alice, as she stood on tiptoe in hopes of being able to see a little further. "Principal rivers—there are none. Principal mountains—I'm on the only one, but I don't think it's got any name. Principal towns—why, what are those creatures, making honey down there? They can't be bees—nobody ever saw bees a mile off, you know—" and for some time she stood silent, watching one of them that was bustling about among the flowers, poking its proboscis into them, "just as if it was a regular bee," thought Alice.

However, this was anything but a regular bee: in fact, it was an elephant—as Alice soon found out, though the idea quite took her breath away at first. "And what enormous flowers they must be!" was her next idea. "Something like cottages with the roofs taken off, and stalks put to them—and what quantities of honey they must make! I think I'll go down and—no, I won't go just yet," she went on, checking herself just as she was beginning to run down the hill, and trying to find some excuse for turning shy so suddenly. "It'll never do to go down among them without a good long branch to brush them away—and what fun it'll be when they ask me how I liked my walk. I shall say—'Oh, I liked it well enough—' (here came the favourite little toss of the head), 'only it was so dusty and hot, and the elephants did tease so!'"

"I think I'll go down the other way," she said after a pause: "and perhaps I may visit the elephants later on. Besides, I do so want to get into the Third Square!"

So with this excuse she ran down the hill and jumped over the first of the six little brooks.

***** **** *****

"Tickets, please!" said the Guard, putting his head in at the window. In a moment everybody was holding out a ticket: they were about the same size as the people, and quite seemed to fill the carriage.

"Now then! Show your ticket, child!" the Guard went on, looking angrily at Alice. And a great many voices all said together ("like the chorus of a song," thought Alice), "Don't keep him waiting, child! Why, his time is worth a thousand pounds a minute!"

"I'm afraid I haven't got one," Alice said in a frightened tone: "there wasn't a ticket-office where I came from." And again the chorus of voices went on. "There wasn't room for one where she came from. The land there is worth a thousand pounds an inch!"

"Don't make excuses," said the Guard: "you should have bought one from the engine-driver." And once more the chorus of voices went on with "The man that drives the engine. Why, the smoke alone is worth a thousand pounds a puff!"

Alice thought to herself, "Then there's no use in speaking." The voices didn't join in this time, as she hadn't spoken, but, to her great surprise, they all thought in chorus (I hope you understand what thinking in chorus means—for I must confess that I don't), "Better say nothing at all. Language is worth a thousand pounds a word!"

"I shall dream about a thousand pounds to-night, I know I shall!" thought Alice.

All this time the Guard was looking at her, first through a telescope, then through a microscope, and then through an opera-glass. At last he said, "You're travelling the wrong way," and shut up the window and went away.

"So young a child," said the gentleman sitting opposite to her, (he was dressed in white paper,) "ought to know which way she's going, even if she doesn't know her own name!"

A Goat, that was sitting next to the gentleman in white, shut his eyes and said in a loud voice, "She ought to know her way to the ticket-office, even if she doesn't know her alphabet!"

There was a Beetle sitting next the Goat (it was a very queer carriage-full of passengers altogether), and, as the rule seemed to be that they should all speak in turn, he went on with "She'll have to go back from here as luggage!"

Alice couldn't see who was sitting beyond the Beetle, but a hoarse voice spoke next. "Change engines—" it said, and there it choked and was obliged to leave off.

"It sounds like a horse," Alice thought to herself. And an extremely small voice, close to her ear, said, "You might make a joke on that—something about 'horse' and 'hoarse,' you know."

Then a very gentle voice in the distance said, "She must be labelled 'Lass, with care,' you know—"

And after that other voices went on ("What a number of people there are in the carriage!" thought Alice), saying, "She must go by post, as she's got a head on her—" "She must be sent as a message by the telegraph—" "She must draw the train herself the rest of the way—" and so on.

But the gentleman dressed in white paper leaned forwards and whispered in her ear, "Never mind what they all say, my dear, but take a return-ticket every time the train stops."

"Indeed I shan't!" Alice said rather impatiently. "I don't belong to this railway journey at all—I was in a wood just now—and I wish I could get back there!"

"You might make a joke on that," said the little voice close to her ear. "something about 'you would if you could,' you know."

"Don't tease so," said Alice, looking about in vain to see where the voice came from; "if you're so anxious to have a joke made, why don't you make one yourself?"

The little voice sighed deeply: it was very unhappy, evidently, and Alice would have said something pitying to comfort it, "if it would only sigh like other people!" she thought. But this was such a wonderfully small sigh, that she wouldn't have heard it at all, if it hadn't come quite close to her ear. The consequence of this was that it tickled her ear very much, and quite took off her thoughts from the unhappiness of the poor little creature.

"I know you are a friend," the little voice went on; "a dear friend, and an old friend. And you won't hurt me, though I am an insect."

"What kind of insect?" Alice inquired a little anxiously. What she really wanted to know was, whether it could sting or not, but she thought this wouldn't be quite a civil question to ask.

"What, then you don't—" the little voice began, when it was drowned by a shrill scream from the engine, and everybody jumped up in alarm, Alice among the rest.

The Horse, who had put his head out of the window, quietly drew it in and said, "It's only a brook we have to jump over." Everybody seemed satisfied with this, though Alice felt a little nervous at the idea of trains jumping at all. "However, it'll take us into the Fourth Square, that's some comfort!" she said to herself. In another moment she felt the carriage rise straight up into the air, and in her fright she caught at the thing nearest to her hand, which happened to be the Goat's beard.

****** ***** ******

But the beard seemed to melt away as she touched it, and she found herself sitting quietly under a tree—while the Gnat (for that was the insect she had been talking to) was balancing itself on a twig just over her head, and fanning her with its wings.

It certainly was a very large Gnat: "about the size of a chicken," Alice thought. Still, she couldn't feel nervous with it, after they had been talking together so long.

"—then you don't like all insects?" the Gnat went on, as quietly as if nothing had happened.

"I like them when they can talk," Alice said. "None of them ever talk, where I come from."

"What sort of insects do you rejoice in, where you come from?" the Gnat inquired.

"I don't rejoice in insects at all," Alice explained, "because I'm rather afraid of them—at least the large kinds. But I can tell you the names of some of them."

"Of course they answer to their names?" the Gnat remarked carelessly.

"I never knew them do it."

"What's the use of their having names," the Gnat said, "if they won't answer to them?"

"No use to them," said Alice; "but it's useful to the people that name them, I suppose. If not, why do things have names at all?"

"I can't say," the Gnat replied. "Further on, in the wood down there, they've got no names—however, go on with your list of insects: you're wasting time."

"Well, there's the Horse-fly," Alice began, counting off the names on her fingers.

"All right," said the Gnat: "half way up that bush, you'll see a Rocking-horse-fly, if you look. It's made entirely of wood, and gets about by swinging itself from branch to branch."

"What does it live on?" Alice asked, with great curiosity.

"Sap and sawdust," said the Gnat. "Go on with the list."

Alice looked at the Rocking-horse-fly with great interest, and made up her mind that it must have been just repainted, it looked so bright and sticky; and then she went on.

"And there's the Dragon-fly."

"Look on the branch above your head," said the Gnat, "and there you'll find a Snap-dragon-fly. Its body is made of plum-pudding, its wings of holly-leaves, and its head is a raisin burning in brandy."

"And what does it live on?" Alice asked, as before.

"Frumenty and mince-pie," the Gnat replied; "and it makes its nest in a Christmas-box."

"And then there's the Butterfly," Alice went on, after she had taken a good look at the insect with its head on fire, and had thought to herself, "I wonder if that's the reason insects are so fond of flying into candles—because they want to turn into Snap-dragon-flies!"

"Crawling at your feet," said the Gnat (Alice drew her feet back in some alarm), "you may observe a Bread-and-butter-fly. Its wings are thin slices of bread-and-butter, its body is a crust, and its head is a lump of sugar."

"And what does it live on?"

"Weak tea with cream in it."

A new difficulty came into Alice's head. "Supposing it couldn't find, any?" she suggested.

"Then it would die, of course."

"But that must happen very often," Alice remarked thoughtfully.

"It always happens," said the Gnat.

After this, Alice was silent for a minute or two, pondering. The Gnat amused itself meanwhile by humming round and round her head: at last it settled again and remarked, "I suppose you don't want to lose your name?"

"No, indeed," Alice said, a little anxiously.

"And yet I don't know," the Gnat went on in a careless tone: "only think how convenient it would be if you could manage to go home without it! For instance, if the governess wanted to call you to your lessons, she would call out 'Come here—,' and there she would have to leave off, because there wouldn't be any name for her to call, and of course you wouldn't have to go, you know."

"That would never do, I'm sure," said Alice: "the governess would never think of excusing me lessons for that. If she couldn't remember my name, she'd call me 'Miss!' as the servants do."

"Well, if she said 'Miss,' and didn't say anything more," the Gnat remarked, "of course you'd miss your lessons. That's a joke. I wish you had made it."

"Why do you wish I had made it?" Alice asked. "It's a very bad one."

But the Gnat only sighed deeply, while two large tears came rolling down its cheeks.

"You shouldn't make jokes," Alice said, "if it makes you so unhappy."

Then came another of those melancholy little sighs, and this time the poor Gnat really seemed to have sighed itself away, for, when Alice looked up, there was nothing whatever to be seen on the twig, and, as she was getting quite chilly with sitting still so long, she got up and walked on.

She very soon came to an open field, with a wood on the other side of it: it looked much darker than the last wood, and Alice felt a little timid about going into it. However, on second thoughts, she made up her mind to go on: "for I certainly won't go back," she thought to herself, and this was the only way to the Eighth Square.

"This must be the wood," she said thoughtfully to herself, "where things have no names. I wonder what'll become of my name when I go in? I shouldn't like to lose it at all—because they'd have to give me another, and it would be almost certain to be an ugly one. But then the fun would be, trying to find the creature that had got my old name! That's just like the advertisements, you know, when people lose dogs—'answers to the name of "Dash:" had on a brass collar'—just fancy calling everything you met 'Alice,' till one of them answered! Only they wouldn't answer at all, if they were wise."

She was rambling on in this way when she reached the wood: it looked very cool and shady. "Well, at any rate it's a great comfort," she said as she stepped under the trees, "after being so hot, to get into the—into the—into what?" she went on, rather surprised at not being able to think of the word. "I mean to get under the—under the—under this, you know!" putting her hand on the trunk of the tree. "What does it call itself, I wonder? I do believe it's got no name—why, to be sure it hasn't!"

She stood silent for a minute, thinking: then she suddenly began again. "Then it really has happened, after all! And now, who am I? I will remember, if I can! I'm determined to do it!" But being determined didn't help her much, and all she could say, after a great deal of puzzling, was, "L, I know it begins with L!"

Just then a Fawn came wandering by: it looked at Alice with its large gentle eyes, but didn't seem at all frightened. "Here then! Here then!" Alice said, as she held out her hand and tried to stroke it; but it only started back a little, and then stood looking at her again.

"What do you call yourself?" the Fawn said at last. Such a soft sweet voice it had!

"I wish I knew!" thought poor Alice. She answered, rather sadly, "Nothing, just now."

"Think again," it said: "that won't do."

Alice thought, but nothing came of it. "Please, would you tell me what you call yourself?" she said timidly. "I think that might help a little."

"I'll tell you, if you'll come a little further on," the Fawn said. "I can't remember here."

So they walked on together through the wood, Alice with her arms clasped lovingly round the soft neck of the Fawn, till they came out into another open field, and here the Fawn gave a sudden bound into the air, and shook itself free from Alice's arms. "I'm a Fawn!" it cried out in a voice of delight, "and, dear me! you're a human child!" A sudden look of alarm came into its beautiful brown eyes, and in another moment it had darted away at full speed.

Alice stood looking after it, almost ready to cry with vexation at having lost her dear little fellow-traveller so suddenly. "However, I know my name now," she said, "that's some comfort. Alice—Alice—I won't forget it again. And now, which of these finger-posts ought I to follow, I wonder?"

It was not a very difficult question to answer, as there was only one road through the wood, and the two finger-posts both pointed along it. "I'll settle it," Alice said to herself, "when the road divides and they point different ways."

But this did not seem likely to happen. She went on and on, a long way, but wherever the road divided there were sure to be two finger-posts pointing the same way, one marked 'TO TWEEDLEDUM'S HOUSE,' and the other 'TO THE HOUSE OF TWEEDLEDEE.'

"I do believe," said Alice at last, "that they live in the same house! I wonder I never thought of that before—But I can't stay there long. I'll just call and say 'How d'ye do?' and ask them the way out of the wood. If I could only get to the Eighth Square before it gets dark!" So she wandered on, talking to herself as she went, till, on turning a sharp corner, she came upon two fat little men, so suddenly that she could not help starting back, but in another moment she recovered herself, feeling sure that they must be$kitap$, 1353) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 4, $kitap$IV. Tweedledum And Tweedledee$kitap$, $kitap$They were standing under a tree, each with an arm round the other's neck, and Alice knew which was which in a moment, because one of them had 'DUM' embroidered on his collar, and the other 'DEE.' "I suppose they've each got 'TWEEDLE' round at the back of the collar," she said to herself.

They stood so still that she quite forgot they were alive, and she was just looking round to see if the word 'TWEEDLE' was written at the back of each collar, when she was startled by a voice coming from the one marked 'DUM.'

"If you think we're wax-works," he said, "you ought to pay, you know. Wax-works weren't made to be looked at for nothing. Nohow!"

"Contrariwise," added the one marked 'DEE.' "if you think we're alive, you ought to speak."

"I'm sure I'm very sorry," was all Alice could say; for the words of the old song kept ringing through her head like the ticking of a clock, and she could hardly help saying them out loud:—

"Tweedledum and Tweedledee
Agreed to have a battle;
For Tweedledum said Tweedledee
Had spoiled his nice new rattle.

Just then flew down a monstrous crow,
As black as a tar-barrel;
Which frightened both the heroes so,
They quite forgot their quarrel."

"I know what you're thinking about," said Tweedledum: "but it isn't so, nohow."

"Contrariwise," continued Tweedledee, "if it was so, it might be; and if it were so, it would be: but as it isn't, it ain't. That's logic."

"I was thinking," Alice said very politely, "which is the best way out of this wood: it's getting so dark. Would you tell me, please?"

But the fat little men only looked at each other and grinned.

They looked so exactly like a couple of great schoolboys, that Alice couldn't help pointing her finger at Tweedledum, and saying "First Boy!"

"Nohow!" Tweedledum cried out briskly, and shut his mouth up again with a snap.

"Next Boy!" said Alice, passing on to Tweedledee, though she felt quite certain he would only shout out "Contrariwise!" and so he did.

"You've begun wrong!" cried Tweedledum. "The first thing in a visit is to say 'How d'ye do?' and shake hands!" And here the two brothers gave each other a hug, and then they held out the two hands that were free, to shake hands with her.

Alice did not like shaking hands with either of them first, for fear of hurting the other one's feelings; so, as the best way out of the difficulty, she took hold of both hands at once: the next moment they were dancing round in a ring. This seemed quite natural (she remembered afterwards), and she was not even surprised to hear music playing: it seemed to come from the tree under which they were dancing, and it was done (as well as she could make it out) by the branches rubbing one across the other, like fiddles and fiddle-sticks.

"But it certainly was funny," (Alice said afterwards, when she was telling her sister the history of all this,) "to find myself singing 'Here we go round the mulberry bush.' I don't know when I began it, but somehow I felt as if I'd been singing it a long long time!"

The other two dancers were fat, and very soon out of breath. "Four times round is enough for one dance," Tweedledum panted out, and they left off dancing as suddenly as they had begun: the music stopped at the same moment.

Then they let go of Alice's hands, and stood looking at her for a minute: there was a rather awkward pause, as Alice didn't know how to begin a conversation with people she had just been dancing with. "It would never do to say 'How d'ye do?' now," she said to herself: "we seem to have got beyond that, somehow!"

"I hope you're not much tired?" she said at last.

"Nohow. And thank you very much for asking," said Tweedledum.

"So much obliged!" added Tweedledee. "You like poetry?"

"Ye-es, pretty well—some poetry," Alice said doubtfully. "Would you tell me which road leads out of the wood?"

"What shall I repeat to her?" said Tweedledee, looking round at Tweedledum with great solemn eyes, and not noticing Alice's question.

"'The Walrus and the Carpenter is the longest," Tweedledum replied, giving his brother an affectionate hug.

Tweedledee began instantly:

"The sun was shining—"

Here Alice ventured to interrupt him. "If it's very long," she said, as politely as she could, "would you please tell me first which road—"

Tweedledee smiled gently, and began again:

"The sun was shining on the sea,
Shining with all his might:
He did his very best to make
The billows smooth and bright—
And this was odd, because it was
The middle of the night.

The moon was shining sulkily,
Because she thought the sun
Had got no business to be there
After the day was done—
'It's very rude of him,' she said,
'To come and spoil the fun!'

The sea was wet as wet could be,
The sands were dry as dry.
You could not see a cloud, because
No cloud was in the sky:
No birds were flying overhead—
There were no birds to fly.

The Walrus and the Carpenter
Were walking close at hand;
They wept like anything to see
Such quantities of sand:
'If this were only cleared away,'
They said, 'it would be grand!'

'If seven maids with seven mops
Swept it for half a year,
Do you suppose,' the Walrus said,
'That they could get it clear?'

'I doubt it,' said the Carpenter,
And shed a bitter tear.

'O Oysters, come and walk with us!'
The Walrus did beseech.
'A pleasant walk, a pleasant talk,
Along the briny beach:
We cannot do with more than four,
To give a hand to each.

The eldest Oyster looked at him,
But never a word he said:
The eldest Oyster winked his eye,
And shook his heavy head—
Meaning to say he did not choose
To leave the oyster-bed.

But four young Oysters hurried up,
All eager for the treat:
Their coats were brushed, their faces washed,
Their shoes were clean and neat—

And this was odd, because, you know,
They hadn't any feet.

Four other Oysters followed them,
And yet another four;
And thick and fast they came at last,
And more, and more, and more—
All hopping through the frothy waves,
And scrambling to the shore.

The Walrus and the Carpenter
Walked on a mile or so,
And then they rested on a rock
Conveniently low:
And all the little Oysters stood
And waited in a row.

'The time has come,' the Walrus said,
'To talk of many things:
Of shoes—and ships—and sealing-wax—
Of cabbages—and kings—

And why the sea is boiling hot—
And whether pigs have wings.'

'But wait a bit,' the Oysters cried,
'Before we have our chat;
For some of us are out of breath,
And all of us are fat!'
'No hurry!' said the Carpenter.
They thanked him much for that.

'A loaf of bread,' the Walrus said,
'Is what we chiefly need:

Pepper and vinegar besides
Are very good indeed—
Now if you are ready, Oysters dear,
We can begin to feed!

'But not on us!' the Oysters cried,
Turning a little blue.
'After such kindness, that would be
A dismal thing to do!'
'The night is fine,' the Walrus said.
'Do you admire the view?

'It was so kind of you to come!
And you are very nice!'
The Carpenter said nothing but
'Cut us another slice:
I wish you were not quite so deaf—
I've had to ask you twice!'

'It seems a shame,' the Walrus said,
'To play them such a trick,

After we've brought them out so far,
And made them trot so quick!'
The Carpenter said nothing but
'The butter's spread too thick!'

'I weep for you,' the Walrus said.
'I deeply sympathize!
With sobs and tears he sorted out
Those of the largest size,
Holding his pocket-handkerchief
Before his streaming eyes.

'O Oysters,' said the Carpenter,
'You've had a pleasant run!
Shall we be trotting home again?'
But answer came there none—
And this was scarcely odd, because
They'd eaten every one."

"I like the Walrus best," said Alice: "because you see he was a little sorry for the poor oysters."

"He ate more than the Carpenter, though," said Tweedledee. "You see he held his handkerchief in front, so that the Carpenter couldn't count how many he took: contrariwise."

"That was mean!" Alice said indignantly. "Then I like the Carpenter best—if he didn't eat so many as the Walrus."

"But he ate as many as he could get," said Tweedledum.

This was a puzzler. After a pause, Alice began, "Well! They were both very unpleasant characters—" Here she checked herself in some alarm, at hearing something that sounded to her like the puffing of a large steam-engine in the wood near them, though she feared it was more likely to be a wild beast. "Are there any lions or tigers about here?" she asked timidly.

"It's only the Red King snoring," said Tweedledee.

"Come and look at him!" the brothers cried, and they each took one of Alice's hands, and led her up to where the King was sleeping.

"Isn't he a lovely sight" said Tweedledum.

Alice couldn't say honestly that he was. He had a tall red night-cap on, with a tassel, and he was lying crumpled up into a sort of untidy heap, and snoring loud—"fit to snore his head off!" as Tweedledum remarked.

"I'm afraid he'll catch cold with lying on the damp grass," said Alice, who was a very thoughtful little girl.

"He's dreaming now," said Tweedledee; "and what do you think he's dreaming about?"

Alice said "Nobody can guess that."

"Why, about you!" Tweedledee exclaimed, clapping his hands triumphantly. "And if he left off dreaming about you, where do you suppose you'd be?"

"Where I am now, of course," said Alice.

"Not you!" Tweedledee retorted contemptuously. "You'd be nowhere. Why, you're only a sort of thing in his dream!"

"If that there King was to wake," added Tweedledum, "you'd go out—bang!—just like a candle!"

"I shouldn't!" Alice exclaimed indignantly. "Besides, if I'm only a sort of thing in his dream, what are you, I should like to know?"

"Ditto," said Tweedledum.

"Ditto, ditto!" cried Tweedledee.

He shouted this so loud that Alice couldn't help saying, "Hush! You'll be waking him, I'm afraid, if you make so much noise."

"Well, it's no use your talking about waking him," said Tweedledum, "when you're only one of the things in his dream. You know very well you're not real."

"I am real!" said Alice, and began to cry.

"You won't make yourself a bit realler by crying," Tweedledee remarked: "there's nothing to cry about."

"If I wasn't real," Alice said—half-laughing through her tears, it all seemed so ridiculous—"I shouldn't be able to cry."

"I hope you don't suppose those are real tears?" Tweedledum interrupted in a tone of great contempt.

"I know they're talking nonsense," Alice thought to herself: "and it's foolish to cry about it." So she brushed away her tears, and went on as cheerfully as she could, "At any rate I'd better be getting out of the wood, for really it's coming on very dark. Do you think it's going to rain?"

Tweedledum spread a large umbrella over himself and his brother, and looked up into it.

"No, I don't think it is," he said: "at least not under here. Nohow."

"But it may rain outside?"

"It may—if it chooses," said Tweedledee: "we've no objection. Contrariwise."

"Selfish things!" thought Alice, and she was just going to say "Good-night" and leave them, when Tweedledum sprang out from under the umbrella, and seized her by the wrist.

"Do you see that?" he said, in a voice choking with passion, and his eyes grew large and yellow all in a moment, as he pointed with a trembling finger at a small white thing lying under the tree.

"It's only a rattle," Alice said, after a careful examination of the little white thing. "Not a rattle-snake, you know," she added hastily, thinking that he was frightened: "only an old rattle—quite old and broken."

"I knew it was!" cried Tweedledum, beginning to stamp about wildly and tear his hair. "It's spoilt, of course!" Here he looked at Tweedledee, who immediately sat down on the ground, and tried to hide himself under the umbrella.

Alice laid her hand upon his arm, and said in a soothing tone, "You needn't be so angry about an old rattle."

"But it isn't old!" Tweedledum cried, in a greater fury than ever. "It's new, I tell you—I bought it yesterday—my nice new RATTLE!" and his voice rose to a perfect scream.

All this time Tweedledee was trying his best to fold up the umbrella, with himself in it: which was such an extraordinary thing to do, that it quite took off Alice's attention from the angry brother. But he couldn't quite succeed, and it ended in his rolling over, bundled up in the umbrella, with only his head out: and there he lay, opening and shutting his mouth and his large eyes—"looking more like a fish than anything else," Alice thought.

"Of course you agree to have a battle?" Tweedledum said in a calmer tone.

"I suppose so," the other sulkily replied, as he crawled out of the umbrella: "only she must help us to dress up, you know."

So the two brothers went off hand-in-hand into the wood, and returned in a minute with their arms full of things such as bolsters, blankets, hearth-rugs, table-cloths, dish-covers, and coal-scuttles. "I hope you're a good hand at pinning and tying strings?" Tweedledum remarked. "Every one of these things has got to go on, somehow or other."

Alice said afterwards she had never seen such a fuss made about anything in all her life—the way those two bustled about—and the quantity of things they put on—and the trouble they gave her in tying strings and fastening buttons—"Really they'll be more like bundles of old clothes than anything else, by the time they're ready!" she said to herself, as she arranged a bolster round the neck of Tweedledee, "to keep his head from being cut off," as he said.

"You know," he added very gravely, "it's one of the most serious things that can possibly happen to one in a battle—to get one's head cut off."

Alice laughed loud: but she managed to turn it into a cough, for fear of hurting his feelings.

"Do I look very pale?" said Tweedledum, coming up to have his helmet tied on. (He called it a helmet, though it certainly looked much more like a saucepan.)

"Well—yes—a little," Alice replied gently.

"I'm very brave generally," he went on in a low voice: "only to-day I happen to have a headache."

"And I've got a toothache!" said Tweedledee, who had overheard the remark. "I'm far worse than you!"

"Then you'd better not fight to-day," said Alice, thinking it a good opportunity to make peace.

"We must have a bit of a fight, but I don't care about going on long," said Tweedledum. "What's the time now?"

Tweedledee looked at his watch, and said "Half-past four."

"Let's fight till six, and then have dinner," said Tweedledum.

"Very well," the other said, rather sadly: "and she can watch us—only you'd better not come very close," he added: "I generally hit everything I can see—when I get really excited."

"And I hit every thing within reach," cried Tweedledum, "whether I can see it or not!"

Alice laughed. "You must hit the trees pretty often, I should think," she said.

Tweedledum looked round him with a satisfied smile. "I don't suppose," he said, "there'll be a tree left standing, for ever so far round, by the time we've finished!"

"And all about a rattle!" said Alice, still hoping to make them a little ashamed of fighting for such a trifle.

"I shouldn't have minded it so much," said Tweedledum, "if it hadn't been a new one."

"I wish the monstrous crow would come!" thought Alice.

"There's only one sword, you know," Tweedledum said to his brother: "but you can have the umbrella—it's quite as sharp. Only we must begin quick. It's getting as dark as it can."

"And darker," said Tweedledee.

It was getting dark so suddenly that Alice thought there must be a thunderstorm coming on. "What a thick black cloud that is!" she said. "And how fast it comes! Why, I do believe it's got wings!"

"It's the crow!" Tweedledum cried out in a shrill voice of alarm: and the two brothers took to their heels and were out of sight in a moment.

Alice ran a little way into the wood, and stopped under a large tree. "It can never get at me here," she thought: "it's far too large to squeeze itself in among the trees. But I wish it wouldn't flap its wings so—it makes quite a hurricane in the wood—here's somebody's shawl being blown away!"$kitap$, 1394) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 5, $kitap$V. Wool And Water$kitap$, $kitap$She caught the shawl as she spoke, and looked about for the owner: in another moment the White Queen came running wildly through the wood, with both arms stretched out wide, as if she were flying, and Alice very civilly went to meet her with the shawl.

"I'm very glad I happened to be in the way," Alice said, as she helped her to put on her shawl again.

The White Queen only looked at her in a helpless frightened sort of way, and kept repeating something in a whisper to herself that sounded like "Bread-and-butter, bread-and-butter," and Alice felt that if there was to be any conversation at all, she must manage it herself. So she began rather timidly: "Am I addressing the White Queen?"

"Well, yes, if you call that a-dressing," the Queen said. "It isn't my notion of the thing, at all."

Alice thought it would never do to have an argument at the very beginning of their conversation, so she smiled and said, "If your Majesty will only tell me the right way to begin, I'll do it as well as I can."

"But I don't want it done at all!" groaned the poor Queen. "I've been a-dressing myself for the last two hours."

It would have been all the better, as it seemed to Alice, if she had got some one else to dress her, she was so dreadfully untidy. "Every single thing's crooked," Alice thought to herself, "and she's all over pins!—May I put your shawl straight for you?" she added aloud.

"I don't know what's the matter with it!" the Queen said, in a melancholy voice. "It's out of temper, I think. I've pinned it here, and I've pinned it there, but there's no pleasing it!"

"It can't go straight, you know, if you pin it all on one side," Alice said, as she gently put it right for her; "and, dear me, what a state your hair is in!"

"The brush has got entangled in it!" the Queen said with a sigh. "And I lost the comb yesterday."

Alice carefully released the brush, and did her best to get the hair into order. "Come, you look rather better now!" she said, after altering most of the pins. "But really you should have a lady's-maid!"

"I'm sure I'll take you with pleasure!" the Queen said. "Twopence a week, and jam every other day."

Alice couldn't help laughing, as she said, "I don't want you to hire me—and I don't care for jam."

"It's very good jam," said the Queen.

"Well, I don't want any to-day, at any rate."

"You couldn't have it if you did want it," the Queen said. " The rule is, jam to-morrow and jam yesterday—but never jam to-day."

"It must come sometimes to 'jam to-day,'" Alice objected.

"No, it can't," said the Queen. "It's jam every other day: to-day isn't any other day, you know."

"I don't understand you," said Alice. "It's dreadfully confusing!"

"That's the effect of living backwards," the Queen said kindly: "it always makes one a little giddy at first—"

"Living backwards!" Alice repeated in great astonishment. "I never heard of such a thing!"

"—but there's one great advantage in it, that one's memory works both ways."

"I'm sure mine only works one way," Alice remarked. "I can't remember things before they happen."

"It's a poor sort of memory that only works backwards," the Queen remarked.

"What sort of things do you remember best?" Alice ventured to ask.

"Oh, things that happened the week after next," the Queen replied in a careless tone.

"For instance, now," she went on, sticking a large piece of plaster on her finger as she spoke, "there's the King's Messenger. He's in prison now, being punished: and the trial doesn't even begin till next Wednesday: and of course the crime comes last of all."

"Suppose he never commits the crime?" said Alice.

"That would be all the better, wouldn't it?" the Queen said, as she bound the plaster round her finger with a bit of ribbon.

Alice felt there was no denying that. "Of course it would be all the better," she said: "but it wouldn't be all the better his being punished."

"You're wrong there, at any rate," said the Queen: "were you ever punished?"

"Only for faults," said Alice.

"And you were all the better for it, I know!" the Queen said triumphantly.

"Yes, but then I had done the things I was punished for," said Alice: "that makes all the difference."

"But if you hadn't done them," the Queen said, "that would have been better still; better, and better, and better!" Her voice went higher with each "better," till it got quite to a squeak at last.

Alice was just beginning to say "There's a mistake somewhere—," when the Queen began screaming, so loud that she had to leave the sentence unfinished. "Oh, oh, oh!" shouted the Queen, shaking her hand about as if she wanted to shake it off. "My finger's bleeding! Oh, oh, oh, oh!"

Her screams were so exactly like the whistle of a steam-engine, that Alice had to hold both her hands over her ears.

"What is the matter?" she said, as soon as there was a chance of making herself heard. "Have you pricked your finger?"

"I haven't pricked it yet," the Queen said, "but I soon shall—oh, oh, oh!"

"When do you expect to do it?" Alice asked, feeling very much inclined to laugh.

"When I fasten my shawl again," the poor Queen groaned out: "the brooch will come undone directly. Oh, oh!" As she said the words the brooch flew open, and the Queen clutched wildly at it, and tried to clasp it again.

"Take care!" cried Alice. "You're holding it all crooked!" And she caught at the brooch; but it was too late: the pin had slipped, and the Queen had pricked her finger.

"That accounts for the bleeding, you see," she said to Alice with a smile. "Now you understand the way things happen here."

"But why don't you scream now?" Alice asked, holding her hands ready to put over her ears again.

"Why, I've done all the screaming already," said the Queen. "What would be the good of having it all over again?"

By this time it was getting light. "The crow must have flown away, I think," said Alice: "I'm so glad it's gone. I thought it was the night coming on."

"I wish I could manage to be glad!" the Queen said. "Only I never can remember the rule. You must be very happy, living in this wood, and being glad whenever you like!"

"Only it is so very lonely here!" Alice said in a melancholy voice; and at the thought of her loneliness two large tears came rolling down her cheeks.

"Oh, don't go on like that!" cried the poor Queen, wringing her hands in despair. "Consider what a great girl you are. Consider what a long way you've come to-day. Consider what o'clock it is. Consider anything, only don't cry!"

Alice could not help laughing at this, even in the midst of her tears. "Can you keep from crying by considering things?" she asked.

"That's the way it's done," the Queen said with great decision: "nobody can do two things at once, you know. Let's consider your age to begin with—how old are you?"

"I'm seven and a half exactly."

"You needn't say 'exactually,'" the Queen remarked: "I can believe it without that. Now I'll give you something to believe. I'm just one hundred and one, five months and a day."

"I can't believe that!" said Alice.

"Can't you?" the Queen said in a pitying tone. "Try again: draw a long breath, and shut your eyes."

Alice laughed. "There's no use trying," she said: "one can't believe impossible things."

"I daresay you haven't had much practice," said the Queen. "When I was your age, I always did it for half-an-hour a day. Why, sometimes I've believed as many as six impossible things before breakfast. There goes the shawl again!"

The brooch had come undone as she spoke, and a sudden gust of wind blew the Queen's shawl across a little brook. The Queen spread out her arms again, and went flying after it, and this time she succeeded in catching it for herself. "I've got it!" she cried in a triumphant tone. "Now you shall see me pin it on again, all by myself!"

"Then I hope your finger is better now?" Alice said very politely, as she crossed the little brook after the Queen.

****** ***** ******

"Oh, much better! " cried the Queen, her voice rising into a squeak as she went on. "Much be-etter! Be-etter! Be-e-e-etter! Be-e-ehh!" The last word ended in a long bleat, so like a sheep that Alice quite started.

She looked at the Queen, who seemed to have suddenly wrapped herself up in wool. Alice rubbed her eyes, and looked again. She couldn't make out what had happened at all. Was she in a shop? And was that really—was it really a sheep that was sitting on the other side of the counter? Rub as she would, she could make nothing more of it: she was in a little dark shop, leaning with her elbows on the counter, and opposite to her was an old Sheep, sitting in an arm-chair knitting, and every now and then leaving off to look at her through a great pair of spectacles.

"What is it you want to buy?" the Sheep said at last, looking up for a moment from her knitting.

"I don't quite know yet," Alice said very gently. "I should like to look all round me first, if I might."

"You may look in front of you, and on both sides, if you like," said the Sheep; "but you can't look all round you—unless you've got eyes at the back of your head."

But these, as it happened, Alice had not got: so she contented herself with turning round, looking at the shelves as she came to them.

The shop seemed to be full of all manner of curious things—but the oddest part of it all was, that whenever she looked hard at any shelf, to make out exactly what it had on it, that particular shelf was always quite empty: though the others round it were crowded as full as they could hold.

"Things flow about so here!" she said at last in a plaintive tone, after she had spent a minute or so in vainly pursuing a large bright thing, that looked sometimes like a doll and sometimes like a work-box, and was always in the shelf next above the one she was looking at. "And this one is the most provoking of all—but I'll tell you what—" she added, as a sudden thought struck her, "I'll follow it up to the very top shelf of all. It'll puzzle it to go through the ceiling, I expect!"

But even this plan failed: the 'thing' went through the ceiling as quietly as possible, as if it were quite used to it.

"Are you a child or a teetotum?" the Sheep said, as she took up another pair of needles. "You'll make me giddy soon, if you go on turning round like that." She was now working with fourteen pairs at once, and Alice couldn't help looking at her in great astonishment.

"How can she knit with so many?" the puzzled child thought to herself. "She gets more and more like a porcupine every minute!"

"Can you row?" the Sheep asked, handing her a pair of knitting-needles as she spoke.

"Yes, a little—but not on land—and not with needles—" Alice was beginning to say, when suddenly the needles turned into oars in her hands, and she found they were in a little boat, gliding along between banks: so there was nothing for it but to do her best.

"Feather!" cried the Sheep, as she took up another pair of needles.

This didn't sound like a remark that needed any answer, so Alice said nothing, but pulled away. There was something very queer about the water, she thought, as every now and then the oars got fast in it, and would hardly come out again.

"Feather! Feather!" the Sheep cried again, taking more needles. "You'll be catching a crab directly."

"A dear little crab!" thought Alice. "I should like that."

"Didn't you hear me say 'Feather'?" the Sheep cried angrily, taking up quite a bunch of needles.

"Indeed I did," said Alice: "you've said it very often—and very loud. Please, where are the crabs?"

"In the water, of course!" said the Sheep, sticking some of the needles into her hair, as her hands were full. "Feather, I say!"

"Why do you say 'Feather' so often?" Alice asked at last, rather vexed. "I'm not a bird!"

"You are," said the Sheep: "you're a little goose."

This offended Alice a little, so there was no more conversation for a minute or two, while the boat glided gently on, sometimes among beds of weeds (which made the oars stick fast in the water, worse than ever), and sometimes under trees, but always with the same tall river-banks frowning over their heads.

"Oh, please! There are some scented rushes!" Alice cried in a sudden transport of delight. "There really are—and such beauties!"

"You needn't say 'please' to me about 'em," the Sheep said, without looking up from her knitting: "I didn't put 'em there, and I'm not going to take 'em away."

"No, but I meant—please, may we wait and pick some?" Alice pleaded. "If you don't mind stopping the boat for a minute."

"How am I to stop it?" said the Sheep. "If you leave off rowing, it'll stop of itself."

So the boat was left to drift down the stream as it would, till it glided gently in among the waving rushes. And then the little sleeves were carefully rolled up, and the little arms were plunged in elbow-deep, to get hold of the rushes a good long way down before breaking them off—and for a while Alice forgot all about the Sheep and the knitting, as she bent over the side of the boat, with just the ends of her tangled hair dipping into the water—while with bright eager eyes she caught at one bunch after another of the darling scented rushes.

"I only hope the boat won't tipple over!" she said to herself. "Oh, what a lovely one! Only I couldn't quite reach it." And it certainly did seem a little provoking ("almost as if it happened on purpose," she thought) that, though she managed to pick plenty of beautiful rushes as the boat glided by, there was always a more lovely one that she couldn't reach.

"The prettiest are always further!" she said at last, with a sigh at the obstinacy of the rushes in growing so far off, as, with flushed cheeks and dripping hair and hands, she scrambled back into her place, and began to arrange her new-found treasures.

What mattered it to her just then that the rushes had begun to fade, and to lose all their scent and beauty, from the very moment that she picked them? Even real scented rushes, you know, last only a very little while—and these, being dream-rushes, melted away almost like snow, as they lay in heaps at her feet—but Alice hardly noticed this, there were so many other curious things to think about.

They hadn't gone much farther before the blade of one of the oars got fast in the water and wouldn't come out again (so Alice explained it afterwards), and the consequence was that the handle of it caught her under the chin, and, in spite of a series of little shrieks of 'Oh, oh, oh!' from poor Alice, it swept her straight off the seat, and down among the heap of rushes.

However, she wasn't a bit hurt, and was soon up again: the Sheep went on with her knitting all the while, just as if nothing had happened. "That was a nice crab you caught!" she remarked, as Alice got back into her place, very much relieved to find herself still in the boat.

"Was it? I didn't see it," said Alice, peeping cautiously over the side of the boat into the dark water. "I wish it hadn't let go—I should so like a little crab to take home with me!" But the Sheep only laughed scornfully, and went on with her knitting.

"Are there many crabs here?" said Alice.

"Crabs, and all sorts of things," said the Sheep: "plenty of choice, only make up your mind. Now, what do you want to buy?"

"To buy!" Alice echoed in a tone that was half astonished and half frightened—for the oars, and the boat, and the river, had vanished all in a moment, and she was back again in the little dark shop.

"I should like to buy an egg, please," she said timidly. "How do you sell them?"

"Fivepence farthing for one—twopence for two," the Sheep replied.

"Then two are cheaper than one?" Alice said in a surprised tone, taking out her purse.

"Only you must eat them both, if you buy two," said the Sheep.

"Then I'll have one, please," said Alice, as she put the money down on the counter. For she thought to herself, "They mightn't be at all nice, you know."

The Sheep took the money, and put it away in a box: then she said "I never put things into people's hands—that would never do—you must get it for yourself." And so saying, she went off to the other end of the shop, and set the egg upright on a shelf.

"I wonder why it wouldn't do?" thought Alice, as she groped her way among the tables and chairs, for the shop was very dark towards the end. "The egg seems to get further away the more I walk towards it. Let me see, is this a chair? Why, it's got branches, I declare! How very odd to find trees growing here! And actually here's a little brook! Well, this is the very queerest shop I ever saw!"

***** **** *****

So she went on, wondering more and more at every step, as everything turned into a tree the moment she came up to it, and she quite expected the egg to do the same.$kitap$, 1456) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 6, $kitap$VI. Humpty Dumpty$kitap$, $kitap$However, the egg only got larger and larger, and more and more human: when she had come within a few yards of it, she saw that it had eyes and a nose and mouth; and when she had come close to it, she saw clearly that it was HUMPTY DUMPTY himself. "It can't be anybody else!" she said to herself. "I'm as certain of it, as if his name were written all over his face."

It might have been written a hundred times, easily, on that enormous face. Humpty Dumpty was sitting with his legs crossed, like a Turk, on the top of a high wall—such a narrow one that Alice quite wondered how he could keep his balance—and, as his eyes were steadily fixed in the opposite direction, and he didn't take the least notice of her, she thought he must be a stuffed figure after all.

"And how exactly like an egg he is!" she said aloud, standing with her hands ready to catch him, for she was every moment expecting him to fall.

"It's very provoking," Humpty Dumpty said after a long silence, looking away from Alice as he spoke, "to be called an egg—very!"

"I said you looked like an egg, Sir," Alice gently explained. "And some eggs are very pretty, you know," she added, hoping to turn her remark into a sort of compliment.

"Some people," said Humpty Dumpty, looking away from her as usual, "have no more sense than a baby!"

Alice didn't know what to say to this: it wasn't at all like conversation, she thought, as he never said anything to her; in fact, his last remark was evidently addressed to a tree—so she stood and softly repeated to herself:—

"Humpty Dumpty sat on a wall:
Humpty Dumpty had a great fall.
All the King's horses and all the King's men
Couldn't put Humpty Dumpty in his place again."

"That last line is much too long for the poetry," she added, almost out loud, forgetting that Humpty Dumpty would hear her.

"Don't stand chattering to yourself like that," Humpty Dumpty said, looking at her for the first time, "but tell me your name and your business."

"My name is Alice, but—"

"It's a stupid name enough!" Humpty Dumpty interrupted impatiently. "What does it mean?"

"Must a name mean something?" Alice asked doubtfully.

"Of course it must," Humpty Dumpty said with a short laugh: "my name means the shape I am—and a good handsome shape it is, too. With a name like yours, you might be any shape, almost."

"Why do you sit out here all alone?" said Alice, not wishing to begin an argument.

"Why, because there's nobody with me!" cried Humpty Dumpty. "Did you think I didn't know the answer to that? Ask another."

"Don't you think you'd be safer down on the ground?" Alice went on, not with any idea of making another riddle, but simply in her good-natured anxiety for the queer creature. "That wall is so very narrow!"

"What tremendously easy riddles you ask!" Humpty Dumpty growled out. "Of course I don't think so! Why, if ever I did fall off—which there's no chance of—but if I did—' Here he pursed up his lips, and looked so solemn and grand that Alice could hardly help laughing. "If I did fall," he went on, "the King has promised me—ah, you may turn pale, if you like! You didn't think I was going to say that, did you? The King has promised me—with his very own mouth—to—to—"

"To send all his horses and all his men," Alice interrupted, rather unwisely.

"Now I declare that's too bad!" Humpty Dumpty cried, breaking into a sudden passion. "You've been listening at doors—and behind trees—and down chimneys—or you couldn't have known it!"

"I haven't, indeed!" Alice said very gently. "It's in a book."

"Ah, well! They may write such things in a book," Humpty Dumpty said in a calmer tone. "That's what you call a History of England, that is. Now, take a good look at me! I'm one that has spoken to a King, I am: mayhap you'll never see such another: and to show you I'm not proud, you may shake hands with me!" And he grinned almost from ear to ear, as he leant forwards (and as nearly as possible fell off the wall in doing so) and offered Alice his hand. She watched him a little anxiously as she took it. "If he smiled much more, the ends of his mouth might meet behind," she thought: "and then I don't know what would happen to his head! I'm afraid it would come off!"

"Yes, all his horses and all his men," Humpty Dumpty went on. "They'd pick me up again in a minute, they would! However, this conversation is going on a little too fast: let's go back to the last remark but one."

"I'm afraid I can't quite remember it," Alice said very politely.

"In that case we start fresh," said Humpty Dumpty, "and it's my turn to choose a subject—" ("He talks about it just as if it was a game!" thought Alice.) "So here's a question for you. How old did you say you were?"

Alice made a short calculation, and said "Seven years and six months."

"Wrong!" Humpty Dumpty exclaimed triumphantly. "You never said a word like it!"

"I thought you meant 'How old are you?'" Alice explained.

"If I'd meant that, I'd have said it," said Humpty Dumpty.

Alice didn't want to begin another argument, so she said nothing.

"Seven years and six months!" Humpty Dumpty repeated thoughtfully. "An uncomfortable sort of age. Now if you'd asked my advice, I'd have said 'Leave off at seven'—but it's too late now."

"I never ask advice about growing," Alice said indignantly.

"Too proud?" the other enquired.

Alice felt even more indignant at this suggestion. "I mean," she said, "that one can't help growing older."

"One can't, perhaps," said Humpty Dumpty, "but two can. With proper assistance, you might have left off at seven."

"What a beautiful belt you've got on!" Alice suddenly remarked. (They had had quite enough of the subject of age, she thought: and if they really were to take turns in choosing subjects, it was her turn now.) "At least," she corrected herself on second thoughts, "a beautiful cravat, I should have said—no, a belt, I mean—I beg your pardon!" she added in dismay, for Humpty Dumpty looked thoroughly offended, and she began to wish she hadn't chosen that subject. "If only I knew," she thought to herself, "which was neck and which was waist!"

Evidently Humpty Dumpty was very angry, though he said nothing for a minute or two. When he did speak again, it was in a deep growl.

"It is a—most—provoking—thing," he said at last, "when a person doesn't know a cravat from a belt!"

"I know it's very ignorant of me," Alice said, in so humble a tone that Humpty Dumpty relented.

"It's a cravat, child, and a beautiful one, as you say. It's a present from the White King and Queen. There now!"

"Is it really?" said Alice, quite pleased to find that she had chosen a good subject, after all.

"They gave it me," Humpty Dumpty continued thoughtfully, as he crossed one knee over the other and clasped his hands round it, "they gave it me—for an un-birthday present."

"I beg your pardon?" Alice said with a puzzled air.

"I'm not offended," said Humpty Dumpty.

"I mean, what is an un-birthday present?"

"A present given when it isn't your birthday, of course."

Alice considered a little. "I like birthday presents best," she said at last.

"You don't know what you're talking about!" cried Humpty Dumpty. "How many days are there in a year?"

"Three hundred and sixty-five," said Alice.

"And how many birthdays have you?"

"One."

"And if you take one from three hundred and sixty-five, what remains?"

"Three hundred and sixty-four, of course."

Humpty Dumpty looked doubtful. "I'd rather see that done on paper," he said.

Alice couldn't help smiling as she took out her memorandum-book, and worked the sum for him:

3 6 5
1

3 6 4

Humpty Dumpty took the book, and looked at it carefully. "That seems to be done right—" he began.

"You're holding it upside down!" Alice interrupted.

"To be sure I was!" Humpty Dumpty said gaily, as she turned it round for him. "I thought it looked a little queer. As I was saying, that seems to be done right—though I haven't time to look it over thoroughly just now—and that shows that there are three hundred and sixty-four days when you might get un-birthday presents—"

"Certainly," said Alice.

"And only one for birthday presents, you know. There's glory for you!"

"I don't know what you mean by 'glory,'" Alice said.

Humpty Dumpty smiled contemptuously. "Of course you don't—till I tell you. I meant 'there's a nice knock-down argument for you!'"

"But 'glory' doesn't mean 'a nice knock-down argument,'" Alice objected.

"When I use a word," Humpty Dumpty said in rather a scornful tone, "it means just what I choose it to mean—neither more nor less."

"The question is," said Alice, "whether you can make words mean so many different things."

"The question is," said Humpty Dumpty, "which is to be master—that's all."

Alice was too much puzzled to say anything, so after a minute Humpty Dumpty began again. "They've a temper, some of them—particularly verbs, they're the proudest—adjectives you can do anything with, but not verbs—however, I can manage the whole lot of them! Impenetrability! That's what I say!"

"Would you tell me, please," said Alice, "what that means?"

"Now you talk like a reasonable child," said Humpty Dumpty, looking very much pleased. "I meant by 'impenetrability' that we've had enough of that subject, and it would be just as well if you'd mention what you mean to do next, as I suppose you don't mean to stop here all the rest of your life."

"That's a great deal to make one word mean," Alice said in a thoughtful tone.

"When I make a word do a lot of work like that," said Humpty Dumpty, "I always pay it extra."

"Oh!" said Alice. She was too much puzzled to make any other remark.

"Ah, you should see 'em come round me of a Saturday night," Humpty Dumpty went on, wagging his head gravely from side to side: "for to get their wages, you know."

(Alice didn't venture to ask what he paid them with; and so you see I can't tell you.)

"You seem very clever at explaining words, Sir," said Alice. "Would you kindly tell me the meaning of the poem called 'Jabberwocky'?"

"Let's hear it," said Humpty Dumpty. "I can explain all the poems that ever were invented and a good many that haven't been invented just yet."

This sounded very hopeful, so Alice repeated the first verse:

"’Twas brillig, and the slithy toves
Did gyre and gimble in the wabe:
All mimsy were the borogoves,
And the mome raths outgrabe."

"That's enough to begin with," Humpty Dumpty interrupted: "there are plenty of hard words there. 'Brillig' means four o'clock in the afternoon—the time when you begin broiling things for dinner."

"That'll do very well," said Alice: "and 'slithy'?"

"Well, 'slithy' means 'lithe and slimy.'

'Lithe' is the same as 'active.' You see it's like a portmanteau—there are two meanings packed up into one word."

"I see it now," Alice remarked thoughtfully: "and what are 'toves'?"

"Well, 'toves' are something like badgers—they're something like lizards—and they're something like corkscrews."

"They must be very curious-looking creatures."

"They are that," said Humpty Dumpty: "also they make their nests under sun-dials—also they live on cheese."

"And what's to 'gyre' and to 'gimble'?"

"To 'gyre' is to go round and round like a gyroscope. To 'gimble' is to make holes like a gimblet."

"And 'the wabe' is the grass-plot round a sun-dial, I suppose?" said Alice, surprised at her own ingenuity.

"Of course it is. It's called 'wabe,' you know, because it goes a long way before it, and a long way behind it—"

"And a long way beyond it on each side," Alice added.

"Exactly so. Well then, 'mimsy' is 'flimsy and miserable' (there's another portmanteau for you). And a 'borogove' is a thin shabby-looking bird with its feathers sticking out all round—something like a live mop."

"And then 'mome raths'?" said Alice. "I'm afraid I'm giving you a great deal of trouble."

"Well, a 'rath' is a sort of green pig: but 'mome' I'm not certain about. I think it's short for 'from home'—meaning that they'd lost their way, you know."

"And what does 'outgrabe' mean?"

"Well, 'outgribing' is something between bellowing and whistling, with a kind of sneeze in the middle: however, you'll hear it done, maybe—down in the wood yonder—and when you've once heard it you'll be quite content. Who's been repeating all that hard stuff to you?"

"I read it in a book," said Alice. "But I had some poetry repeated to me, much easier than that, by—Tweedledee, I think it was."

"As to poetry, you know," said Humpty Dumpty, stretching out one of his great hands, "I can repeat poetry as well as other folk, if it comes to that—"

"Oh, it needn't come to that!" Alice hastily said, hoping to keep him from beginning.

"The piece I'm going to repeat," he went on without noticing her remark, "was written entirely for your amusement."

Alice felt that in that case she really ought to listen to it, so she sat down, and said "Thank you" rather sadly.

"In winter, when the fields are white,
I sing this song for your delight—

only I don't sing it," he added, as an explanation.

"I see you don't," said Alice.

"If you can see whether I'm singing or not, you've sharper eyes than most," Humpty Dumpty remarked severely. Alice was silent.

"In spring, when woods are getting green,
I'll try and tell you what I mean."

"Thank you very much," said Alice.

"In summer, when the days are long,
Perhaps you'll understand the song:

In autumn, when the leaves are brown,
Take pen and ink, and write it down.

"I will, if I can remember it so long," said Alice.

"You needn't go on making remarks like that," Humpty Dumpty said: "they're not sensible, and they put me out."

"I sent a message to the fish:

I told them 'This is what I wish.'

The little fishes of the sea,
They sent an answer back to me.

The little fishes' answer was
'We cannot do it, Sir, because—'"

"I'm afraid I don t quite understand," said Alice.

"It gets easier further on," Humpty Dumpty replied.

"I sent to them again to say

'It will be better to obey.'

The fishes answered with a grin,
'Why, what a temper you are in!'

I told them once, I told them twice:
They would not listen to advice.

I took a kettle large and new,
Fit for the deed I had to do.

My heart went hop, my heart went thump;
I filled the kettle at the pump.

Then some one came to me and said,
'The little fishes are in bed.'

I said to him, I said it plain,
'Then you must wake them up again.'

I said it very loud and clear;
I went and shouted in his ear."

Humpty Dumpty raised his voice almost to a scream as he repeated this verse, and Alice thought with a shudder, "I wouldn't have been the messenger for anything!"

"But he was very stiff and proud;
He said 'You needn't shout so loud!'

And he was very proud and stiff;
He said 'I'd go and wake them, if—'

I took a corkscrew from the shelf:
I went to wake them up myself.

And when I found the door was locked,
I pulled and pushed and kicked and knocked.

And when I found the door was shut,
I tried to turn the handle, but—"

There was a long pause.

"Is that all?" Alice timidly asked.

"That's all," said Humpty Dumpty. "Goodbye."

This was rather sudden, Alice thought: but, after such a very strong hint that she ought to be going, she felt that it would hardly be civil to stay. So she got up, and held out her hand. "Good-bye, till we meet again!" she said as cheerfully as she could.

"I shouldn't know you again if we did meet," Humpty Dumpty replied in a discontented tone, giving her one of his fingers to shake; "you're so exactly like other people."

"The face is what one goes by, generally," Alice remarked in a thoughtful tone.

"That's just what I complain of," said Humpty Dumpty. "Your face is the same as everybody has—the two eyes, so—" (marking their places in the air with his thumb) "nose in the middle, mouth under. It's always the same. Now if you had the two eyes on the same side of the nose, for instance—or the mouth at the top—that would be some help."

"It wouldn't look nice," Alice objected. But Humpty Dumpty only shut his eyes and said "Wait till you've tried."

Alice waited a minute to see if he would speak again, but as he never opened his eyes or took any further notice of her, she said "Good-bye!" once more, and, getting no answer to this, she quietly walked away: but she couldn't help saying to herself as she went, "Of all the unsatisfactory—" (she repeated this aloud, as it was a great comfort to have such a long word to say) "of all the unsatisfactory people I ever met—" She never finished the sentence, for at this moment a heavy crash shook the forest from end to end.$kitap$, 1439) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 7, $kitap$VII. The Lion And The Unicorn$kitap$, $kitap$The next moment soldiers came running through the wood, at first in twos and threes, then ten or twenty together, and at last in such crowds that they seemed to fill the whole forest. Alice got behind a tree, for fear of being run over, and watched them go by.

She thought that in all her life she had never seen soldiers so uncertain on their feet: they were always tripping over something or other, and whenever one went down, several more always fell over him, so that the ground was soon covered with little heaps of men.

Then came the horses. Having four feet, these managed rather better than the foot-soldiers: but even they stumbled now and then; and it seemed to be a regular rule that, whenever a horse stumbled, the rider fell off instantly. The confusion got worse every moment, and Alice was very glad to get out of the wood into an open place, where she found the White King seated on the ground, busily writing in his memorandum-book.

"I've sent them all!" the King cried in a tone of delight, on seeing Alice. "Did you happen to meet any soldiers, my dear, as you came through the wood?"

"Yes, I did," said Alice: "several thousand, I should think."

"Four thousand two hundred and seven, that's the exact number," the King said, referring to his book. "I couldn't send all the horses, you know, because two of them are wanted in the game. And I haven't sent the two Messengers, either. They're both gone to the town. Just look along the road, and tell me if you can see either of them."

"I see nobody on the road," said Alice.

"I only wish I had such eyes," the King remarked in a fretful tone. "To be able to see Nobody! And at that distance too! Why, it's as much as I can do to see real people, by this light!"

All this was lost on Alice, who was still looking intently along the road, shading her eyes with one hand. "I see somebody now!" she exclaimed at last. "But he's coming very slowly—and what curious attitudes he goes into!" (For the Messenger kept skipping up and down, and wriggling like an eel, as he came along, with his great hands spread out like fans on each side.)

"Not at all," said the King. "He's an Anglo-Saxon Messenger—and those are Anglo-Saxon attitudes. He only does them when he's happy. His name is Haigha." (He pronounced it so as to rhyme with 'mayor.')

"I love my love with an H," Alice couldn't help beginning, "because he is Happy. I hate him with an H, because he is Hideous. I fed him with—with—with Ham-sandwiches and Hay. His name is Haigha, and he lives—"

"He lives on the Hill," the King remarked simply, without the least idea that he was joining in the game, while Alice was still hesitating for the name of a town beginning with H. "The other Messenger's called Hatta. I must have two, you know—to come and go. One to come, and one to go."

"I beg your pardon?" said Alice.

"It isn't respectable to beg," said the King.

"I only meant that I didn't understand," said Alice. "Why one to come and one to go?"

"Don't I tell you?" the King repeated impatiently. " I must have two—to fetch and carry. One to fetch, and one to carry."

At this moment the Messenger arrived: he was far too much out of breath to say a word, and could only wave his hands about, and make the most fearful faces at the poor King.

"This young lady loves you with an H," the King said, introducing Alice in the hope of turning off the Messenger's attention from himself—but it was no use—the Anglo-Saxon attitudes only got more extraordinary every moment, while the great eyes rolled wildly from side to side.

"You alarm me!" said the King. "I feel faint—Give me a ham sandwich!"

On which the Messenger, to Alice's great amusement, opened a bag that hung round his neck, and handed a sandwich to the King, who devoured it greedily.

"Another sandwich!" said the King.

"There's nothing but hay left now," the Messenger said, peeping into the bag.

"Hay, then," the King murmured in a faint whisper.

Alice was glad to see that it revived him a good deal. "There's nothing like eating hay when you're faint," he remarked to her, as he munched away.

"I should think throwing cold water over you would be better," Alice suggested: "—or some sal-volatile."

"I didn't say there was nothing better," the King replied. "I said there was nothing like it." Which Alice did not venture to deny.

"Who did you pass on the road?" the King went on, holding out his hand to the Messenger for some more hay.

"Nobody," said the Messenger.

"Quite right," said the King: "this young lady saw him too. So of course Nobody walks slower than you."

"I do my best," the Messenger said in a sullen tone. "I'm sure nobody walks much faster than I do!"

"He can't do that," said the King, "or else he'd have been here first. However, now you've got your breath, you may tell us what's happened in the town."

"I'll whisper it," said the Messenger, putting his hands to his mouth in the shape of a trumpet, and stooping so as to get close to the King's ear. Alice was sorry for this, as she wanted to hear the news too. However, instead of whispering, he simply shouted at the top of his voice "They're at it again!"

"Do you call that a whisper?" cried the poor King, jumping up and shaking himself. "If you do such a thing again, I'll have you buttered! It went through and through my head like an earthquake! "

"It would have to be a very tiny earthquake!" thought Alice. "Who are at it again?" she ventured to ask.

"Why, the Lion and the Unicorn, of course," said the King.

"Fighting for the crown?"

"Yes, to be sure," said the King: "and the best of the joke is, that it's my crown all the while! Let's run and see them." And they trotted off, Alice repeating to herself, as she ran, the words of the old song:—

"The Lion and the Unicorn were fighting for the crown:
The Lion beat the Unicorn all round the town.
Some gave them white bread, some gave them brown;
Some gave them plum-cake and drummed them out of town."

"Does—the one—that wins—get the crown?" she asked, as well as she could, for the run was putting her quite out of breath.

"Dear me, no!" said the King. "What an idea!"

"Would you—be good enough," Alice panted out, after running a little further, "to stop a minute—just to get—one's breath again?"

"I'm good enough," the King said, "only I'm not strong enough. You see, a minute goes by so fearfully quick. You might as well try to stop a Bandersnatch!"

Alice had no more breath for talking, so they trotted on in silence, till they came in sight of a great crowd, in the middle of which the Lion and Unicorn were fighting. They were in such a cloud of dust, that at first Alice could not make out which was which: but she soon managed to distinguish the Unicorn by his horn.

They placed themselves close to where Hatta, the other Messenger, was standing watching the fight, with a cup of tea in one hand and a piece of bread-and-butter in the other.

"He's only just out of prison, and he hadn't finished his tea when he was sent in," Haigha whispered to Alice: "and they only give them oyster-shells in there—so you see he's very hungry and thirsty. How are you, dear child?" he went on, putting his arm affectionately round Hatta's neck.

Hatta looked round and nodded, and went on with his bread-and-butter.

"Were you happy in prison, dear child?" said Haigha.

Hatta looked round once more, and this time a tear or two trickled down his cheek: but not a word would he say.

"Speak, can't you!" Haigha cried impatiently. But Hatta only munched away, and drank some more tea.

"Speak, won't you!" cried the King. "How are they getting on with the fight?"

Hatta made a desperate effort, and swallowed a large piece of bread-and-butter. "They're getting on very well," he said in a choking voice: "each of them has been down about eighty-seven times."

"Then I suppose they'll soon bring the white bread and the brown?" Alice ventured to remark.

"It's waiting for 'em now," said Hatta: "this is a bit of it as I'm eating."

There was a pause in the fight just then, and the Lion and the Unicorn sat down, panting, while the King called out "Ten minutes allowed for refreshments!" Haigha and Hatta set to work at once, carrying round trays of white and brown bread. Alice took a piece to taste, but it was very dry.

"I don't think they'll fight any more today," the King said to Hatta: "go and order the drums to begin." And Hatta went bounding away like a grasshopper.

For a minute or two Alice stood silent, watching him. Suddenly she brightened up. "Look, look!" she cried, pointing eagerly. "There's the White Queen running across the country! She came flying out of the wood over yonder—How fast those Queens can run!"

"There's some enemy after her, no doubt," the King said, without even looking round. "That wood's full of them."

"But aren't you going to run and help her?" Alice asked, very much surprised at his taking it so quietly.

"No use, no use!" said the King. "She runs so fearfully quick. You might as well try to catch a Bandersnatch! But I'll make a memorandum about her, if you like—She's a dear good creature," he repeated softly to himself, as he opened his memorandum-book. "Do you spell 'creature' with a double 'e'?"

At this moment the Unicorn sauntered by them, with his hands in his pockets. "I had the best of it this time?" he said to the King, just glancing at him as he passed.

"A little—a little," the King replied, rather nervously. "You shouldn't have run him through with your horn, you know."

"It didn't hurt him," the Unicorn said carelessly, and he was going on, when his eye happened to fall upon Alice: he turned round instantly, and stood for some time looking at her with an air of the deepest disgust.

"What—is—this?" he said at last.

"This is a child!" Haigha replied eagerly, coming in front of Alice to introduce her, and spreading out both his hands towards her in an Anglo-Saxon attitude. "We only found it to-day. It's as large as life, and twice as natural!"

"I always thought they were fabulous monsters!" said the Unicorn. "Is it alive?"

"It can talk," said Haigha, solemnly.

The Unicorn looked dreamily at Alice, and said "Talk, child."

Alice could not help her lips curling up into a smile as she began: "Do you know, I always thought Unicorns were fabulous monsters, too! I never saw one alive before!"

"Well, now that we have seen each other," said the Unicorn, "if you'll believe in me, I'll believe in you. Is that a bargain?"

"Yes, if you like," said Alice.

"Come, fetch out the plum-cake, old man!" the Unicorn went on, turning from her to the King. "None of your brown bread for me!"

"Certainly—certainly!" the King muttered, and beckoned to Haigha. "Open the bag!" he whispered. "Quick! Not that one—that's full of hay!"

Haigha took a large cake out of the bag, and gave it to Alice to hold, while he got out a dish and carving-knife. How they all came out of it Alice couldn't guess. It was just like a conjuring-trick, she thought.

The Lion had joined them while this was going on: he looked very tired and sleepy, and his eyes were half shut. "What's this!" he said, blinking lazily at Alice, and speaking in a deep hollow tone that sounded like the tolling of a great bell.

"Ah, what is it, now?" the Unicorn cried eagerly. "You'll never guess! I couldn't."

The Lion looked at Alice wearily. "Are you animal—or vegetable—or mineral?" he said, yawning at every other word.

"It's a fabulous monster!" the Unicorn cried out, before Alice could reply.

"Then hand round the plum-cake, Monster," the Lion said, lying down and putting his chin on his paws. "And sit down, both of you," (to the King and the Unicorn): "fair play with the cake, you know!"

The King was evidently very uncomfortable at having to sit down between the two great creatures; but there was no other place for him. "What a fight we might have for the crown, now!" the Unicorn said, looking slyly up at the crown, which the poor King was nearly shaking off his head, he trembled so much.

"I should win easy," said the Lion.

"I'm not so sure of that," said the Unicorn.

"Why, I beat you all round the town, you chicken!" the Lion replied angrily, half getting up as he spoke.

Here the King interrupted, to prevent the quarrel going on: he was very nervous, and his voice quite quivered. "All round the town?" he said. "That's a good long way. Did you go by the old bridge, or the market-place? You get the best view by the old bridge."

"I'm sure I don't know," the Lion growled out as he lay down again. "There was too much dust to see anything. What a time the Monster is, cutting up that cake!"

Alice had seated herself on the bank of a little brook, with the great dish on her knees, and was sawing away diligently with the knife.

"It's very provoking!" she said, in reply to the Lion (she was getting quite used to being called 'the Monster'). "I've cut several slices already, but they always join on again!"

"You don't know how to manage Looking-glass cakes," the Unicorn remarked. "Hand it round first, and cut it afterwards."

This sounded nonsense, but Alice very obediently got up, and carried the dish round, and the cake divided itself into three pieces as she did so. "Now cut it up," said the Lion, as she returned to her place with the empty dish.

"I say, this isn't fair!" cried the Unicorn, as Alice sat with the knife in her hand, very much puzzled how to begin. "The Monster has given the Lion twice as much as me!"

"She's kept none for herself, anyhow," said the Lion. "Do you like plum-cake, Monster?"

But before Alice could answer him, the drums began.

Where the noise came from, she couldn't make out: the air seemed full of it, and it rang through and through her head till she felt quite deafened. She started to her feet and sprang across the little brook in her terror,

****** ***** ******

and had just time to see the Lion and the Unicorn rise to their feet, with angry looks at being interrupted in their feast, before she dropped to her knees, and put her hands over her ears, vainly trying to shut out the dreadful uproar.

"If that doesn't 'drum them out of town,'" she thought to herself, "nothing ever will!"$kitap$, 1233) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 8, $kitap$VIII. "It's My Own Invention."$kitap$, $kitap$After a while the noise seemed gradually to die away, till all was dead silence, and Alice lifted up her head in some alarm. There was no one to be seen, and her first thought was that she must have been dreaming about the Lion and the Unicorn and those queer Anglo-Saxon Messengers. However, there was the great dish still lying at her feet, on which she had tried to cut the plum-cake, "So I wasn't dreaming, after all," she said to herself, "unless—unless we're all part of the same dream. Only I do hope it's my dream, and not the Red King's! I don't like belonging to another person's dream," she went on in a rather complaining tone: "I've a great mind to go and wake him, and see what happens!"

At this moment her thoughts were interrupted by a loud shouting of "Ahoy! Ahoy! Check!" and a Knight, dressed in crimson armour, came galloping down upon her, brandishing a great club. Just as he reached her, the horse stopped suddenly: "You're my prisoner!" the Knight cried, as he tumbled off his horse.

Startled as she was, Alice was more frightened for him than for herself at the moment, and watched him with some anxiety as he mounted again. As soon as he was comfortably in the saddle, he began once more "You're my—" but here another voice broke in "Ahoy! Ahoy! Check!" and Alice looked round in some surprise for the new enemy.

This time it was a White Knight. He drew up at Alice's side, and tumbled off his horse just as the Red Knight had done: then he got on again, and the two Knights sat and looked at each other for some time without speaking. Alice looked from one to the other in some bewilderment.

"She's my prisoner, you know!" the Red Knight said at last.

"Yes, but then I came and rescued her!" the White Knight replied.

"Well, we must fight for her, then," said the Red Knight, as he took up his helmet (which hung from the saddle, and was something the shape of a horse's head), and put it on.

"You will observe the Rules of Battle, of course?" the White Knight remarked, putting on his helmet too.

"I always do," said the Red Knight, and they began banging away at each other with such fury that Alice got behind a tree to be out of the way of the blows.

"I wonder, now, what the Rules of Battle are," she said to herself, as she watched the fight, timidly peeping out from her hiding-place: "one Rule seems to be, that if one Knight hits the other, he knocks him off his horse, and if he misses, he tumbles off himself—and another Rule seems to be that they hold their clubs with their arms, as if they were Punch and Judy—What a noise they make when they tumble! Just like a whole set of fire-irons falling into the fender! And how quiet the horses are! They let them get on and off them just as if they were tables!"

Another Rule of Battle, that Alice had not noticed, seemed to be that they always fell on their heads, and the battle ended with their both falling off in this way, side by side: when they got up again, they shook hands, and then the Red Knight mounted and galloped off.

"It was a glorious victory, wasn't it?" said the White Knight, as he came up panting.

"I don't know," Alice said doubtfully. "I don't want to be anybody's prisoner. I want to be a Queen."

"So you will, when you've crossed the next brook," said the White Knight. "I'll see you safe to the end of the wood—and then I must go back, you know. That's the end of my move."

"Thank you very much," said Alice. "May I help you off with your helmet?" It was evidently more than he could manage by himself; however, she managed to shake him out of it at last.

"Now one can breathe more easily," said the Knight, putting back his shaggy hair with both hands, and turning his gentle face and large mild eyes to Alice. She thought she had never seen such a strange-looking soldier in all her life.

He was dressed in tin armour, which seemed to fit him very badly, and he had a queer-shaped little deal box fastened across his shoulders, upside-down, and with the lid hanging open. Alice looked at it with great curiosity.

"I see you're admiring my little box," the Knight said in a friendly tone. "It's my own invention—to keep clothes and sandwiches in. You see I carry it upside-down, so that the rain can't get in."

"But the things can get out," Alice gently remarked. "Do you know the lid's open?"

"I didn't know it," the Knight said, a shade of vexation passing over his face. "Then all the things must have fallen out! And the box is no use without them." He unfastened it as he spoke, and was just going to throw it into the bushes, when a sudden thought seemed to strike him, and he hung it carefully on a tree. "Can you guess why I did that?" he said to Alice.

Alice shook her head.

"In hopes some bees may make a nest in it—then I should get the honey."

"But you've got a bee-hive—or something like one—fastened to the saddle," said Alice.

"Yes, it's a very good bee-hive," the Knight said in a discontented tone, "one of the best kind. But not a single bee has come near it yet. And the other thing is a mouse-trap. I suppose the mice keep the bees out—or the bees keep the mice out, I don't know which."

"I was wondering what the mouse-trap was for," said Alice. "It isn't very likely there would be any mice on the horse's back."

"Not very likely, perhaps," said the Knight; "but if they do come, I don't choose to have them running all about."

"You see," he went on after a pause, "it's as well to be provided for everything. That's the reason the horse has all those anklets round his feet."

"But what are they for?" Alice asked in a tone of great curiosity.

"To guard against the bites of sharks," the Knight replied. "It's an invention of my own. And now help me on. I'll go with you to the end of the wood—What's that dish for?"

"It's meant for plum-cake," said Alice.

"We'd better take it with us," the Knight said. " It'll come in handy if we find any plum-cake. Help me to get it into this bag."

This took a long time to manage, though Alice held the bag open very carefully, because the Knight was so very awkward in putting in the dish: the first two or three times that he tried he fell in himself instead. "It's rather a tight fit, you see," he said, as they got it in at last; "there are so many candlesticks in the bag." And he hung it to the saddle, which was already loaded with bunches of carrots, and fire-irons, and many other things.

"I hope you've got your hair well fastened on?" he continued, as they set off.

"Only in the usual way," Alice said, smiling.

"That's hardly enough," he said, anxiously. "You see the wind is so very strong here. It's as strong as soup."

"Have you invented a plan for keeping the hair from being blown off?" Alice enquired.

"Not yet," said the Knight. "But I've got a plan for keeping it from falling off."

"I should like to hear it, very much."

"First you take an upright stick," said the Knight. "Then you make your hair creep up it, like a fruit-tree. Now the reason hair falls off is because it hangs down—things never fall upwards, you know. It's a plan of my own invention. You may try it if you like."

It didn't sound a comfortable plan, Alice thought, and for a few minutes she walked on in silence, puzzling over the idea, and every now and then stopping to help the poor Knight, who certainly was not a good rider.

Whenever the horse stopped (which it did very often), he fell off in front; and whenever it went on again (which it generally did rather suddenly), he fell off behind. Otherwise he kept on pretty well, except that he had a habit of now and then falling off sideways; and as he generally did this on the side on which Alice was walking, she soon found that it was the best plan not to walk quite close to the horse.

"I'm afraid you've not had much practice in riding," she ventured to say, as she was helping him up from his fifth tumble.

The Knight looked very much surprised, and a little offended at the remark. "What makes you say that?" he asked, as he scrambled back into the saddle, keeping hold of Alice's hair with one hand, to save himself from falling over on the other side.

"Because people don't fall off quite so often, when they've had much practice."

"I've had plenty of practice," the Knight said very gravely: "plenty of practice!"

Alice could think of nothing better to say than "Indeed?" but she said it as heartily as she could. They went on a little way in silence after this, the Knight with his eyes shut, muttering to himself, and Alice watching anxiously for the next tumble.

"The great art of riding," the Knight suddenly began in a loud voice, waving his right arm as he spoke, "is to keep—" Here the sentence ended as suddenly as it had begun, as the Knight fell heavily on the top of his head exactly in the path where Alice was walking. She was quite frightened this time, and said in an anxious tone, as she picked him up, "I hope no bones are broken?"

"None to speak of," the Knight said, as if he didn't mind breaking two or three of them. "The great art of riding, as I was saying, is—to keep your balance properly. Like this, you know—"

He let go the bridle, and stretched out both his arms to show Alice what he meant, and this time he fell flat on his back, right under the horse's feet.

"Plenty of practice!" he went on repeating, all the time that Alice was getting him on his feet again. "Plenty of practice!"

"It's too ridiculous!" cried Alice, losing all her patience this time. "You ought to have a wooden horse on wheels, that you ought!"

"Does that kind go smoothly?" the Knight asked in a tone of great interest, clasping his arms round the horse's neck as he spoke, just in time to save himself from tumbling off again.

"Much more smoothly than a live horse," Alice said, with a little scream of laughter, in spite of all she could do to prevent it.

"I'll get one," the Knight said thoughtfully to himself. "One or two—several."

There was a short silence after this, and then the Knight went on again. "I'm a great hand at inventing things. Now, I daresay you noticed, the last time you picked me up, that I was looking rather thoughtful?"

"You were a little grave," said Alice.

"Well, just then I was inventing a new way of getting over a gate—would you like to hear it? "

"Very much indeed," Alice said politely.

"I'll tell you how I came to think of it," said the Knight. "You see, I said to myself, 'The only difficulty is with the feet: the head is high enough already.' Now, first I put my head on the top of the gate—then the head's high enough—then I stand on my head—then the feet are high enough you see—then I'm over, you see."

"Yes, I suppose you'd be over when that was done," Alice said thoughtfully: "but don't you think it would be rather hard?"

"I haven't tried it yet," the Knight said, gravely: "so I can't tell for certain—but I'm afraid it would be a little hard."

He looked so vexed at the idea, that Alice changed the subject hastily. "What a curious helmet you've got!" she said cheerfully. "Is that your invention too?"

The Knight looked down proudly at his helmet, which hung from the saddle. "Yes," he said, "but I've invented a better one than that—like a sugar-loaf. When I used to wear it, if I fell off the horse, it always touched the ground directly. So I had a very little way to fall, you see—But there was the danger of falling into it, to be sure. That happened to me once—and the worst of it was, before I could get out again, the other White Knight came and put it on. He thought it was his own helmet."

The Knight looked so solemn about it that Alice did not dare to laugh. "I'm afraid you must have hurt him," she said in a trembling voice, "being on the top of his head."

"I had to kick him, of course," the Knight said, very seriously. "And then he took the helmet off again—but it took hours and hours to get me out. I was as fast as—as lightning, you know."

"But that's a different kind of fastness," Alice objected.

The Knight shook his head. "It was all kinds of fastness with me, I can assure you!" he said. He raised his hands in some excitement as he said this, and instantly rolled out of the saddle, and fell headlong into a deep ditch.

Alice ran to the side of the ditch to look for him. She was rather startled by the fall, as for some time he had kept on very well, and she was afraid that he really was hurt this time. However, though she could see nothing but the soles of his feet, she was much relieved to hear that he was talking on in his usual tone. "All kinds of fastness," he repeated: "but it was careless of him to put another man's helmet on—with the man in it, too."

"How can you go on talking so quietly, head downwards?" Alice asked, as she dragged him out by the feet, and laid him in a heap on the bank.

The Knight looked surprised at the question. "What does it matter where my body happens to be?" he said. "My mind goes on working all the same. In fact, the more head downwards I am, the more I keep inventing new things."

"Now the cleverest thing of the sort that I ever did," he went on after a pause, "was inventing a new pudding during the meat-course."

"In time to have it cooked for the next course?" said Alice. "Well, that was quick work, certainly!"

"Well, not the next course," the Knight said in a slow thoughtful tone: "no, certainly not the next course."

"Then it would have to be the next day. I suppose you wouldn't have two pudding-courses in one dinner?"

"Well, not the next day," the Knight repeated as before: "not the next day. In fact," he went on, holding his head down, and his voice getting lower and lower, "I don't believe that pudding ever was cooked! In fact, I don't believe that pudding ever will be cooked! And yet it was a very clever pudding to invent."

"What did you mean it to be made of?" Alice asked, hoping to cheer him up, for the poor Knight seemed quite low-spirited about it.

"It began with blotting-paper," the Knight answered with a groan.

"That wouldn't be very nice, I'm afraid—"

"Not very nice alone," he interrupted, quite eagerly: "but you've no idea what a difference it makes, mixing it with other things—such as gunpowder and sealing-wax. And here I must leave you." They had just come to the end of the wood.

Alice could only look puzzled: she was thinking of the pudding.

"You are sad," the Knight said in an anxious tone: "let me sing you a song to comfort you."

"Is it very long?" Alice asked, for she had heard a good deal of poetry that day.

"It's long," said the Knight, "but it's very, very beautiful. Everybody that hears me sing it—either it brings the tears into their eyes, or else—"

"Or else what?" said Alice, for the Knight had made a sudden pause.

"Or else it doesn't, you know. The name of the song is called 'Haddocks' Eyes.'"

"Oh, that's the name of the song, is it?" Alice said, trying to feel interested.

"No, you don't understand," the Knight said, looking a little vexed. "That's what the name is called. The name really is 'The Aged Aged Man.'"

"Then I ought to have said 'That's what the song is called'?" Alice corrected herself.

"No, you oughtn't: that's quite another thing! The song is called 'Ways And Means': but that's only what it's called, you know!"

"Well, what is the song, then? " said Alice, who was by this time completely bewildered.

"I was coming to that," the Knight said. "The song really is 'A-sitting On A Gate': and the tune's my own invention."

So saying, he stopped his horse and let the reins fall on its neck: then, slowly beating time with one hand, and with a faint smile lighting up his gentle foolish face, as if he enjoyed the music of his song, he began.

Of all the strange things that Alice saw in her journey Through The Looking-Glass, this was the one that she always remembered most clearly. Years afterwards she could bring the whole scene back again, as if it had been only yesterday—the mild blue eyes and kindly smile of the Knight—the setting sun gleaming through his hair, and shining on his armour in a blaze of light that quite dazzled her—the horse quietly moving about, with the reins hanging loose on his neck, cropping the grass at her feet—and the black shadows of the forest behind—all this she took in like a picture, as, with one hand shading her eyes, she leant against a tree, watching the strange pair, and listening, in a half dream, to the melancholy music of the song.

"But the tune isn't his own invention," she said to herself: "it's 'I give thee all, I can no more.'" She stood and listened very attentively, but no tears came into her eyes.

"I'll tell thee everything I can;

There's little to relate.
I saw an aged aged man,
A-sitting on a gate.
'Who are you, aged man?' I said.
'And how is it you live?'
And his answer trickled through my head
Like water through a sieve.

He said 'I look for butterflies
That sleep among the wheat:
I make them into mutton-pies,
And sell them in the street.
I sell them unto men,' he said,
'Who sail on stormy seas;
And that's the way I get my bread—
A trifle, if you please.'

But I was thinking of a plan
To dye one's whiskers green,
And always use so large a fan
That they could not be seen.
So, having no reply to give
To what the old man said,
I cried 'Come, tell me how you live!'
And thumped him on the head.

His accents mild took up the tale:
He said 'I go my ways,
And when I find a mountain-rill,
I set it in a blaze;
And thence they make a stuff they call
Rowlands' Macassar Oil—
Yet twopence-halfpenny is all
They give me for my toil.'

But I was thinking of a way
To feed oneself on batter,
And so go on from day to day
Getting a little fatter.
I shook him well from side to side,
Until his face was blue:
'Come, tell me how you live,' I cried,
'And what it is you do!'

He said 'I hunt for haddocks' eyes

Among the heather bright,
And work them into waistcoat-buttons
In the silent night.
And these I do not sell for gold
Or coin of silvery shine,
But for a copper halfpenny,
And that will purchase nine.

'I sometimes dig for buttered rolls,
Or set limed twigs for crabs;
I sometimes search the grassy knolls
For wheels of Hansom-cabs.
And that's the way' (he gave a wink)
'By which I get my wealth—
And very gladly will I drink
Your Honour's noble health.'

I heard him then, for I had just
Completed my design
To keep the Menai bridge from rust
By boiling it in wine.
I thanked him much for telling me
The way he got his wealth,
But chiefly for his wish that he
Might drink my noble health.

And now, if e'er by chance I put
My fingers into glue,
Or madly squeeze a right-hand foot
Into a left-hand shoe,
Or if I drop upon my toe
A very heavy weight,
I weep, for it reminds me so
Of that old man I used to know—
Whose look was mild, whose speech was slow,
Whose hair was whiter than the snow,
Whose face was very like a crow,
With eyes, like cinders, all aglow,
Who seemed distracted with his woe,
Who rocked his body to and fro,
And muttered mumblingly and low,
As if his mouth were full of dough,
Who snorted like a buffalo—
That summer evening, long ago,
A-sitting on a gate."

As the Knight sang the last words of the ballad, he gathered up the reins, and turned his horse's head along the road by which they had come. "You've only a few yards to go," he said, "down the hill and over that little brook, and then you'll be a Queen—But you'll stay and see me off first?" he added as Alice turned with an eager look in the direction to which he pointed. "I shan't be long. You'll wait and wave your handkerchief when I get to that turn in the road? I think it'll encourage me, you see."

"Of course I'll wait," said Alice: "and thank you very much for coming so far—and for the song—I liked it very much."

"I hope so," the Knight said doubtfully: "but you didn't cry so much as I thought you would."

So they shook hands, and then the Knight rode slowly away into the forest. "It won't take long to see him off, I expect," Alice said to herself, as she stood watching him. "There he goes! Right on his head as usual! However, he gets on again pretty easily—that comes of having so many things hung round the horse—" So she went on talking to herself, as she watched the horse walking leisurely along the road, and the Knight tumbling off, first on one side and then on the other. After the fourth or fifth tumble he reached the turn, and then she waved her handkerchief to him, and waited till he was out of sight.

"I hope it encouraged him," she said, as she turned to run down the hill: "and now for the last brook, and to be a Queen! How grand it sounds!" A very few steps brought her to the edge of the brook. "The Eighth Square at last!" she cried as she bounded across,

****** ***** ******

and threw herself down to rest on a lawn as soft as moss, with little flower-beds dotted about it here and there. "Oh, how glad I am to get here! And what is this on my head?" she exclaimed in a tone of dismay, as she put her hands up to something very heavy, that fitted tight all round her head.

"But how can it have got there without my knowing it?" she said to herself, as she lifted it off, and set it on her lap to make out what it could possibly be.

It was a golden crown.$kitap$, 1842) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 9, $kitap$IX. Queen Alice$kitap$, $kitap$"Well, this is grand!" said Alice. "I never expected I should be a Queen so soon—and I'll tell you what it is, your Majesty," she went on in a severe tone (she was always rather fond of scolding herself), "it'll never do for you to be lolling about on the grass like that! Queens have to be dignified, you know!"

So she got up and walked about—rather stiffly just at first, as she was afraid that the crown might come off: but she comforted herself with the thought that there was nobody to see her, "and if I really am a Queen," she said as she sat down again, "I shall be able to manage it quite well in time."

Everything was happening so oddly that she didn't feel a bit surprised at finding the Red Queen and the White Queen sitting close to her, one on each side: she would have liked very much to ask them how they came there, but she feared it would not be quite civil. However, there would be no harm, she thought, in asking if the game was over. "Please, would you tell me—" she began, looking timidly at the Red Queen.

"Speak when you're spoken to!" the Queen sharply interrupted her.

"But if everybody obeyed that rule," said Alice, who was always ready for a little argument, "and if you only spoke when you were spoken to, and the other person always waited for you to begin, you see nobody would ever say anything, so that—"

"Ridiculous!" cried the Queen. "Why, don't you see, child—" here she broke off with a frown, and, after thinking for a minute, suddenly changed the subject of the conversation. "What do you mean by 'If you really are a Queen'? What right have you to call yourself so? You can't be a Queen, you know, till you've passed the proper examination. And the sooner we begin it, the better."

"I only said 'if'!" poor Alice pleaded in a piteous tone.

The two Queens looked at each other, and the Red Queen remarked, with a little shudder, "She says she only said 'if'—"

"But she said a great deal more than that!" the White Queen moaned, wringing her hands. "Oh, ever so much more than that!"

"So you did, you know," the Red Queen said to Alice. "Always speak the truth—think before you speak—and write it down afterwards."

"I'm sure I didn't mean—" Alice was beginning, but the Red Queen interrupted her impatiently.

"That's just what I complain of! You should have meant! What do you suppose is the use of a child without any meaning? Even a joke should have some meaning—and a child's more important than a joke, I hope. You couldn't deny that, even if you tried with both hands."

"I don't deny things with my hands," Alice objected.

"Nobody said you did," said the Red Queen. "I said you couldn't if you tried."

"She's in that state of mind," said the White Queen, "that she wants to deny something—only she doesn't know what to deny!"

"A nasty, vicious temper," the Red Queen remarked; and then there was an uncomfortable silence for a minute or two.

The Red Queen broke the silence by saying to the White Queen, "I invite you to Alice's dinner-party this afternoon."

The White Queen smiled feebly, and said "And I invite you."

"I didn't know I was to have a party at all," said Alice; "but if there is to be one, I think I ought to invite the guests."

"We gave you the opportunity of doing it," the Red Queen remarked: "but I daresay you've not had many lessons in manners yet?"

"Manners are not taught in lessons," said Alice. "Lessons teach you to do sums, and things of that sort."

"Can you do Addition?" the White Queen asked. "What's one and one and one and one and one and one and one and one and one and one?"

"I don't know," said Alice. "I lost count."

"She can't do Addition," the Red Queen interrupted. "Can you do Subtraction? Take nine from eight."

"Nine from eight I can't, you know," Alice replied very readily: "but—"

"She can't do Substraction," said the White Queen. "Can you do Division? Divide a loaf by a knife—what's the answer to that?"

"I suppose—" Alice was beginning, but the Red Queen answered for her. "Bread-and-butter, of course. Try another Subtraction sum. Take a bone from a dog: what remains?"

Alice considered. "The bone wouldn't remain, of course, if I took it—and the dog wouldn't remain; it would come to bite me—and I'm sure I shouldn't remain!"

"Then you think nothing would remain?" said the Red Queen.

"I think that's the answer."

"Wrong, as usual," said the Red Queen: "the dog's temper would remain."

"But I don't see how—"

"Why, look here!" the Red Queen cried. "The dog would lose its temper, wouldn't it?"

"Perhaps it would," Alice replied cautiously.

"Then if the dog went away, its temper would remain!" the Queen exclaimed triumphantly.

Alice said, as gravely as she could, "They might go different ways." But she couldn't help thinking to herself, "What dreadful nonsense we are talking!"

"She can't do sums a bit!" the Queens said together, with great emphasis.

"Can you do sums?" Alice said, turning suddenly on the White Queen, for she didn't like being found fault with so much.

The Queen gasped and shut her eyes. "I can do Addition," she said, "if you give me time—but I can't do Substraction, under any circumstances!"

"Of course you know your ABC?" said the Red Queen.

"To be sure I do," said Alice.

"So do I," the White Queen whispered: "we'll often say it over together, dear. And I'll tell you a secret—I can read words of one letter! Isn't that grand? However, don't be discouraged. You'll come to it in time."

Here the Red Queen began again. "Can you answer useful questions?" she said. "How is bread made?"

"I know that!" Alice cried eagerly. "You take some flour—"

"Where do you pick the flower?" the White Queen asked. "In a garden, or in the hedges?"

"Well, it isn't picked at all," Alice explained: "it's ground—"

"How many acres of ground?" said the White Queen. "You mustn't leave out so many things."

"Fan her head!" the Red Queen anxiously interrupted. "She'll be feverish after so much thinking." So they set to work and fanned her with bunches of leaves, till she had to beg them to leave off, it blew her hair about so.

"She's all right again now," said the Red Queen. "Do you know Languages? What's the French for fiddle-de-dee?"

"Fiddle-de-dee's not English," Alice replied gravely.

"Who ever said it was?" said the Red Queen.

Alice thought she saw a way out of the difficulty this time. "If you'll tell me what language 'fiddle-de-dee' is, I'll tell you the French for it!" she exclaimed triumphantly.

But the Red Queen drew herself up rather stiffly, and said "Queens never make bargains."

"I wish Queens never asked questions," Alice thought to herself.

"Don't let us quarrel," the White Queen said in an anxious tone. "What is the cause of lightning?"

"The cause of lightning," Alice said very decidedly, for she felt quite certain about this, "is the thunder—no, no!" she hastily corrected herself. "I meant the other way."

"It's too late to correct it," said the Red Queen: "when you've once said a thing, that fixes it, and you must take the consequences."

"Which reminds me—" the White Queen said, looking down and nervously clasping and unclasping her hands, "we had such a thunderstorm last Tuesday—I mean one of the last set of Tuesdays, you know."

Alice was puzzled. "In our country," she remarked, "there's only one day at a time."

The Red Queen said "That's a poor thin way of doing things. Now here, we mostly have days and nights two or three at a time, and sometimes in the winter we take as many as five nights together—for warmth, you know."

"Are five nights warmer than one night, then?" Alice ventured to ask.

"Five times as warm, of course."

"But they should be five times as cold, by the same rule—"

"Just so!" cried the Red Queen. "Five times as warm, and five times as cold—just as I'm five times as rich as you are, and five times as clever!"

Alice sighed and gave it up. "It's exactly like a riddle with no answer!" she thought.

"Humpty Dumpty saw it too," the White Queen went on in a low voice, more as if she were talking to herself. "He came to the door with a corkscrew in his hand—"

"What did he want?" said the Red Queen.

"He said he would come in," the White Queen went on, "because he was looking for a hippopotamus. Now, as it happened, there wasn't such a thing in the house, that morning."

"Is there generally?" Alice asked in an astonished tone.

"Well, only on Thursdays," said the Queen.

"I know what he came for," said Alice: "he wanted to punish the fish, because—"

Here the White Queen began again. "It was such a thunderstorm, you can't think!" ("She never could, you know," said the Red Queen.) "And part of the roof came off, and ever so much thunder got in—and it went rolling round the room in great lumps—and knocking over the tables and things—till I was so frightened, I couldn't remember my own name!"

Alice thought to herself, "I never should try to remember my name in the middle of an accident! Where would be the use of it?" but she did not say this aloud, for fear of hurting the poor Queen's feelings.

"Your Majesty must excuse her," the Red Queen said to Alice, taking one of the White Queen's hands in her own, and gently stroking it: "she means well, but she can't help saying foolish things, as a general rule."

The White Queen looked timidly at Alice, who felt she ought to say something kind, but really couldn't think of anything at the moment.

"She never was really well brought up," the Red Queen went on: "but it's amazing how good-tempered she is! Pat her on the head, and see how pleased she'll be!" But this was more than Alice had courage to do.

"A little kindness—and putting her hair in papers—would do wonders with her—"

The White Queen gave a deep sigh, and laid her head on Alice's shoulder. "I am so sleepy!" she moaned.

"She's tired, poor thing!" said the Red Queen. "Smooth her hair—lend her your nightcap—and sing her a soothing lullaby."

"I haven't got a nightcap with me," said Alice, as she tried to obey the first direction: "and I don't know any soothing lullabies."

"I must do it myself, then," said the Red Queen, and she began:

"Hush-a-by lady, in Alice's lap!
Till the feast's ready, we've time for a nap:
When the feast's over, we'll go to the ball—
Red Queen, and White Queen, and Alice, and all!"

"And now you know the words," she added, as she put her head down on Alice's other shoulder, "just sing it through to me. I'm getting sleepy too." In another moment both Queens were fast asleep, and snoring loud.

"What am I to do?" exclaimed Alice, looking about in great perplexity, as first one round head, and then the other, rolled down from her shoulder, and lay like a heavy lump in her lap. "I don't think it ever happened before, that any one had to take care of two Queens asleep at once! No, not in all the History of England—it couldn't, you know, because there never was more than one Queen at a time. Do wake up, you heavy things!" she went on in an impatient tone; but there was no answer but a gentle snoring.

The snoring got more distinct every minute, and sounded more like a tune: at last she could even make out words, and she listened so eagerly that, when the two great heads suddenly vanished from her lap, she hardly missed them.

She was standing before an arched doorway over which were the words QUEEN ALICE in large letters, and on each side of the arch there was a bell-handle; one was marked "Visitors' Bell," and the other "Servants' Bell."

"I'll wait till the song's over," thought Alice, "and then I'll ring the—the—which bell must I ring?" she went on, very much puzzled by the names. "I'm not a visitor, and I'm not a servant. There ought to be one marked 'Queen,' you know—"

Just then the door opened a little way, and a creature with a long beak put its head out for a moment and said "No admittance till the week after next!" and shut the door again with a bang.

Alice knocked and rang in vain for a long time, but at last a very old Frog, who was sitting under a tree, got up and hobbled slowly towards her: he was dressed in bright yellow, and had enormous boots on.

"What is it, now?" the Frog said in a deep hoarse whisper.

Alice turned round, ready to find fault with anybody. "Where's the servant whose business it is to answer the door?" she began angrily.

"Which door?" said the Frog.

Alice almost stamped with irritation at the slow drawl in which he spoke. "This door, of course!"

The Frog looked at the door with his large dull eyes for a minute: then he went nearer and rubbed it with his thumb, as if he were trying whether the paint would come off; then he looked at Alice.

"To answer the door?" he said. "What's it been asking of?" He was so hoarse that Alice could scarcely hear him.

"I don't know what you mean," she said.

"I speaks English, doesn't I?" the Frog went on. "Or are you deaf? What did it ask you?"

"Nothing!" Alice said impatiently. "I've been knocking at it!"

"Shouldn't do that—shouldn't do that—" the Frog muttered. "Wexes it, you know." Then he went up and gave the door a kick with one of his great feet. "You let it alone," he panted out, as he hobbled back to his tree, "and it'll let you alone, you know."

At this moment the door was flung open, and a shrill voice was heard singing:

"To the Looking-Glass world it was Alice that said,
'I've a sceptre in hand, I've a crown on my head;
Let the Looking-Glass creatures, whatever they be,
Come and dine with the Red Queen, the White Queen, and me!'"

And hundreds of voices joined in the chorus:

"Then fill up the glasses as quick as you can,
And sprinkle the table with buttons and bran:
Put cats in the coffee, and mice in the tea—
And welcome Queen Alice with thirty-times-three!"

Then followed a confused noise of cheering, and Alice thought to herself, "Thirty times three makes ninety. I wonder if any one's counting?" In a minute there was silence again, and the same shrill voice sang another verse:

"'O Looking-Glass creatures,' quoth Alice, 'draw near!
’Tis an honour to see me, a favour to hear:
’Tis a privilege high to have dinner and tea
Along with the Red Queen, the White Queen, and me!'"

Then came the chorus again:-

"Then fill up the glasses with treacle and ink,
Or anything else that is pleasant to drink;
Mix sand with the cider, and wool with the wine—
And welcome Queen Alice with ninety-times-nine!"

"Ninety times nine!" Alice repeated in despair. "Oh, that'll never be done! I'd better go in at once—" and in she went, and there was a dead silence the moment she appeared.

Alice glanced nervously along the table, as she walked up the large hall, and noticed that there were about fifty guests, of all kinds: some were animals, some birds, and there were even a few flowers among them. "I'm glad they've come without waiting to be asked," she thought: "I should never have known who were the right people to invite!"

There were three chairs at the head of the table; the Red and White Queens had already taken two of them, but the middle one was empty. Alice sat down in it, rather uncomfortable at the silence, and longing for some one to speak.

At last the Red Queen began. "You've missed the soup and fish," she said. "Put on the joint!" And the waiters set a leg of mutton before Alice, who looked at it rather anxiously, as she had never had to carve a joint before.

"You look a little shy; let me introduce you to that leg of mutton," said the Red Queen. "Alice—Mutton: Mutton—Alice." The leg of mutton got up in the dish and made a little bow to Alice; and Alice returned the bow, not knowing whether to be frightened or amused.

"May I give you a slice?" she said, taking up the knife and fork, and looking from one Queen to the other.

"Certainly not," the Red Queen said, very decidedly: "it isn't etiquette to cut any one you've been introduced to. Remove the joint!" And the waiters carried it off, and brought a large plum-pudding in its place.

"I won't be introduced to the pudding, please," Alice said rather hastily, "or we shall get no dinner at all. May I give you some?"

But the Red Queen looked sulky, and growled "Pudding—Alice: Alice—Pudding. Remove the pudding!" and the waiters took it away so quickly that Alice couldn't return its bow.

However, she didn't see why the Red Queen should be the only one to give orders, so, as an experiment, she called out "Waiter! Bring back the pudding!" and there it was again in a moment, like a conjuring-trick. It was so large that she couldn't help feeling a little shy with it, as she had been with the mutton; however, she conquered her shyness by a great effort, and cut a slice and handed it to the Red Queen.

"What impertinence!" said the Pudding. "I wonder how you'd like it, if I were to cut a slice out of you, you creature!"

It spoke in a thick, suety sort of voice, and Alice hadn't a word to say in reply: she could only sit and look at it and gasp.

"Make a remark," said the Red Queen: "it's ridiculous to leave all the conversation to the pudding!"

"Do you know, I've had such a quantity of poetry repeated to me to-day," Alice began, a little frightened at finding that, the moment she opened her lips, there was dead silence, and all eyes were fixed upon her; "and it's a very curious thing, I think—every poem was about fishes in some way. Do you know why they're so fond of fishes, all about here?"

She spoke to the Red Queen, whose answer was a little wide of the mark. "As to fishes," she said, very slowly and solemnly, putting her mouth close to Alice's ear, "her White Majesty knows a lovely riddle—all in poetry—all about fishes. Shall she repeat it?"

"Her Red Majesty's very kind to mention it," the White Queen murmured into Alice's other ear, in a voice like the cooing of a pigeon. "It would be such a treat! May I?"

"Please do," Alice said very politely.

The White Queen laughed with delight, and stroked Alice's cheek. Then she began:

"'First, the fish must be caught.'
That is easy: a baby, I think, could have caught it.
'Next, the fish must be bought.'
That is easy: a penny, I think, would have bought it.

'Now cook me the fish!'
That is easy, and will not take more than a minute.
'Let it lie in a dish!'
That is easy, because it already is in it.

'Bring it here! Let me sup!'
It is easy to set such a dish on the table.
'Take the dish-cover up!'
Ah, that is so hard that I fear I'm unable!

For it holds it like glue—
Holds the lid to the dish, while it lies in the middle
Which is easiest to do,
Un-dish-cover the fish, or dishcover the riddle?"

"Take a minute to think about it, and then guess," said the Red Queen. "Meanwhile, we'll drink your health—Queen Alice's health!" she screamed at the top of her voice, and all the guests began drinking it directly, and very queerly they managed it: some of them put their glasses upon their heads like extinguishers, and drank all that trickled down their faces—others upset the decanters, and drank the wine as it ran off the edges of the table and three of them (who looked like kangaroos) scrambled into the dish of roast mutton, and began eagerly lapping up the gravy, "just like pigs in a trough!" thought Alice.

"You ought to return thanks in a neat speech," the Red Queen said, frowning at Alice as she spoke.

"We must support you, you know," the White Queen whispered, as Alice got up to do it, very obediently, but a little frightened.

"Thank you very much," she whispered in reply, "but I can do quite well without."

"That wouldn't be at all the thing," the Red Queen said very decidedly: so Alice tried to submit to it with a good grace.

("And they did push so!" she said afterwards, when she was telling her sister the history of the feast. "You would have thought they wanted to squeeze me flat!")

In fact it was rather difficult for her to keep in her place while she made her speech: the two Queens pushed her so, one on each side, that they nearly lifted her up into the air: "I rise to return thanks—" Alice began: and she really did rise as she spoke, several inches; but she got hold of the edge of the table, and managed to pull herself down again.

"Take care of yourself!" screamed the White Queen, seizing Alice's hair with both her hands. "Something's going to happen!"

And then (as Alice afterwards described it) all sorts of things happened in a moment. The candles all grew up to the ceiling, looking something like a bed of rushes with fireworks at the top. As to the bottles, they each took a pair of plates, which they hastily fitted on as wings, and so, with forks for legs, went fluttering about in all directions: "and very like birds they look," Alice thought to herself, as well as she could in the dreadful confusion that was beginning.

At this moment she heard a hoarse laugh at her side, and turned to see what was the matter with the White Queen; but, instead of the Queen, there was the leg of mutton sitting in the chair. "Here I am!" cried a voice from the soup-tureen, and Alice turned again, just in time to see the Queen's broad good-natured face grinning at her for a moment over the edge of the tureen, before she disappeared into the soup.

There was not a moment to be lost. Already several of the guests were lying down in the dishes, and the soup-ladle was walking up the table towards Alice's chair, and beckoning to her impatiently to get out of its way.

"I can't stand this any longer!" she cried as she jumped up and seized the tablecloth with both hands: one good pull, and plates, dishes, guests, and candles came crashing down together in a heap on the floor.

"And as for you," she went on, turning fiercely upon the Red Queen, whom she considered as the cause of all the mischief—but the Queen was no longer at her side—she had suddenly dwindled down to the size of a little doll, and was now on the table, merrily running round and round after her own shawl, which was trailing behind her.

At any other time, Alice would have felt surprised at this, but she was far too much excited to be surprised at anything now. "As for you," she repeated, catching hold of the little creature in the very act of jumping over a bottle which had just lighted upon the table, "I'll shake you into a kitten, that I will!"$kitap$, 1930) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 10, $kitap$X. Shaking · Waking$kitap$, $kitap$She took her off the table as she spoke, and shook her backwards and forwards with all her might.

The Red Queen made no resistance whatever; only her face grew very small, and her eyes got large and green: and still, as Alice went on shaking her, she kept on growing shorter—and fatter—and softer—and rounder—and—

WAKING

—and it really was a kitten, after all.$kitap$, 32) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'en', 11, $kitap$XII. Which Dreamed It?$kitap$, $kitap$"Your Red Majesty shouldn't purr so loud," Alice said, rubbing her eyes, and addressing the kitten, respectfully, yet with some severity. "You woke me out of oh! such a nice dream! And you've been along with me, Kitty—all through the Looking-Glass world. Did you know it, dear?"

It is a very inconvenient habit of kittens (Alice had once made the remark) that, whatever you say to them, they always purr. "If they would only purr for 'yes,' and mew for 'no,' or any rule of that sort," she had said, "so that one could keep up a conversation! But how can you talk with a person if they always say the same thing?"

On this occasion the kitten only purred: and it was impossible to guess whether it meant 'yes' or 'no.'

So Alice hunted among the chessmen on the table till she had found the Red Queen: then she went down on her knees on the hearth-rug, and put the kitten and the Queen to look at each other. "Now, Kitty!" she cried, clapping her hands triumphantly. "Confess that was what you turned into!"

("But it wouldn't look at it," she said, when she was explaining the thing afterwards to her sister: "it turned away its head, and pretended not to see it: but it looked a little ashamed of itself, so I think it must have been the Red Queen.")

"Sit up a little more stiffly, dear!" Alice cried with a merry laugh. "And curtsey while you're thinking what to—what to purr. It saves time, remember!" And she caught it up and gave it one little kiss, "just in honour of its having been a Red Queen."

"Snowdrop, my pet!" she went on, looking over her shoulder at the White Kitten, which was still patiently undergoing its toilet, "when will Dinah have finished with your White Majesty, I wonder? That must be the reason you were so untidy in my dream.—Dinah! Do you know that you're scrubbing a White Queen? Really, it's most disrespectful of you!

"And what did Dinah turn to, I wonder?" she prattled on, as she settled comfortably down, with one elbow on the rug, and her chin in her hand, to watch the kittens. "Tell me, Dinah, did you turn to Humpty Dumpty? I think you did—however, you'd better not mention it to your friends just yet, for I 'm not sure.

"By the way, Kitty, if only you'd been really with me in my dream, there was one thing you would have enjoyed—I had such a quantity of poetry said to me, all about fishes! To-morrow morning you shall have a real treat. All the time you're eating your breakfast, I'll repeat 'The Walrus and the Carpenter' to you; and then you can make believe it's oysters, dear!

"Now, Kitty, let's consider who it was that dreamed it all. This is a serious question, my dear, and you should not go on licking your paw like that—as if Dinah hadn't washed you this morning! You see, Kitty, it must have been either me or the Red King. He was part of my dream, of course—but then I was part of his dream, too! Was it the Red King, Kitty? You were his wife, my dear, so you ought to know—Oh, Kitty, do help to settle it! I'm sure your paw can wait!" But the provoking kitten only began on the other paw, and pretended it hadn't heard the question.

Which do you think it was?

A boat, beneath a sunny sky,
Lingering onward dreamily
In an evening of July—

Children three that nestle near,
Eager eye and willing ear,
Pleased a simple tale to hear—

Long has paled that sunny sky:
Echoes fade and memories die:
Autumn frosts have slain July.

Still she haunts me, phantomwise,
Alice moving under skies
Never seen by waking eyes.

Children yet, the tale to hear,
Eager eye and willing ear,
Lovingly shall nestle near.

In a Wonderland they lie,
Dreaming as the days go by,
Dreaming as the summers die:

Ever drifting down the stream—
Lingering in the golden gleam—
Life, what is it but a dream?

THE END.$kitap$, 326) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('looking-glass', 'tr', $kitap$Aynanın İçinden$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'looking-glass' and lang = 'tr' and idx >= 12;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 0, $kitap$Saf, bulutsuz alınlı çocuk$kitap$, $kitap$Saf, bulutsuz alınlı çocuk,
Hayran, düşlü gözlü yavru!
Zaman uçsa da, sen ve ben
Yarım ömür uzaktaysak da,
Sevgi dolu gülüşün elbet
Karşılar bu masal armağanını.

Görmedim güneşli yüzünü,
Duymadım gümüş kahkahanı;
Genç ömrünün yarınlarında
Bana bir yer kalmayacak belki—
Yeter ki şimdi kulak ver
Benim bu küçük masalıma.

Eski günlerde başlanmış bir masal,
Yaz güneşleri parlarken—
Kürek çekişimize tempo tutan
Basit bir çan sesi—
Yankısı hâlâ yaşar hatırada,
Kıskanç yıllar "unut" dese de.

Gel öyleyse, dinle, korkunç bir ses
Acı haberlerle yüklü,
İstenmeyen yatağa çağırmadan
Hüzünlü bir küçük kızı!
Biz de yaşça büyük çocuklarız, canım,
Yatma vakti yaklaşınca huysuzlanan.

Dışarıda ayaz, göz kamaştıran kar,
Fırtınanın huysuz deliliği—
İçeride ocağın kızıl ışıltısı,
Çocukluğun mutluluk yuvası.
Büyülü sözler sıkı tutacak seni:
Aldırmayacaksın kükreyen rüzgâra.

Ve bir iç çekişin gölgesi
Titreşse de hikâyenin içinden,
Geçip giden "mutlu yaz günleri"
Ve sönen yaz ihtişamı için—
Kederin soluğu dokunamayacak
Masalımızın tatlı neşesine.$kitap$, 91) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 1, $kitap$I. Ayna Evi$kitap$, $kitap$Bir şey kesindi: beyaz kedi yavrusunun bu işle hiçbir ilgisi yoktu; kabahat tamamen kara kedi yavrusundaydı. Çünkü beyaz yavrunun yüzü son çeyrek saattir yaşlı kedi tarafından yıkanıyordu (ve o da buna, şartlar düşünülürse, epey iyi katlanıyordu); yani gördüğünüz gibi, yaramazlıkta onun hiçbir parmağı olamazdı.

Dinah yavrularının yüzünü şöyle yıkardı: önce zavallı yavruyu bir patisiyle kulağından tutup yere bastırır, sonra öteki patisiyle yüzünü baştan aşağı, ters yönde, burnundan başlayarak ovardı; ve şu an, dediğim gibi, beyaz yavru üzerinde canla başla çalışıyordu; yavru da kıpırdamadan yatıyor ve mırlamaya çalışıyordu; hiç kuşkusuz bütün bunların onun iyiliği için yapıldığını hissediyordu.

Ama kara yavrunun işi öğleden sonra erkenden bitmişti; bu yüzden Alice koca koltuğun bir köşesine kıvrılmış, yarı kendi kendine konuşur, yarı uyuklar halde otururken, yavru da Alice'in sarmaya çalıştığı yün yumağıyla müthiş bir oyuna dalmış, onu bir aşağı bir yukarı yuvarlaya yuvarlaya yeniden tamamen çözmüştü; işte yumak oradaydı, ocak önündeki halının üstüne yayılmış, düğüm düğüm, karmakarışık; yavru da ortasında kendi kuyruğunun peşinde dönüp duruyordu.

"Ah, seni yaramaz mı yaramaz küçük şey!" diye bağırdı Alice, yavruyu kapıp, gözden düştüğünü anlasın diye ona küçük bir öpücük kondurarak. "Doğrusu Dinah sana daha iyi terbiye vermeliydi! Vermeliydin Dinah, biliyorsun vermeliydin!" diye ekledi, yaşlı kediye sitemle bakıp çıkarabildiği en kızgın sesle konuşarak; sonra yavruyu ve yünü de alıp yeniden koltuğa tırmandı ve yumağı yeniden sarmaya başladı. Ama pek hızlı ilerleyemedi, çünkü bir yandan da durmadan konuşuyordu; bazen yavruyla, bazen kendi kendine. Pisicik onun dizinde pek uslu uslu oturmuş, sarmanın ilerleyişini izliyormuş gibi yapıyor, arada bir de bir patisini uzatıp yumağa hafifçe dokunuyordu; sanki izin verilse seve seve yardım edecekmiş gibi.

"Yarın ne günü biliyor musun Pisicik?" diye başladı Alice. "Benimle pencerede olsaydın tahmin ederdin; ama Dinah seni temizliyordu, o yüzden gelemedin. Oğlanların şenlik ateşi için çalı çırpı toplamasını seyrediyordum; hem bol bol çalı çırpı lazım, Pisicik! Ama hava öyle soğudu, öyle kar yağdı ki bırakmak zorunda kaldılar. Boş ver Pisicik, yarın gidip şenlik ateşini görürüz." Burada Alice, nasıl duracağını görmek için yünü yavrunun boynuna iki üç tur doladı; bu da bir boğuşmaya yol açtı, yumak yere yuvarlandı ve metrelerce yün yeniden çözüldü.

"Biliyor musun, öyle kızdım ki Pisicik," diye devam etti Alice, yeniden rahatça yerleşir yerleşmez, "yaptığın onca yaramazlığı görünce az kalsın pencereyi açıp seni dışarı, karın içine atıyordum! Hem bunu hak ederdin de, seni küçük yaramaz sevgilim! Kendini savunmak için ne diyeceksin bakalım? Sakın sözümü kesme!" diye sürdürdü, bir parmağını kaldırarak. "Sana bütün kusurlarını sayacağım. Bir numara: bu sabah Dinah yüzünü yıkarken iki kere ciyakladın. Hayır, inkâr edemezsin Pisicik, duydum! Ne diyorsun?" (yavru konuşuyormuş gibi yaparak.) "Patisi gözüne mi girdi? E, o da senin kabahatin, gözlerini açık tuttuğun için; sımsıkı kapasaydın olmazdı. Şimdi başka bahane uydurma da dinle! İki numara: Kartopu'nun önüne süt tabağını koyar koymaz onu kuyruğundan çekip uzaklaştırdın! Ne, susamış mıydın? Onun da susamadığını nereden biliyorsun? Gelelim üç numaraya: ben bakmıyorken yünün her bir parçasını çözdün!

"Üç kusur eder Pisicik, ve hiçbiri için daha cezalandırılmadın. Biliyorsun, bütün cezalarını gelecek haftanın çarşambasına saklıyorum. Ya benim bütün cezalarımı saklasalardı!" diye devam etti, yavrudan çok kendi kendine konuşarak. "Bir yılın sonunda ne yaparlardı? O gün gelince hapse atılırdım herhalde. Ya da, dur bakayım, diyelim her ceza bir akşam yemeği yememek olsaydı: o zaman o berbat gün gelince bir seferde elli akşam yemeği yemeden kalmam gerekirdi! Eh, buna o kadar da aldırmazdım! Onları yemektense yemeden kalmayı çok daha çok isterdim!

"Karın pencere camlarına çarpışını duyuyor musun Pisicik? Ne hoş, ne yumuşak bir ses! Sanki biri dışarıdan pencereyi baştan aşağı öpüyor. Acaba kar ağaçları ve tarlaları seviyor mu ki onları böyle usulca öpüyor? Sonra da onları beyaz bir yorganla sıcacık örtüyor, biliyorsun; belki de, 'Uyuyun sevgililerim, yaz yeniden gelene dek,' diyor. Yazın uyandıklarında da, Pisicik, baştan aşağı yeşiller giyiniyor ve rüzgâr her estiğinde dans ediyorlar; ah, ne güzel!" diye bağırdı Alice, el çırpmak için yün yumağını bırakarak. "Keşke doğru olsa! Eminim sonbaharda, yapraklar kahverengileşirken ormanlar uykulu görünür.

"Pisicik, satranç oynayabilir misin? Gülme ama canım, ciddi soruyorum. Çünkü az önce oynarken tıpkı anlıyormuş gibi seyrettin; ben 'Şah!' deyince de mırladın! Eh, güzel bir şahtı Pisicik, gerçekten kazanabilirdim de, o pis At olmasaydı; taşlarımın arasına kıvrıla kıvrıla dalıverdi. Pisicik canım, hadi diyelim ki..." Keşke size Alice'in en sevdiği "Hadi diyelim ki" sözüyle başlayan konuşmalarının yarısını anlatabilseydim. Daha bir gün önce ablasıyla epey uzun bir tartışma yapmıştı; hepsi de Alice'in, "Hadi diyelim ki biz krallar ve kraliçeleriz," diye başlaması yüzünden; her şeyin tam doğru olmasını seven ablası da bunun olamayacağını, çünkü yalnızca iki kişi olduklarını ileri sürmüştü; Alice de sonunda, "Peki, sen onlardan biri ol, ben de geri kalanların hepsi olurum," demek zorunda kalmıştı. Bir keresinde de yaşlı dadısının kulağına birden, "Dadı! Hadi diyelim ki ben aç bir sırtlanım, sen de bir kemiksin!" diye bağırarak onu gerçekten korkutmuştu.

Ama bu bizi Alice'in yavruya yaptığı konuşmadan uzaklaştırıyor. "Hadi diyelim ki sen Kırmızı Kraliçesin Pisicik! Biliyor musun, bence dik oturup kollarını kavuştursan tıpkı ona benzerdin. Hadi dene, canım benim!" Alice Kırmızı Kraliçe'yi masadan aldı ve taklit etsin diye yavrunun önüne örnek olarak dikti; ama iş tutmadı, Alice'in dediğine göre başlıca yavru kollarını düzgünce kavuşturmadığı için. Bunun üzerine onu cezalandırmak için Aynaya tuttu, ne kadar surat astığını görsün diye. "Hemen uslu durmazsan," diye ekledi, "seni Ayna Evi'ne geçiririm. Bu nasıl hoşuna giderdi?

"Şimdi, yalnızca dikkatini verir de bu kadar konuşmazsan, Pisicik, Ayna Evi hakkındaki bütün düşüncelerimi anlatacağım. Önce camın arkasında görebildiğin oda var; tıpkı bizim oturma odamız gibi, yalnızca eşyalar ters yöne gidiyor. Bir sandalyeye çıkınca hepsini görebiliyorum; şöminenin hemen arkasındaki parça hariç. Ah! O parçayı öyle görmek istiyorum ki! Kışın orada ateş yakıyorlar mı, öyle merak ediyorum ki: hiç bilemezsin, biliyorsun, bizim ateşimiz tütmedikçe; o zaman o odada da duman çıkıyor; ama bu yalnızca bir numara da olabilir, sırf ateşleri varmış gibi görünsün diye. Sonra kitaplar da bizimkilere benziyor, yalnızca sözcükler ters gidiyor; bunu biliyorum, çünkü kitaplarımızdan birini cama tuttum, öteki odada da onlar bir tane tuttular.

"Ayna Evi'nde yaşamak hoşuna gider miydi Pisicik? Acaba orada sana süt verirler mi? Belki ayna sütü içmeye gelmez... Ama ah, Pisicik! Şimdi koridora geldik. Oturma odamızın kapısını ardına kadar açık bırakırsan Ayna Evi'nin koridorundan küçük bir parça görebilirsin; görebildiğin kadarıyla bizim koridora çok benziyor, ama biliyorsun, ötesi büsbütün farklı olabilir. Ah, Pisicik! Ayna Evi'ne bir geçebilsek ne güzel olurdu! Eminim içinde, ah, öyle güzel şeyler vardır ki! Hadi diyelim ki içine geçmenin bir yolu var, bir şekilde, Pisicik. Hadi diyelim ki cam tül gibi yumuşacık oldu da geçebiliyoruz. Aaa, bak, şimdiden bir çeşit sise dönüşüyor, vallahi! Geçmek çok kolay olacak..." Bunu söylerken şöminenin üstündeydi, oraya nasıl çıktığını pek bilmese de. Ve cam gerçekten de parlak, gümüşi bir sis gibi erimeye başlamıştı.

Bir an sonra Alice camın içinden geçmiş, Ayna odasına hafifçe atlamıştı. Yaptığı ilk şey şöminede ateş olup olmadığına bakmak oldu; orada gerçek bir ateşin, tıpkı arkada bıraktığı gibi pırıl pırıl yandığını görünce pek sevindi. "Demek burada da eski odadaki kadar sıcak olacağım," diye düşündü Alice, "hatta daha sıcak, çünkü burada beni ateşin başından azarlayıp kovacak kimse olmayacak. Ah, beni camın ardında görüp de bana ulaşamadıklarında ne eğlenceli olacak!"

Sonra çevresine bakınmaya başladı ve eski odadan görülebilen şeylerin oldukça sıradan ve ilginçlikten uzak olduğunu, ama geri kalan her şeyin olabildiğince farklı olduğunu fark etti. Örneğin ateşin yanındaki duvarda asılı resimler canlıymış gibi görünüyordu; şöminenin üstündeki saatin bile (bilirsiniz, Aynada yalnızca arkasını görebilirsiniz) küçük, yaşlı bir adamın yüzü olmuştu ve ona sırıtıyordu.

"Bu odayı ötekisi kadar derli toplu tutmuyorlar," diye düşündü Alice kendi kendine, satranç taşlarından birkaçının ocakta küllerin arasına düştüğünü fark edince; ama bir an sonra küçük bir şaşkınlık "Ah!"ıyla elleri ve dizleri üstüne çökmüş, onları seyrediyordu. Satranç taşları ikişer ikişer dolaşıyordu!

"İşte Kırmızı Kral ile Kırmızı Kraliçe," dedi Alice (onları korkutmamak için fısıltıyla), "şurada da küreğin kenarında oturan Beyaz Kral ile Beyaz Kraliçe var; burada da kol kola yürüyen iki Kale. Beni duyabileceklerini sanmıyorum," diye devam etti, başını daha da yaklaştırırken, "beni göremeyeceklerinden de neredeyse eminim. Kendimi nedense görünmezmişim gibi hissediyorum..."

Tam o sırada Alice'in arkasındaki masanın üstünde bir şey ciyaklamaya başladı ve başını tam zamanında çevirip Beyaz Piyonlardan birinin yuvarlanıp tekmelemeye başladığını görmesine yol açtı: bundan sonra ne olacağını görmek için büyük bir merakla onu seyretti.

"Bu benim yavrumun sesi!" diye bağırdı Beyaz Kraliçe, Kral'ın yanından öyle hızla geçti ki onu küllerin arasına devirdi. "Değerli Zambak'ım! İmparatorluk yavrum!" ve şömine parmaklığının yanından çılgınca tırmanmaya başladı.

"İmparatorluk zırvası!" dedi Kral, düşüşte incinen burnunu ovuşturarak. Kraliçe'ye biraz kızmakta haklıydı, çünkü tepeden tırnağa küle bulanmıştı.

Alice bir işe yaramayı çok istiyordu ve zavallı küçük Zambak bağıra bağıra neredeyse kendinden geçmek üzere olduğundan, Kraliçe'yi aceleyle aldı ve gürültücü küçük kızının yanına, masanın üstüne koydu.

Kraliçe soluk soluğa kaldı ve oturdu: havada yaptığı bu hızlı yolculuk nefesini büsbütün kesmişti; bir iki dakika küçük Zambak'a sessizce sarılmaktan başka bir şey yapamadı. Nefesi biraz yerine gelir gelmez küllerin arasında surat asarak oturan Beyaz Kral'a seslendi: "Yanardağa dikkat et!"

"Ne yanardağı?" dedi Kral, sanki bir yanardağ bulmak için en olası yer orasıymış gibi kaygıyla ateşe bakarak.

"Beni... havaya... uçurdu," diye soludu Kraliçe, nefesi hâlâ biraz kesik. "Yukarı çıkarken dikkat et... düzgün yoldan... havaya uçma!"

Alice, Beyaz Kral'ın parmaklıktan parmaklığa yavaş yavaş tırmanmaya çabalayışını seyretti, sonunda şöyle dedi: "Ama bu gidişle masaya varman saatler sürecek. Sana yardım etsem çok daha iyi olur, değil mi?" Ama Kral soruya hiç aldırmadı: onu ne duyabildiği ne de görebildiği apaçıktı.

Bunun üzerine Alice onu çok nazikçe aldı ve nefesini kesmemek için Kraliçe'yi kaldırdığından daha yavaş taşıdı; ama onu masaya koymadan önce, o kadar küle bulanmıştı ki, biraz tozunu alsa iyi olur diye düşündü.

Sonradan söylediğine göre, Kral görünmez bir elle havada tutulup tozunun alındığını fark edince yaptığı surat gibisini hayatı boyunca görmemişti: bağıramayacak kadar şaşırmıştı, ama gözleri ve ağzı gittikçe büyüyor, gittikçe yuvarlaklaşıyordu; sonunda Alice'in eli gülmekten öyle titredi ki az kalsın onu yere düşürüyordu.

"Ah, lütfen öyle suratlar yapma canım!" diye bağırdı, Kral'ın onu duyamadığını büsbütün unutarak. "Beni öyle güldürüyorsun ki seni zor tutuyorum! Hem ağzını da öyle kocaman açık tutma! Bütün küller içine girecek. İşte, şimdi bence yeterince temizsin!" diye ekledi, saçlarını düzeltip onu masanın üstüne, Kraliçe'nin yanına koyarken.

Kral hemen sırtüstü yere yığıldı ve kıpırdamadan yattı; Alice yaptığı şeyden biraz telaşlandı ve üstüne dökecek su bulabilir miyim diye odanın çevresini dolaştı. Ama bir şişe mürekkepten başka bir şey bulamadı; onunla geri döndüğünde Kral'ın kendine geldiğini, Kraliçe'yle birlikte korkulu bir fısıltıyla konuştuklarını gördü; öyle alçak sesle konuşuyorlardı ki Alice ne dediklerini zor duyabiliyordu.

Kral şöyle diyordu: "Seni temin ederim canım, bıyıklarımın ta uçlarına kadar buz kestim!"

Kraliçe de buna şöyle cevap verdi: "Senin hiç bıyığın yok ki."

"O anın dehşetini," diye devam etti Kral, "asla, asla unutmayacağım!"

"Unutacaksın ama," dedi Kraliçe, "bir not almazsan."

Alice, Kral'ın cebinden kocaman bir not defteri çıkarıp yazmaya başlamasını büyük bir ilgiyle seyretti. Aklına birden bir şey geldi ve Kral'ın omzunun epey üstüne taşan kalemin ucunu tutup onun yerine yazmaya başladı.

Zavallı Kral şaşkın ve mutsuz göründü ve bir süre hiçbir şey söylemeden kalemle boğuştu; ama Alice ona göre fazla güçlüydü ve sonunda Kral soluk soluğa şöyle dedi: "Canım! Gerçekten daha ince bir kalem almalıyım. Bununla hiç başa çıkamıyorum; niyet etmediğim her türlü şeyi yazıyor..."

"Ne türlü şeyler?" dedi Kraliçe, deftere bakarak (Alice oraya, "Beyaz Atlı maşadan aşağı kayıyor. Dengesi çok kötü," diye yazmıştı). "Bu senin duygularının notu değil ki!"

Masanın üstünde Alice'in yanında bir kitap duruyordu; Beyaz Kral'ı seyrederken (çünkü onun için hâlâ biraz kaygılıydı ve yine bayılırsa diye mürekkebi üstüne dökmek için hazır tutuyordu), okuyabileceği bir yer bulmak için sayfaları çevirdi, "çünkü hepsi bilmediğim bir dilde," dedi kendi kendine.

Şöyleydi:

CABBARVOK.

ralvot nakşıvık ;ıtkaçrazıK
;edebetö ıdralugrub ,radlırıF
,ralvogorob itfesmileç keP
.ıdalkıspahğöb raltar zusvuY

Bir süre bunun üstüne kafa yordu, ama sonunda aklına parlak bir fikir geldi. "Ama elbette bu bir Ayna kitabı! Bir aynaya tutarsam sözcüklerin hepsi yeniden doğru yöne döner."

Alice'in okuduğu şiir buydu:

CABBARVOK.

Kızarçaktı; kıvışkan tovlar
Fırıldar, burgulardı ötebede;
Pek çelimsefti borogovlar,
Yuvsuz ratlar böğhapsıkladı.

"Sakın Cabbarvok'tan, oğlum, sakın!
Isıran çeneler, kapan pençeler!
Sakın Cıbcıb kuşundan, uzak dur
Hırsöfkeli Bandırsnaç'tan!"

Eline aldı vorpal kılıcını:
Uzun zaman aradı mansırık düşmanı—
Sonra dinlendi Tumtum ağacının dibinde,
Bir süre durdu düşünceye dalmış.

Ve öyle hufkeli düşüncelere dalmışken,
Gözleri alev alev Cabbarvok
Vıfıldayarak geldi tulgay ormandan,
Geldikçe de burbuldadı!

Bir, iki! Bir, iki! Delip geçti
Vorpal kılıç, şakır şukur!
Ölü bıraktı onu, kesik başıyla
Hoplaya galumplaya döndü geri.

"Demek öldürdün Cabbarvok'u?
Gel kollarıma, nurlu oğlum benim!
Ah, şahamet gün! Halu! Halay!"
Kıkırdadı sevincinden.

Kızarçaktı; kıvışkan tovlar
Fırıldar, burgulardı ötebede;
Pek çelimsefti borogovlar,
Yuvsuz ratlar böğhapsıkladı.

"Çok güzel görünüyor," dedi şiiri bitirince, "ama anlaması epey zor!" (Gördüğünüz gibi, hiçbir şey anlamadığını kendine bile itiraf etmek istemiyordu.) "Nedense kafamı düşüncelerle dolduruyor gibi; yalnızca ne olduklarını tam bilmiyorum! Neyse, biri bir şeyi öldürdü: o kadarı, her halükârda, açık..."

"Ama ah!" diye düşündü Alice, birden ayağa fırlayarak, "acele etmezsem evin geri kalanının neye benzediğini görmeden Aynadan geri dönmek zorunda kalacağım! Önce bahçeye bir bakalım!" Bir anda odadan çıkmış, merdivenlerden aşağı koşmuştu; ya da en azından, tam koşmak sayılmazdı, Alice'in kendi kendine dediği gibi merdivenden çabuk ve kolayca inmenin yeni bir icadıydı. Parmaklarının uçlarını tırabzanın üstünde tuttu ve ayaklarıyla basamaklara dokunmadan bile usulca süzülerek indi; sonra holün içinden süzülerek geçti ve kapı pervazına tutunmasaydı aynı şekilde kapıdan dosdoğru dışarı çıkacaktı. Havada o kadar süzülmekten başı biraz dönmeye başlamıştı ve yeniden doğal yoldan yürüdüğünü görünce epey sevindi.$kitap$, 1359) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 2, $kitap$II. Canlı Çiçekler Bahçesi$kitap$, $kitap$"Şu tepenin üstüne çıkabilsem," dedi Alice kendi kendine, "bahçeyi çok daha iyi görürdüm; işte doğruca oraya giden bir yol da var; yani yok, oraya gitmiyor..." (yol boyunca birkaç adım gidip birkaç keskin dönemeci döndükten sonra), "ama sonunda gider herhalde. Ama ne tuhaf kıvrılıyor! Yoldan çok tirbuşona benziyor! Neyse, bu dönemeç tepeye gidiyordur herhalde... yok, gitmiyor! Bu doğruca eve geri gidiyor! Peki öyleyse, öbür yoldan deneyeceğim."

Ve öyle yaptı: bir aşağı bir yukarı dolaştı, dönemeç üstüne dönemeç denedi, ama ne yaparsa yapsın hep eve geri geliyordu. Hatta bir keresinde bir köşeyi her zamankinden biraz daha hızlı dönünce kendini durduramadan eve çarptı.

"Bunu konuşmanın hiç faydası yok," dedi Alice, eve bakıp evin onunla tartışıyormuş gibi yaparak. "Şimdilik yeniden içeri girmeyeceğim. Biliyorum, yine Aynadan geçmem gerekecek, eski odaya dönmem; o zaman da bütün maceralarım sona erer!"

Böylece kararlılıkla eve sırtını döndü ve tepeye varana dek dosdoğru gitmeye karar vererek yola bir kez daha koyuldu. Birkaç dakika her şey yolunda gitti ve tam "Bu sefer gerçekten başaracağım..." diyordu ki yol birden kıvrıldı ve silkelendi (sonradan anlattığına göre); bir sonraki anda kendini gerçekten de kapıdan içeri girerken buldu.

"Ah, bu çok kötü!" diye bağırdı. "Yola böyle çıkan bir ev hiç görmedim! Hiç!"

Ama tepe tam karşısında görünüyordu, yani yeniden başlamaktan başka yapacak bir şey yoktu. Bu sefer kenarı papatyalarla çevrili, ortasında bir söğüt ağacı büyüyen büyük bir çiçek tarhına rastladı.

"Ey Kaplan Zambağı," dedi Alice, rüzgârda zarifçe salınan birine seslenerek, "keşke konuşabilseydin!"

"Konuşabiliriz," dedi Kaplan Zambağı, "konuşmaya değer biri olduğunda."

Alice öyle şaşırdı ki bir dakika konuşamadı: sanki nefesi büsbütün kesilmişti. Sonunda, Kaplan Zambağı yalnızca salınmaya devam edince, yeniden konuştu; çekingen bir sesle, neredeyse fısıltıyla: "Bütün çiçekler konuşabilir mi?"

"Senin kadar," dedi Kaplan Zambağı. "Hem de çok daha yüksek sesle."

"Bizim önce söze başlamamız görgüsüzlük olur, biliyorsun," dedi Gül, "ben de gerçekten ne zaman konuşacaksın diye merak ediyordum! Kendi kendime dedim ki, 'Yüzünde biraz akıl var, zeki bir yüz olmasa da!' Yine de rengin doğru, bu da çok şey demek."

"Ben renge aldırmıyorum," dedi Kaplan Zambağı. "Taç yaprakları biraz daha kıvrık olsa, hiçbir eksiği kalmazdı."

Alice eleştirilmekten hoşlanmadı, o yüzden soru sormaya başladı. "Burada, size bakacak kimse olmadan dikilmiş olmaktan bazen korkmuyor musunuz?"

"Ortada ağaç var ya," dedi Gül, "başka ne işe yarar ki?"

"Ama bir tehlike gelse ne yapabilir ki?" diye sordu Alice.

"Havlayabilir," dedi Gül.

"'Hav hav!' der!" diye bağırdı bir Papatya. "Dalları rüzgârda o yüzden öyle hışırdar!"

"Bunu bilmiyor muydun?" diye bağırdı başka bir Papatya; derken hepsi birden bağırmaya başladı, sonunda hava küçük, tiz seslerle dolmuş gibiydi. "Susun, hepiniz!" diye bağırdı Kaplan Zambağı, tutkuyla bir o yana bir bu yana salınarak ve heyecandan titreyerek.

"Onlara erişemeyeceğimi biliyorlar!" diye soludu, titreyen başını Alice'e doğru eğerek. "Yoksa bunu yapmaya cesaret edemezlerdi!"

"Boş ver!" dedi Alice yatıştırıcı bir sesle ve tam yeniden başlamak üzere olan papatyalara doğru eğilerek fısıldadı: "Dilinizi tutmazsanız sizi koparırım!"

Bir anda sessizlik oldu ve pembe papatyalardan birkaçı bembeyaz kesildi.

"İşte böyle!" dedi Kaplan Zambağı. "Papatyalar hepsinin en kötüsü. Biri konuşunca hepsi birden başlar; nasıl sürüp gittiklerini duymak insanı soldurmaya yeter!"

"Hepiniz nasıl oluyor da bu kadar güzel konuşabiliyorsunuz?" dedi Alice, bir iltifatla onun keyfini düzeltmeyi umarak. "Daha önce pek çok bahçeye gittim, ama hiçbir çiçek konuşamıyordu."

"Elini aşağı uzat da toprağı yokla," dedi Kaplan Zambağı. "O zaman nedenini anlarsın."

Alice öyle yaptı. "Çok sert," dedi, "ama bunun konuyla ne ilgisi var, anlamıyorum."

"Çoğu bahçede," dedi Kaplan Zambağı, "tarhları fazla yumuşak yaparlar; o yüzden çiçekler hep uyur."

Bu çok iyi bir sebep gibi geldi ve Alice bunu öğrendiğine pek sevindi. "Bunu daha önce hiç düşünmemiştim!" dedi.

"Bence sen hiç düşünmüyorsun," dedi Gül epey sert bir sesle.

"Bundan daha aptal görünen birini hiç görmedim," dedi bir Menekşe, öyle ani söyledi ki Alice yerinden sıçradı; çünkü o daha önce hiç konuşmamıştı.

"Kes sesini!" diye bağırdı Kaplan Zambağı. "Sanki hiç birini görmüşsün gibi! Başını yaprakların altında tutup orada horul horul uyuyorsun; dünyada neler olup bittiğini bir tomurcuktan fazla bilmiyorsun!"

"Bahçede benden başka insan var mı?" dedi Alice, Gül'ün son sözünü duymazdan gelmeyi seçerek.

"Bahçede senin gibi dolaşabilen bir çiçek daha var," dedi Gül. "Bunu nasıl yapıyorsunuz, merak ediyorum..." ("Sen hep merak ediyorsun," dedi Kaplan Zambağı), "ama o senden daha gür."

"Bana benziyor mu?" diye sordu Alice hevesle, çünkü aklından şu düşünce geçmişti: "Bahçede bir yerlerde başka bir küçük kız var!"

"Eh, onun da senin gibi biçimsiz bir şekli var," dedi Gül, "ama daha kırmızı; taç yaprakları da daha kısa, sanırım."

"Taç yaprakları sıkıca toplanmış, neredeyse bir yıldız çiçeği gibi," diye araya girdi Kaplan Zambağı, "seninkiler gibi gelişigüzel dağılmış değil."

"Ama bu senin kabahatin değil," diye ekledi Gül nazikçe, "solmaya başlıyorsun, biliyorsun; o zaman da insanın taç yapraklarının biraz dağılmasına engel olunamaz."

Alice bu fikirden hiç hoşlanmadı; bu yüzden konuyu değiştirmek için sordu: "Buraya hiç gelir mi?"

"Onu yakında görürsün herhalde," dedi Gül. "Dikenli türden biridir."

"Dikenlerini nerede taşıyor?" diye sordu Alice biraz merakla.

"Elbette başının çevresinde," diye cevap verdi Gül. "Senin de biraz dikenin olmamasına şaşıyordum. Bunun genel kural olduğunu sanıyordum."

"Geliyor!" diye bağırdı Hezaren. "Ayak seslerini duyuyorum, güm, güm, çakıllı yolda!"

Alice hevesle çevresine bakındı ve gelenin Kırmızı Kraliçe olduğunu gördü. "Epey büyümüş!" oldu ilk sözü. Gerçekten de öyleydi: Alice onu ilk kez küllerin arasında bulduğunda yalnızca yedi sekiz santim boyundaydı; şimdiyse işte buradaydı, Alice'in kendisinden yarım baş daha uzun!

"Bunu temiz hava yapıyor," dedi Gül, "burada hava harika güzeldir."

"Sanırım gidip onu karşılayacağım," dedi Alice, çünkü çiçekler yeterince ilginç olsa da gerçek bir Kraliçe'yle sohbet etmenin çok daha görkemli olacağını hissediyordu.

"Bunu hiç yapamazsın," dedi Gül. "Sana öbür yöne yürümeni öğütlerim."

Bu Alice'e saçma geldi, o yüzden hiçbir şey demeden hemen Kırmızı Kraliçe'ye doğru yola koyuldu. Şaşırtıcı bir biçimde onu bir anda gözden kaybetti ve kendini yine ön kapıdan içeri girerken buldu.

Biraz sinirlenerek geri çekildi ve Kraliçe'yi her yerde aradıktan sonra (sonunda onu çok uzakta gördü), bu sefer ters yöne yürüme planını denemeye karar verdi.

Plan harika işledi. Daha bir dakika yürümemişti ki kendini Kırmızı Kraliçe'yle yüz yüze ve uzun zamandır varmaya çalıştığı tepeyi tam karşısında buldu.

"Nereden geliyorsun?" dedi Kırmızı Kraliçe. "Hem nereye gidiyorsun? Başını kaldır, güzel konuş ve durmadan parmaklarınla oynama."

Alice bütün bu talimatlara uydu ve elinden geldiğince yolunu kaybettiğini anlattı.

"Senin yolun derken ne demek istediğini bilmiyorum," dedi Kraliçe, "buralardaki bütün yollar bana ait. Ama buraya neden geldin ki?" diye ekledi daha yumuşak bir sesle. "Ne diyeceğini düşünürken reverans yap. Zaman kazandırır."

Alice buna biraz şaşırdı, ama Kraliçe'den inanmayacak kadar çekinmişti. "Eve gidince bunu deneyeceğim," diye düşündü kendi kendine, "bir dahaki sefer akşam yemeğine biraz geç kaldığımda."

"Şimdi cevap verme zamanın," dedi Kraliçe saatine bakarak, "konuşurken ağzını biraz daha aç ve her zaman 'Majesteleri' de."

"Ben yalnızca bahçenin neye benzediğini görmek istemiştim, Majesteleri..."

"Doğru," dedi Kraliçe, başını okşayarak; Alice bundan hiç hoşlanmadı. "Gerçi sen 'bahçe' diyorsun ya... Ben öyle bahçeler gördüm ki onların yanında bu bir çöl kalır."

Alice bu konuda tartışmaya cesaret edemedi, ama devam etti: "...ve şu tepenin tepesine giden yolu bulmaya çalışayım diye düşündüm..."

"Sen 'tepe' diyorsun ya," diye araya girdi Kraliçe, "sana öyle tepeler gösterebilirim ki onların yanında buna vadi dersin."

"Hayır, demem," dedi Alice, sonunda şaşkınlıkla ona karşı çıkıverip, "bir tepe vadi olamaz, biliyorsunuz. Bu saçmalık olur..."

Kırmızı Kraliçe başını salladı. "İstersen buna 'saçmalık' diyebilirsin," dedi, "ama ben öyle saçmalıklar duydum ki onların yanında bu bir sözlük kadar akıllıca kalır!"

Alice yine reverans yaptı, çünkü Kraliçe'nin ses tonundan biraz gücendiğinden korktu; ve küçük tepenin tepesine varana dek sessizce yürüdüler.

Birkaç dakika Alice hiç konuşmadan durdu, her yöne, ülkenin üzerine baktı; hem de çok tuhaf bir ülkeydi. Bir yandan öbür yana dosdoğru akan bir sürü minicik dere vardı; aradaki toprak da dereden dereye uzanan bir sürü küçük yeşil çitle karelere bölünmüştü.

"Vallahi tıpkı kocaman bir satranç tahtası gibi çizilmiş!" dedi Alice sonunda. "Bir yerlerde dolaşan taşlar olmalı... hah, işte varlar!" diye ekledi sevinçli bir sesle ve devam ederken kalbi heyecandan hızlı hızlı çarpmaya başladı. "Oynanan koskocaman bir satranç oyunu bu, bütün dünyada; tabii burası gerçekten dünyaysa. Ah, ne eğlenceli! Keşke onlardan biri olsam! Katılabilsem Piyon olmaya da razıyım; gerçi elbette en çok Kraliçe olmak isterdim."

Bunu söylerken gerçek Kraliçe'ye biraz utangaçça baktı, ama arkadaşı yalnızca hoş bir gülümsemeyle şöyle dedi: "Bu kolayca ayarlanır. İstersen Beyaz Kraliçe'nin Piyonu olabilirsin, çünkü Zambak oynamak için çok küçük; başlangıçta İkinci Karedesin; Sekizinci Kareye vardığında Kraliçe olacaksın..." Tam o anda, nasıl olduysa, koşmaya başladılar.

Alice sonradan bunu düşündüğünde nasıl başladıklarını bir türlü çıkaramadı: tek hatırladığı, el ele koştukları ve Kraliçe'nin öyle hızlı gittiği ki ona yetişmek için var gücünü harcaması gerektiğiydi; Kraliçe de durmadan "Daha hızlı! Daha hızlı!" diye bağırıyordu; Alice daha hızlı gidemeyeceğini hissediyordu, ama bunu söyleyecek nefesi kalmamıştı.

İşin en tuhaf yanı, çevrelerindeki ağaçların ve öteki şeylerin yerlerinin hiç değişmemesiydi: ne kadar hızlı giderlerse gitsinler, hiçbir şeyin yanından geçmiyor gibiydiler. "Acaba her şey bizimle birlikte mi gidiyor?" diye düşündü zavallı şaşkın Alice. Kraliçe de düşüncelerini tahmin etmiş gibiydi, çünkü şöyle bağırdı: "Daha hızlı! Konuşmaya çalışma!"

Alice'in öyle bir niyeti de yoktu zaten. Öyle soluksuz kalmıştı ki bir daha hiç konuşamayacakmış gibi hissediyordu; Kraliçe de hâlâ "Daha hızlı! Daha hızlı!" diye bağırıyor ve onu sürüklüyordu. "Varmak üzere miyiz?" diyebildi Alice sonunda soluk soluğa.

"Varmak üzere mi!" diye tekrarladı Kraliçe. "Orayı on dakika önce geçtik! Daha hızlı!" Bir süre sessizce koşmaya devam ettiler; rüzgâr Alice'in kulaklarında ıslık çalıyor ve, ona öyle geliyordu ki, neredeyse saçlarını başından uçuruyordu.

"Şimdi! Şimdi!" diye bağırdı Kraliçe. "Daha hızlı! Daha hızlı!" Ve öyle hızlı gittiler ki sonunda ayaklarıyla yere neredeyse hiç değmeden havada süzülüyor gibiydiler; derken birden, tam Alice büsbütün tükenmek üzereyken, durdular ve Alice kendini yerde, nefes nefese ve başı dönerek otururken buldu.

Kraliçe onu bir ağaca yasladı ve nazikçe şöyle dedi: "Şimdi biraz dinlenebilirsin." Alice büyük bir şaşkınlıkla çevresine bakındı. "Aa, inanıyorum ki bütün bu süre boyunca bu ağacın altındaymışız! Her şey tıpkı olduğu gibi!"

"Elbette," dedi Kraliçe, "nasıl olmasını isterdin?"

"Şey, bizim ülkemizde," dedi Alice, hâlâ biraz soluyarak, "genellikle başka bir yere varırsınız; bizim yaptığımız gibi uzun süre çok hızlı koşarsanız."

"Ne ağır bir ülke!" dedi Kraliçe. "Burada ise, görüyorsun, aynı yerde kalabilmek için elinden gelen bütün koşuyu koşman gerekir. Başka bir yere varmak istiyorsan en az bunun iki katı hızlı koşmalısın!"

"Lütfen, denememeyi tercih ederim!" dedi Alice. "Burada kalmaktan çok memnunum; yalnızca öyle sıcakladım, öyle susadım ki!"

"Ne istediğini biliyorum!" dedi Kraliçe güler yüzle, cebinden küçük bir kutu çıkararak. "Bir bisküvi alır mısın?"

Alice, hiç de istediği şey olmasa da "Hayır" demenin kibarlık olmayacağını düşündü. Bu yüzden aldı ve elinden geldiğince yedi; çok kuruydu; hayatı boyunca hiç bu kadar boğulmanın eşiğine gelmediğini düşündü.

"Sen serinlenirken," dedi Kraliçe, "ben de ölçüleri alayım." Cebinden santim işaretli bir şerit çıkardı ve toprağı ölçmeye, oraya buraya küçük kazıklar çakmaya başladı.

"İki adımın sonunda," dedi, mesafeyi işaretlemek için bir kazık çakarak, "sana talimatlarını vereceğim. Bir bisküvi daha alır mısın?"

"Hayır, teşekkür ederim," dedi Alice, "bir tane yeterli!"

"Susuzluğun geçti, umarım?" dedi Kraliçe.

Alice buna ne diyeceğini bilemedi, ama neyse ki Kraliçe cevap beklemedi, devam etti. "Üç adımın sonunda onları tekrarlayacağım, unutursun diye. Dördün sonunda hoşça kal diyeceğim. Beşin sonunda da gideceğim!"

Bu arada bütün kazıkları çakmıştı; Alice büyük bir ilgiyle onun ağaca dönüşünü ve sonra sıra boyunca yavaş yavaş yürümeye başlayışını seyretti.

İki adımlık kazıkta döndü ve şöyle dedi: "Piyon ilk hamlesinde iki kare gider, biliyorsun. Yani Üçüncü Kareden çok hızlı geçeceksin, trenle herhalde, ve kendini bir çırpıda Dördüncü Karede bulacaksın. O kare Tweedledum ile Tweedledee'nin; Beşinci kare çoğunlukla su; Altıncısı Humpty Dumpty'nin... Ama hiçbir şey söylemiyor musun?"

"Ben... ben tam o anda bir şey söylemem gerektiğini bilmiyordum," diye kekeledi Alice.

"Şöyle demeliydin," diye devam etti Kraliçe ciddi bir sitemle, "'Bütün bunları bana anlatmanız son derece büyük bir incelik'; neyse, söylemiş sayalım. Yedinci Kare baştan başa orman; ama Atlılardan biri sana yolu gösterecek; Sekizinci Karede de birlikte Kraliçe olacağız, orada her şey ziyafet ve eğlence!" Alice kalkıp reverans yaptı ve yeniden oturdu.

Bir sonraki kazıkta Kraliçe yine döndü ve bu sefer şöyle dedi: "Bir şeyin Türkçesini bulamadığında Fransızca konuş; yürürken ayak uçlarını dışa çevir; ve kim olduğunu unutma!" Bu sefer Alice'in reverans yapmasını beklemedi, hızla bir sonraki kazığa yürüdü; orada bir an dönüp "hoşça kal" dedi, sonra aceleyle sonuncusuna gitti.

Nasıl oldu, Alice hiç bilemedi, ama tam son kazığa vardığında Kraliçe gitmişti. Havada mı yok olmuştu, yoksa ormana mı hızla koşmuştu ("hem çok hızlı koşabiliyor!" diye düşündü Alice), tahmin etmenin hiçbir yolu yoktu; ama gitmişti; Alice de bir Piyon olduğunu ve yakında hamle yapma zamanının geleceğini hatırlamaya başladı.$kitap$, 1258) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 3, $kitap$III. Ayna Böcekleri$kitap$, $kitap$Elbette yapılacak ilk şey, yolculuk edeceği ülkeyi baştan aşağı bir gözden geçirmekti. "Coğrafya öğrenmeye çok benziyor," diye düşündü Alice, biraz daha uzağı görebilmek umuduyla ayak parmaklarının ucunda dururken. "Başlıca ırmaklar: hiç yok. Başlıca dağlar: tek dağın üstündeyim, ama bir adı olduğunu sanmıyorum. Başlıca kasabalar: aa, şu aşağıda bal yapan yaratıklar da ne? Arı olamazlar; kimse bir buçuk kilometre öteden arı görmemiştir, biliyorsun..." ve bir süre sessizce durup çiçeklerin arasında koşuşturan, hortumunu onların içine sokan birini seyretti; "tıpkı sıradan bir arı gibi," diye düşündü Alice.

Ama bu sıradan bir arıdan başka her şeydi: aslında bir filti; Alice bunu çok geçmeden anladı, gerçi bu fikir ilk başta nefesini büsbütün kesti. "Hem çiçekler de kim bilir ne kocamandır!" oldu bir sonraki düşüncesi. "Çatıları alınmış, saplar takılmış kulübeler gibi bir şey; kim bilir ne kadar bal yapıyorlardır! Sanırım aşağı inip... yok, şimdilik gitmeyeceğim," diye devam etti, tam tepeden aşağı koşmaya başlarken kendini durdurup birden böyle çekingenleşmesine bir bahane bulmaya çalışarak. "Onları kovalamak için uzun, iyi bir dal olmadan aralarına inmek hiç olmaz. Hem yürüyüşümü nasıl bulduğumu sorduklarında ne eğlenceli olacak. Diyeceğim ki: 'Ah, epey hoşuma gitti...' (burada o çok sevdiği küçük baş sallayışı geldi), 'yalnızca öyle tozlu ve sıcaktı ki, filler de öyle rahat vermedi ki!'"

"Sanırım öbür taraftan ineceğim," dedi bir duraklamadan sonra, "belki filleri sonra ziyaret ederim. Hem Üçüncü Kareye girmeyi öyle çok istiyorum ki!"

Böylece bu bahaneyle tepeden aşağı koştu ve altı küçük dereden ilkinin üstünden atladı.

* * *

"Biletler, lütfen!" dedi Kondüktör, başını pencereden içeri uzatarak. Bir anda herkes bir bilet uzatıyordu: biletler aşağı yukarı insanlar kadar büyüktü ve vagonu büsbütün dolduruyor gibiydiler.

"Hadi bakalım! Biletini göster, çocuk!" diye devam etti Kondüktör, Alice'e öfkeyle bakarak. Bir sürü ses de hep birlikte ("bir şarkının nakaratı gibi," diye düşündü Alice) şöyle dedi: "Onu bekletme, çocuk! Onun zamanının dakikası bin altın eder!"

"Korkarım hiç biletim yok," dedi Alice korkulu bir sesle, "geldiğim yerde bilet gişesi yoktu." Ve ses korosu yine başladı: "Geldiği yerde gişeye yer yoktu. Oralarda toprağın santimi bin altın eder!"

"Bahane uydurma," dedi Kondüktör, "makinistten almalıydın." Ve ses korosu bir kez daha sürdürdü: "Lokomotifi süren adamdan. Hem yalnızca dumanının her püfü bin altın eder!"

Alice kendi kendine düşündü: "O zaman konuşmanın hiç faydası yok." Sesler bu sefer katılmadı, çünkü Alice konuşmamıştı; ama onu çok şaşırtarak hep bir ağızdan düşündüler (umarım hep bir ağızdan düşünmenin ne demek olduğunu anlıyorsunuzdur, çünkü itiraf etmeliyim ki ben anlamıyorum): "Hiçbir şey söylememek daha iyi. Dilin her sözcüğü bin altın eder!"

"Bu gece rüyamda bin altın göreceğim, biliyorum göreceğim!" diye düşündü Alice.

Bütün bu süre boyunca Kondüktör ona önce bir dürbünle, sonra bir mikroskopla, sonra da bir opera dürbünüyle bakıyordu. Sonunda, "Yanlış yöne gidiyorsun," dedi ve pencereyi kapatıp gitti.

"Bu kadar küçük bir çocuk," dedi karşısında oturan bey (beyaz kâğıttan giysiler giymişti), "kendi adını bilmese bile hangi yöne gittiğini bilmeli!"

Beyazlı beyin yanında oturan bir Keçi gözlerini kapadı ve yüksek sesle şöyle dedi: "Alfabesini bilmese bile bilet gişesinin yolunu bilmeli!"

Keçinin yanında bir Böcek oturuyordu (doğrusu bütünüyle çok tuhaf bir vagon dolusu yolcuydu) ve hepsinin sırayla konuşması kural gibi göründüğünden, o da sürdürdü: "Buradan bagaj olarak geri gitmesi gerekecek!"

Alice Böceğin ötesinde kimin oturduğunu göremedi, ama sonra boğuk bir ses konuştu. "Lokomotif değiştirin..." dedi, ve orada boğuldu ve susmak zorunda kaldı.

"Bir ata benziyor," diye düşündü Alice kendi kendine. Kulağının hemen dibinden son derece küçük bir ses şöyle dedi: "Bununla bir şaka yapabilirsin; 'at' ile 'atmak' üstüne bir şey, biliyorsun."

Sonra uzaktan çok yumuşak bir ses şöyle dedi: "Üstüne 'Dikkat, kırılacak kız' etiketi yapıştırılmalı, biliyorsun..."

Ondan sonra başka sesler de sürdürdü ("Vagonda ne çok insan var!" diye düşündü Alice): "Postayla gönderilmeli, üstünde pul gibi bir baş var..." "Telgrafla mesaj olarak gönderilmeli..." "Yolun geri kalanında treni kendisi çekmeli..." ve böyle devam etti.

Ama beyaz kâğıtlar giymiş bey öne eğildi ve kulağına fısıldadı: "Hepsinin söylediklerine aldırma canım, ama tren her durduğunda bir gidiş-dönüş bileti al."

"Hiç de almayacağım!" dedi Alice epey sabırsızca. "Ben bu tren yolculuğuna hiç ait değilim; az önce bir ormandaydım ve keşke oraya geri dönebilsem!"

"Bununla bir şaka yapabilirsin," dedi kulağının dibindeki küçük ses, "'elinden gelse yapardın' üstüne bir şey, biliyorsun."

"Öyle takılma," dedi Alice, sesin nereden geldiğini görmek için boşuna çevresine bakınarak, "bir şaka yapılmasını o kadar çok istiyorsan neden kendin yapmıyorsun?"

Küçük ses derin derin iç çekti: belli ki çok mutsuzdu; Alice de onu avutmak için acıyan bir şeyler söyleyecekti, "keşke başkaları gibi iç çekse!" diye düşündü. Ama bu öyle olağanüstü küçük bir iç çekişti ki kulağının ta dibinden gelmeseydi hiç duymayacaktı. Bunun sonucu da kulağını çok gıdıklaması ve zavallı küçük yaratığın mutsuzluğunu aklından büsbütün çıkarması oldu.

"Biliyorum, sen bir dostsun," diye devam etti küçük ses, "sevgili bir dost, eski bir dost. Hem bir böcek olsam da bana zarar vermezsin."

"Ne tür bir böcek?" diye sordu Alice biraz kaygıyla. Asıl bilmek istediği, sokup sokamayacağıydı, ama bunun pek kibar bir soru olmayacağını düşündü.

"Ne, yani sen sevmiyor..." diye başladı küçük ses, ama lokomotifin tiz bir çığlığı onu bastırdı ve herkes, Alice de dahil, telaşla yerinden fırladı.

Başını pencereden dışarı uzatmış olan At, sakin sakin geri çekti ve şöyle dedi: "Yalnızca üstünden atlamamız gereken bir dere." Herkes bundan memnun göründü, gerçi Alice trenlerin atlaması fikrinden biraz tedirgin oldu. "Neyse, bizi Dördüncü Kareye götürecek, bu da bir teselli!" dedi kendi kendine. Bir sonraki anda vagonun dosdoğru havaya yükseldiğini hissetti ve korkuyla eline en yakın şeye sarıldı; bu da Keçinin sakalı çıktı.

* * *

Ama sakal ona dokunur dokunmaz eriyip gitti sanki ve kendini bir ağacın altında sessizce otururken buldu; Sivrisinek ise (konuştuğu böcek oydu) tam başının üstündeki bir dalda dengede durmuş, kanatlarıyla onu yelpazeliyordu.

Gerçekten de çok büyük bir Sivrisinekti: "aşağı yukarı bir tavuk büyüklüğünde," diye düşündü Alice. Yine de bu kadar uzun süre birlikte konuştuktan sonra ondan çekinemiyordu.

"...yani sen bütün böcekleri sevmiyor musun?" diye devam etti Sivrisinek, sanki hiçbir şey olmamış gibi sakin sakin.

"Konuşabildiklerinde severim," dedi Alice. "Benim geldiğim yerde hiçbiri konuşmaz."

"Senin geldiğin yerde hangi tür böceklerle sevinirsiniz?" diye sordu Sivrisinek.

"Ben böceklerle hiç sevinmem," diye açıkladı Alice, "çünkü onlardan epey korkarım; en azından büyük türlerinden. Ama sana bazılarının adlarını söyleyebilirim."

"Elbette adlarıyla çağrılınca cevap veriyorlardır?" dedi Sivrisinek kayıtsızca.

"Öyle yaptıklarını hiç görmedim."

"Cevap vermeyeceklerse," dedi Sivrisinek, "adlarının olmasının ne faydası var?"

"Onlara hiçbir faydası yok," dedi Alice, "ama onlara ad verenlere faydalıdır herhalde. Değilse, şeylerin neden adı var ki?"

"Bilemem," diye cevap verdi Sivrisinek. "Daha ileride, şu aşağıdaki ormanda, hiçbir şeyin adı yok. Neyse, böcek listene devam et: zaman kaybediyorsun."

"Şey, at sineği var," diye başladı Alice, adları parmaklarıyla sayarak.

"Peki," dedi Sivrisinek, "şu çalının yarısında, bakarsan, bir Sallanan-at-sineği görürsün. Baştan aşağı tahtadan yapılmıştır ve daldan dala sallanarak dolaşır."

"Neyle beslenir?" diye sordu Alice büyük bir merakla.

"Ağaç özü ve talaşla," dedi Sivrisinek. "Listeye devam et."

Alice Sallanan-at-sineğine büyük bir ilgiyle baktı ve öyle parlak ve yapış yapış görünüyordu ki yeni boyanmış olması gerektiğine karar verdi; sonra devam etti.

"Bir de ejderha sineği var."

"Başının üstündeki dala bak," dedi Sivrisinek, "orada bir Alevli-ejderha-sineği bulursun. Gövdesi Noel pudingindendir, kanatları çobanpüskülü yapraklarından, başı da konyakta yanan bir kuru üzüm."

"Peki o neyle beslenir?" diye sordu Alice, önceki gibi.

"Buğday lapası ve kıymalı turtayla," diye cevap verdi Sivrisinek, "yuvasını da bir Noel hediyesi kutusuna yapar."

"Sonra kelebek var," diye devam etti Alice, başı alev alev yanan böceğe iyice baktıktan ve kendi kendine, "Acaba böceklerin mumlara uçmaya bu kadar meraklı olmalarının sebebi bu mu? Alevli-ejderha-sineğine dönüşmek istedikleri için!" diye düşündükten sonra.

"Ayaklarının dibinde sürünen," dedi Sivrisinek (Alice biraz telaşla ayaklarını geri çekti), "bir Tereyağlı-ekmek-kelebeği görebilirsin. Kanatları ince tereyağlı ekmek dilimleridir, gövdesi bir ekmek kabuğu, başı da bir kesme şeker."

"Peki o neyle beslenir?"

"Kaymaklı açık çayla."

Alice'in aklına yeni bir güçlük geldi. "Ya bulamazsa?" dedi.

"O zaman ölür, elbette."

"Ama bu çok sık oluyor olmalı," dedi Alice düşünceli düşünceli.

"Her zaman olur," dedi Sivrisinek.

Bundan sonra Alice bir iki dakika sessizce düşünüp durdu. Sivrisinek bu arada başının çevresinde vızıldayıp dönerek eğlendi; sonunda yeniden kondu ve şöyle dedi: "Herhalde adını kaybetmek istemezsin?"

"Hayır, elbette istemem," dedi Alice, biraz kaygıyla.

"Yine de bilemiyorum," diye devam etti Sivrisinek kayıtsız bir sesle, "bir düşünsene, eve onsuz gitmeyi becerebilsen ne kadar işine yarardı! Örneğin mürebbiyen seni derse çağırmak istese, 'Buraya gel...' diye seslenirdi ve orada susmak zorunda kalırdı, çünkü seslenecek bir ad olmazdı; sen de elbette gitmek zorunda kalmazdın, biliyorsun."

"Bu asla olmaz, eminim," dedi Alice, "mürebbiyem bunun için beni derslerden bağışlamayı aklından bile geçirmez. Adımı hatırlayamasa bana hizmetçilerin yaptığı gibi 'Küçük Hanım!' der."

"Eh, 'Küçük' deyip başka bir şey demese," dedi Sivrisinek, "dersler de senin için küçülür giderdi elbette. Bu bir şaka. Keşke sen yapmış olsaydın."

"Neden ben yapmış olmamı istiyorsun?" diye sordu Alice. "Çok kötü bir şaka."

Ama Sivrisinek yalnızca derin derin iç çekti; yanaklarından iki iri gözyaşı yuvarlandı.

"Seni bu kadar mutsuz ediyorsa," dedi Alice, "şaka yapmamalısın."

Sonra o hüzünlü küçük iç çekişlerden biri daha geldi ve bu sefer zavallı Sivrisinek gerçekten iç çeke çeke yok olmuş gibiydi, çünkü Alice başını kaldırdığında dalın üstünde hiçbir şey görünmüyordu; o kadar uzun süre kıpırdamadan oturmaktan epey üşümeye başladığı için de kalktı ve yürümeye devam etti.

Çok geçmeden öbür yanında bir orman bulunan açık bir tarlaya vardı: bu orman bir öncekinden çok daha karanlık görünüyordu ve Alice içine girmekten biraz çekindi. Ama bir daha düşününce devam etmeye karar verdi: "çünkü kesinlikle geri dönmeyeceğim," diye düşündü kendi kendine; hem Sekizinci Kareye giden tek yol buydu.

"Burası şeylerin adının olmadığı orman olmalı," dedi kendi kendine düşünceli düşünceli. "Acaba içeri girince adıma ne olacak? Onu kaybetmeyi hiç istemem; çünkü bana başka bir ad vermeleri gerekir ve neredeyse kesin çirkin bir ad olur. Ama o zaman eğlenceli olan, eski adımı alan yaratığı bulmaya çalışmak olurdu! Tıpkı köpeklerini kaybeden insanların verdiği ilanlar gibi, biliyorsun: 'Karabaş adına cevap verir; pirinç bir tasması vardı.' Bir düşünsene, karşına çıkan her şeye 'Alice' diye seslendiğini, biri cevap verene kadar! Ama akıllılarsa hiç cevap vermezler."

Böyle gevezelik ederken ormana vardı: çok serin ve gölgeli görünüyordu. "Neyse, her halükârda bu büyük bir rahatlık," dedi ağaçların altına adım atarken, "o kadar sıcaktan sonra şeyin... şeyin... neyin içine girmek?" diye devam etti, sözcüğü bir türlü bulamamasına epey şaşırarak. "Yani şeyin... şeyin altına... bunun altına girmek, biliyorsun!" diyerek elini ağacın gövdesine koydu. "Acaba kendine ne diyor? İnanıyorum ki hiç adı yok; aa, elbette yok!"

Bir dakika sessizce durup düşündü; sonra birden yeniden başladı. "Demek sonunda gerçekten oldu! Peki şimdi ben kimim? Hatırlayacağım, elimden gelirse! Bunu yapmaya kararlıyım!" Ama kararlı olmak ona pek yardım etmedi; uzun uzun kafa yorduktan sonra tek söyleyebildiği şu oldu: "A, biliyorum, A ile başlıyor!"

Tam o sırada oradan bir Geyik Yavrusu geçti: Alice'e iri, uysal gözleriyle baktı, ama hiç korkmuş görünmüyordu. "Gel bakalım! Gel bakalım!" dedi Alice, elini uzatıp onu okşamaya çalışarak; ama yavru yalnızca biraz geri sıçradı ve yine ona bakarak durdu.

"Sen kendine ne diyorsun?" dedi Geyik Yavrusu sonunda. Ne yumuşak, ne tatlı bir sesi vardı!

"Keşke bilseydim!" diye düşündü zavallı Alice. Epey üzgün bir sesle cevap verdi: "Şu an için hiçbir şey."

"Bir daha düşün," dedi yavru, "bu olmaz."

Alice düşündü, ama bir şey çıkmadı. "Lütfen, kendine ne dediğini bana söyler misin?" dedi çekinerek. "Bunun biraz yardımı olabilir sanırım."

"Biraz daha ileri gelirsen söylerim," dedi Geyik Yavrusu. "Burada hatırlayamıyorum."

Böylece ormanın içinden birlikte yürüdüler; Alice kollarını sevgiyle Geyik Yavrusunun yumuşak boynuna dolamıştı; sonunda başka bir açık tarlaya çıktılar; burada Geyik Yavrusu birden havaya sıçradı ve silkinip Alice'in kollarından kurtuldu. "Ben bir Geyik Yavrusuyum!" diye bağırdı sevinçli bir sesle, "aman Tanrım! sen de bir insan çocuğusun!" Güzel kahverengi gözlerinde birden bir korku belirdi ve bir an sonra son hızla fırlayıp gitmişti.

Alice arkasından bakakaldı; sevgili küçük yol arkadaşını böyle birden kaybetmenin üzüntüsünden neredeyse ağlayacaktı. "Neyse, artık adımı biliyorum," dedi, "bu da bir teselli. Alice... Alice... bir daha unutmayacağım. Peki şimdi şu yol levhalarından hangisini izlemeliyim acaba?"

Bu cevaplanması pek zor bir soru değildi, çünkü ormanın içinden geçen tek bir yol vardı ve iki yol levhası da onu gösteriyordu. "Yol ayrılıp da farklı yönleri gösterdiklerinde karar veririm," dedi Alice kendi kendine.

Ama bunun olacağa benzemiyordu. Uzun uzun yürüdü, ama yol nerede ayrılsa mutlaka aynı yönü gösteren iki levha vardı; birinin üstünde 'TWEEDLEDUM'UN EVİNE', öbürünün üstünde 'TWEEDLEDEE'NİN EVİNE' yazıyordu.

"İnanıyorum ki," dedi Alice sonunda, "aynı evde oturuyorlar! Bunu daha önce nasıl düşünmedim... Ama orada uzun kalamam. Yalnızca uğrayıp 'Nasılsınız?' der ve onlara ormandan çıkış yolunu sorarım. Keşke hava kararmadan Sekizinci Kareye varabilsem!" Böylece kendi kendine konuşarak dolaşmaya devam etti; keskin bir köşeyi dönünce öyle birden iki şişman küçük adamla karşılaştı ki geri sıçramaktan kendini alamadı; ama bir an sonra kendini topladı; bunların kesinlikle şunlar olduğundan emindi:$kitap$, 1273) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 4, $kitap$IV. Tweedledum ile Tweedledee$kitap$, $kitap$Bir ağacın altında, her biri kolunu ötekinin boynuna dolamış duruyorlardı; Alice hangisinin hangisi olduğunu bir anda anladı, çünkü birinin yakasına 'DUM', ötekininkine 'DEE' işlenmişti. "Herhalde ikisinin de yakasının arkasında 'TWEEDLE' yazıyordur," dedi kendi kendine.

Öyle kıpırdamadan duruyorlardı ki canlı olduklarını büsbütün unuttu; tam her yakanın arkasında 'TWEEDLE' sözcüğünün yazıp yazmadığını görmek için çevrelerinde dolanıyordu ki 'DUM' yazılı olandan gelen bir sesle irkildi.

"Bizim balmumu heykel olduğumuzu düşünüyorsan," dedi, "para ödemelisin, biliyorsun. Balmumu heykeller bedavaya bakılsın diye yapılmadı. Hiç de değil!"

"Tam tersine," diye ekledi 'DEE' yazılı olan, "canlı olduğumuzu düşünüyorsan konuşmalısın."

"Çok özür dilerim, eminim," diyebildi yalnızca Alice; çünkü eski tekerlemenin sözleri bir saatin tıkırtısı gibi kafasında çınlayıp duruyordu ve onları yüksek sesle söylemekten kendini zor alıyordu:

"Tweedledum ile Tweedledee
Dövüşmeye karar verdi;
Çünkü Tweedledum'a göre Tweedledee
Güzel yeni çıngırağını bozmuştu.

Tam o sırada indi kocaman bir karga,
Katran fıçısı gibi kapkara;
Öyle korkuttu ki iki kahramanı,
Kavgalarını unutuverdiler."

"Ne düşündüğünü biliyorum," dedi Tweedledum, "ama öyle değil, hiç de değil."

"Tam tersine," diye sürdürdü Tweedledee, "öyle olsaydı, olabilirdi; öyle olsa, olurdu; ama öyle olmadığından, değildir. Mantık budur."

"Ben düşünüyordum ki," dedi Alice çok kibarca, "bu ormandan çıkmanın en iyi yolu hangisi; hava öyle kararıyor ki. Bana söyler misiniz, lütfen?"

Ama şişman küçük adamlar yalnızca birbirlerine bakıp sırıttılar.

Bir çift koca okul çocuğuna öyle tıpatıp benziyorlardı ki Alice parmağıyla Tweedledum'u gösterip "Birinci Öğrenci!" demekten kendini alamadı.

"Hiç de değil!" diye bağırdı Tweedledum çevikçe ve ağzını bir şaklamayla yeniden kapadı.

"Sıradaki Öğrenci!" dedi Alice, Tweedledee'ye geçerek; gerçi onun yalnızca "Tam tersine!" diye bağıracağından emindi; o da öyle yaptı.

"Yanlış başladın!" diye bağırdı Tweedledum. "Bir ziyarette ilk yapılacak şey 'Nasılsınız?' demek ve el sıkışmaktır!" Burada iki kardeş birbirine sarıldı, sonra onunla el sıkışmak için boşta kalan iki ellerini uzattılar.

Alice ötekinin gönlünü kırmaktan korktuğu için hiçbiriyle önce el sıkışmak istemedi; bu yüzden güçlükten kurtulmanın en iyi yolu olarak iki eli birden tuttu: bir sonraki anda halka olmuş dönerek dans ediyorlardı. Bu (sonradan hatırladığına göre) pek doğal göründü; müzik çaldığını duymaya bile şaşırmadı: altında dans ettikleri ağaçtan geliyor gibiydi ve (çıkarabildiği kadarıyla) dalların keman ve yay gibi birbirine sürtünmesiyle çalınıyordu.

"Ama gerçekten komikti," (dedi Alice sonradan, bütün bunların hikâyesini ablasına anlatırken), "kendimi 'Dut ağacının çevresinde döneriz' şarkısını söylerken bulmak. Ne zaman başladığımı bilmiyorum, ama nedense çok çok uzun zamandır söylüyormuşum gibi hissettim!"

Öteki iki dansçı şişmandı ve çok geçmeden soluk soluğa kaldılar. "Bir dans için dört tur yeter," diye soludu Tweedledum ve başladıkları gibi birden dansı bıraktılar: müzik de aynı anda durdu.

Sonra Alice'in ellerini bıraktılar ve bir dakika ona bakarak durdular: oldukça tuhaf bir sessizlik oldu, çünkü Alice az önce dans ettiği insanlarla nasıl sohbete başlayacağını bilmiyordu. "Şimdi 'Nasılsınız?' demek hiç olmaz," dedi kendi kendine, "nedense o aşamayı geçmiş gibiyiz!"

"Umarım pek yorulmamışsınızdır?" dedi sonunda.

"Hiç de değil. Sorduğun için de çok teşekkür ederiz," dedi Tweedledum.

"Çok minnettarız!" diye ekledi Tweedledee. "Şiir sever misin?"

"Eve-et, epey; bazı şiirleri," dedi Alice kararsızca. "Ormandan hangi yolun çıktığını bana söyler misiniz?"

"Ona ne okuyayım?" dedi Tweedledee, kocaman ciddi gözlerle Tweedledum'a dönüp Alice'in sorusunu fark etmeden.

"'Mors ile Marangoz' en uzunu," diye cevap verdi Tweedledum, kardeşine sevgiyle sarılarak.

Tweedledee hemen başladı:

"Güneş parlıyordu..."

Burada Alice onun sözünü kesmeye cesaret etti. "Eğer çok uzunsa," dedi, olabildiğince kibarca, "lütfen önce bana hangi yolun..."

Tweedledee usulca gülümsedi ve yeniden başladı:

"Güneş parlıyordu denizin üstünde,
Var gücüyle parlıyordu:
Elinden geleni yapıyordu
Dalgaları düz ve parlak etmek için—
Bu da tuhaftı, çünkü
Gecenin tam ortasıydı.

Ay surat asarak parlıyordu,
Çünkü düşünüyordu ki güneşin
Gün bittikten sonra
Orada hiç işi yoktu—
'Çok kaba davranıyor,' dedi,
'Gelip eğlenceyi bozmakla!'

Deniz olabildiğince ıslaktı,
Kumlar olabildiğince kuru.
Bir bulut göremezdiniz, çünkü
Gökte hiç bulut yoktu:
Tepede uçan kuş yoktu—
Uçacak kuş yoktu ki.

Mors ile Marangoz
Hemen yakında yürüyordu;
Hüngür hüngür ağladılar
Bu kadar çok kum görünce:
'Bir temizlense şu kumlar,'
Dediler, 'ne harika olurdu!'

'Yedi kız yedi paspasla
Yarım yıl süpürse,
Sence,' dedi Mors,
'Temizleyebilirler mi?'

'Kuşkuluyum,' dedi Marangoz,
Ve acı bir gözyaşı döktü.

'Ey İstiridyeler, gelin bizimle yürüyün!'
Diye yalvardı Mors.
'Hoş bir yürüyüş, hoş bir sohbet,
Tuzlu kumsal boyunca:
Dörtten fazlasını alamayız,
Her birine bir el uzatmak için.'

En yaşlı İstiridye ona baktı,
Ama tek söz söylemedi:
En yaşlı İstiridye göz kırptı
Ve ağır başını salladı—
İstiridye yatağından ayrılmayı
Seçmediğini anlatmak için.

Ama dört genç İstiridye koştu,
Bu ziyafete hepsi hevesli:
Ceketleri fırçalanmış, yüzleri yıkanmış,
Ayakkabıları temiz ve düzgün—

Bu da tuhaftı, çünkü, bilirsiniz,
Hiç ayakları yoktu.

Dört İstiridye daha izledi onları,
Sonra bir dört daha;
Sonunda sık sık, hızlı hızlı geldiler,
Daha, daha, daha da çok—
Hepsi köpüklü dalgalardan sekerek,
Kıyıya tırmanarak.

Mors ile Marangoz
Bir buçuk kilometre kadar yürüdü,
Sonra bir kayanın üstünde dinlendiler,
Rahatça alçak bir kaya:
Bütün küçük İstiridyeler de durdu
Ve sıraya dizilip beklediler.

'Zamanı geldi,' dedi Mors,
'Pek çok şeyden konuşmanın:
Ayakkabılardan, gemilerden, mühür mumundan,
Lahanalardan ve krallardan—

Denizin neden kaynar sıcak olduğundan,
Domuzların kanadı olup olmadığından.'

'Ama biraz bekleyin,' diye bağırdı İstiridyeler,
'Sohbetimize başlamadan;
Çünkü bazılarımızın nefesi kesildi,
Hem hepimiz şişmanız!'
'Acele yok!' dedi Marangoz.
Bunun için ona çok teşekkür ettiler.

'Bir somun ekmek,' dedi Mors,
'Başlıca ihtiyacımız olan:

Biber ve sirke de ayrıca
Gerçekten pek iyi gider—
Şimdi hazırsanız, sevgili İstiridyeler,
Yemeye başlayabiliriz!'

'Ama bizi değil!' diye bağırdı İstiridyeler,
Biraz morararak.
'Bu kadar iyilikten sonra bu
Çok kötü bir şey olurdu!'
'Gece güzel,' dedi Mors.
'Manzarayı beğendiniz mi?

'Gelmeniz ne büyük incelik!
Hem çok da hoşsunuz!'
Marangoz hiçbir şey demedi, yalnızca
'Bize bir dilim daha kes:
Keşke bu kadar sağır olmasaydın—
İki kere söylemek zorunda kaldım!'

'Utanç verici görünüyor,' dedi Mors,
'Onlara böyle bir oyun oynamak,

Onları bu kadar uzağa getirip
Bu kadar hızlı koşturduktan sonra!'
Marangoz hiçbir şey demedi, yalnızca
'Tereyağı fazla kalın sürülmüş!'

'Sizin için ağlıyorum,' dedi Mors.
'Derinden acıyorum size!'
Hıçkırıklar ve gözyaşlarıyla ayırdı
En iri olanları,
Cep mendilini tutarak
Yaşlar akan gözlerinin önünde.

'Ey İstiridyeler,' dedi Marangoz,
'Hoş bir gezinti yaptınız!
Şimdi eve koşalım mı yeniden?'
Ama gelen bir cevap olmadı—
Bu da pek tuhaf sayılmazdı, çünkü
Hepsini birer birer yemişlerdi."

"Ben en çok Mors'u sevdim," dedi Alice, "çünkü görüyorsunuz, zavallı istiridyeler için biraz üzüldü."

"Ama Marangoz'dan daha çok yedi," dedi Tweedledee. "Görüyorsun, mendilini önünde tuttu, Marangoz kaç tane aldığını sayamasın diye: tam tersine."

"Bu alçaklıktı!" dedi Alice öfkeyle. "O zaman en çok Marangoz'u severim; eğer Mors kadar çok yemediyse."

"Ama o da alabildiği kadar yedi," dedi Tweedledum.

Bu tam bir bilmeceydi. Bir duraklamadan sonra Alice başladı: "Eh! İkisi de çok hoş olmayan karakterlerdi..."

Burada, yakınlarındaki ormanda büyük bir buhar makinesinin püfürtüsüne benzeyen bir ses duyunca biraz telaşla durdu; gerçi bunun daha çok vahşi bir hayvan olmasından korkuyordu. "Buralarda aslan ya da kaplan var mı?" diye sordu çekinerek.

"O yalnızca Kırmızı Kral'ın horlaması," dedi Tweedledee.

"Gel de bir bak ona!" diye bağırdı kardeşler ve her biri Alice'in bir elini tutup onu Kral'ın uyuduğu yere götürdü.

"Ne hoş bir manzara, değil mi?" dedi Tweedledum.

Alice dürüstçe öyle olduğunu söyleyemezdi. Kral'ın başında püsküllü, uzun, kırmızı bir gece takkesi vardı; büzülmüş, dağınık bir yığın gibi yatıyor ve yüksek sesle horluyordu; Tweedledum'un dediği gibi, "kafası kopacak gibi horluyordu!"

"Korkarım ıslak çimenlerin üstünde yatmaktan üşütecek," dedi Alice; çok düşünceli bir küçük kızdı.

"Şimdi rüya görüyor," dedi Tweedledee, "sence ne hakkında rüya görüyor?"

Alice, "Bunu kimse tahmin edemez," dedi.

"E, senin hakkında tabii!" diye haykırdı Tweedledee, zafer kazanmış gibi el çırparak. "Senin rüyanı görmeyi bıraksa, sence nerede olurdun?"

"Elbette şimdi olduğum yerde," dedi Alice.

"Sen değil!" diye karşılık verdi Tweedledee küçümseyerek. "Hiçbir yerde olmazdın. Sen onun rüyasındaki bir şeyden başka bir şey değilsin ki!"

"Şu Kral uyanacak olsa," diye ekledi Tweedledum, "sen de söner giderdin, pat diye, tıpkı bir mum gibi!"

"Sönmezdim!" diye haykırdı Alice öfkeyle. "Hem ben onun rüyasındaki bir şeysem, siz nesiniz, onu bilmek isterdim?"

"Aynen," dedi Tweedledum.

"Aynen, aynen!" diye bağırdı Tweedledee.

Bunu öyle yüksek sesle bağırdı ki Alice, "Şşşt! Bu kadar gürültü yaparsan onu uyandıracaksın, korkarım," demekten kendini alamadı.

"Eh, onu uyandırmaktan söz etmenin hiç faydası yok," dedi Tweedledum, "sen onun rüyasındaki şeylerden yalnızca biriyken. Gerçek olmadığını pekâlâ biliyorsun."

"Ben gerçeğim!" dedi Alice ve ağlamaya başladı.

"Ağlayarak kendini zerre kadar daha gerçek yapamazsın," dedi Tweedledee, "ağlayacak bir şey yok."

"Gerçek olmasaydım," dedi Alice, gözyaşları arasında yarı gülerek, çünkü hepsi öyle gülünç görünüyordu ki, "ağlayamazdım."

"Umarım bunların gerçek gözyaşı olduğunu sanmıyorsundur?" diye araya girdi Tweedledum büyük bir küçümsemeyle.

"Saçmaladıklarını biliyorum," diye düşündü Alice kendi kendine, "buna ağlamak da aptallık." Böylece gözyaşlarını sildi ve olabildiğince neşeli devam etti: "Neyse, ormandan çıksam iyi olacak, çünkü gerçekten hava çok kararıyor. Sizce yağmur yağacak mı?"

Tweedledum kendisinin ve kardeşinin üstüne kocaman bir şemsiye açtı ve şemsiyenin içine doğru baktı.

"Hayır, sanmıyorum," dedi, "en azından burada, altında yağmaz. Hiç de değil."

"Ama dışarıda yağabilir mi?"

"Yağabilir, eğer isterse," dedi Tweedledee, "bizim bir itirazımız yok. Tam tersine."

"Bencil şeyler!" diye düşündü Alice ve tam "İyi geceler" deyip onları bırakacaktı ki Tweedledum şemsiyenin altından fırladı ve onu bileğinden yakaladı.

"Şunu görüyor musun?" dedi, öfkeden boğulan bir sesle; gözleri bir anda kocaman ve sapsarı oldu; titreyen bir parmakla ağacın altında yatan küçük beyaz bir şeyi gösteriyordu.

"Yalnızca bir çıngırak," dedi Alice, küçük beyaz şeyi dikkatle inceledikten sonra. "Çıngıraklı yılan değil, biliyorsun," diye ekledi aceleyle, onun korktuğunu düşünerek, "yalnızca eski bir çıngırak; epey eski ve kırık."

"Öyle olduğunu biliyordum!" diye bağırdı Tweedledum, çılgınca tepinmeye ve saçlarını yolmaya başlayarak. "Bozulmuş, elbette!" Burada Tweedledee'ye baktı; o da hemen yere oturdu ve şemsiyenin altına saklanmaya çalıştı.

Alice elini onun koluna koydu ve yatıştırıcı bir sesle şöyle dedi: "Eski bir çıngırak için bu kadar kızmana gerek yok."

"Ama eski değil ki!" diye bağırdı Tweedledum, her zamankinden büyük bir öfkeyle. "Yeni, diyorum sana; dün aldım; güzel yeni ÇINGIRAĞIM!" ve sesi tam bir çığlığa dönüştü.

Bütün bu süre boyunca Tweedledee şemsiyeyi, kendisi içindeyken, katlamak için elinden geleni yapıyordu: bu öyle olağanüstü bir şeydi ki Alice'in dikkatini öfkeli kardeşten büsbütün uzaklaştırdı. Ama tam başaramadı ve iş, şemsiyeye sarılmış halde, yalnızca başı dışarıda, yuvarlanmasıyla sona erdi; orada yattı, ağzını ve iri gözlerini açıp kapayarak; "her şeyden çok bir balığa benziyordu," diye düşündü Alice.

"Elbette dövüşmeye razısın?" dedi Tweedledum daha sakin bir sesle.

"Herhalde," diye cevap verdi öteki somurtarak, şemsiyenin içinden sürünerek çıkarken, "yalnızca giyinmemize o yardım etmeli, biliyorsun."

Böylece iki kardeş el ele ormana gitti ve bir dakika içinde kolları minderler, battaniyeler, ocak halıları, masa örtüleri, yemek kapakları ve kömür kovaları gibi şeylerle dolu olarak döndüler. "Umarım iğnelemekte ve ip bağlamakta ustasındır?" dedi Tweedledum. "Bunların her biri, şöyle ya da böyle, giyilmeli."

Alice sonradan hayatı boyunca bir şey için bu kadar telaş yapıldığını hiç görmediğini söyledi: o ikisinin nasıl koşuşturduğunu, ne kadar çok şey giydiklerini, ip bağlatıp düğme ilikletmekle ona ne kadar zahmet verdiklerini... "Gerçekten, hazır olduklarında her şeyden çok eski giysi bohçalarına benzeyecekler!" dedi kendi kendine, Tweedledee'nin boynuna bir minder yerleştirirken; "başı kesilmesin diye," demişti o.

"Biliyorsun," diye ekledi çok ciddi bir sesle, "bir savaşta insanın başına gelebilecek en ciddi şeylerden biridir bu: başının kesilmesi."

Alice yüksek sesle güldü; ama onun gönlünü kırmaktan korkarak bunu bir öksürüğe çevirmeyi başardı.

"Çok mu solgun görünüyorum?" dedi Tweedledum, miğferini bağlatmak için yanına gelerek. (Ona miğfer diyordu, gerçi kesinlikle daha çok bir tencereye benziyordu.)

"Şey... evet... biraz," diye cevap verdi Alice nazikçe.

"Genellikle çok cesurumdur," diye devam etti alçak bir sesle, "yalnızca bugün başım ağrıyor."

"Benim de dişim ağrıyor!" dedi bu sözü duymuş olan Tweedledee. "Ben senden çok daha kötüyüm!"

"O zaman bugün dövüşmeseniz iyi olur," dedi Alice, bunu barış yapmak için iyi bir fırsat sayarak.

"Biraz dövüşmeliyiz, ama uzun sürdürmek istemiyorum," dedi Tweedledum. "Saat kaç şimdi?"

Tweedledee saatine baktı ve "Dört buçuk," dedi.

"Altıya kadar dövüşelim, sonra akşam yemeği yiyelim," dedi Tweedledum.

"Peki," dedi öteki, epey üzgün bir sesle, "o da bizi seyredebilir; yalnızca çok yaklaşmasan iyi olur," diye ekledi, "gerçekten heyecanlandığımda genellikle görebildiğim her şeye vururum."

"Ben de erişebildiğim her şeye vururum," diye bağırdı Tweedledum, "görebilsem de göremesem de!"

Alice güldü. "O zaman ağaçlara epey sık vuruyorsunuzdur herhalde," dedi.

Tweedledum hoşnut bir gülümsemeyle çevresine baktı. "Bitirdiğimizde," dedi, "çok uzaklara kadar ayakta tek bir ağaç kalacağını sanmıyorum!"

"Hem de hepsi bir çıngırak için!" dedi Alice, böyle önemsiz bir şey için dövüştüklerinden onları biraz utandırmayı hâlâ umarak.

"Yeni olmasaydı," dedi Tweedledum, "bu kadar aldırmazdım."

"Keşke o kocaman karga gelse!" diye düşündü Alice.

"Yalnızca bir kılıç var, biliyorsun," dedi Tweedledum kardeşine, "ama sen şemsiyeyi alabilirsin; o da en az onun kadar keskin. Yalnızca çabuk başlamalıyız. Hava olabildiğince kararıyor."

"Hatta daha da," dedi Tweedledee.

Hava öyle birden kararıyordu ki Alice bir fırtınanın yaklaşıyor olması gerektiğini düşündü. "Ne kalın, kara bir bulut bu!" dedi. "Hem ne hızlı geliyor! Aa, inanıyorum ki kanatları var!"

"Karga bu!" diye bağırdı Tweedledum tiz, korku dolu bir sesle; iki kardeş de tabanları yağlayıp bir anda gözden kayboldu.

Alice ormanın biraz içine koştu ve büyük bir ağacın altında durdu. "Burada bana asla erişemez," diye düşündü, "ağaçların arasına sıkışamayacak kadar büyük. Ama keşke kanatlarını böyle çırpmasa; ormanda tam bir kasırga koparıyor... işte birinin şalı uçup gidiyor!"$kitap$, 1343) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 5, $kitap$V. Yün ve Su$kitap$, $kitap$Bunu söylerken şalı yakaladı ve sahibini görmek için çevresine bakındı: bir an sonra Beyaz Kraliçe, iki kolunu da sanki uçuyormuş gibi iki yana açmış, ormanın içinden çılgınca koşarak geldi; Alice de çok kibarca şalla onu karşılamaya gitti.

"Tam yolunuzun üstünde olduğuma çok sevindim," dedi Alice, şalını yeniden giymesine yardım ederken.

Beyaz Kraliçe ona yalnızca çaresiz, korkmuş bir halde baktı ve kendi kendine fısıltıyla "Tereyağlı ekmek, tereyağlı ekmek" gibi gelen bir şeyi tekrarlayıp durdu; Alice de eğer bir sohbet olacaksa onu kendisinin yürütmesi gerektiğini hissetti. Bu yüzden epey çekinerek başladı: "Beyaz Kraliçe'nin huzurunda mıyım?"

"Eh, evet, buna hazır olmak dersen," dedi Kraliçe. "Ama bu benim anladığım hazır olmak hiç değil."

Alice sohbetin daha en başında tartışmaya girmenin hiç olmayacağını düşündü, bu yüzden gülümseyip şöyle dedi: "Majesteleri yalnızca nasıl başlamam gerektiğini söylerse, elimden geldiğince öyle yaparım."

"Ama ben bunun hiç yapılmasını istemiyorum ki!" diye inledi zavallı Kraliçe. "Son iki saattir hazırlanıp duruyorum."

Alice'e göre, onu giydirmesi için başka birini bulsaydı çok daha iyi olurdu, o kadar korkunç dağınıktı ki. "Her şey yamuk," diye düşündü Alice kendi kendine, "her yanı da iğne dolu! Şalınızı düzeltebilir miyim?" diye ekledi yüksek sesle.

"Neyi var bilmiyorum!" dedi Kraliçe hüzünlü bir sesle. "Bence huysuzlanıyor. Şuraya iğneledim, buraya iğneledim, ama bir türlü memnun edemiyorum!"

"Hepsini bir yana iğnelerseniz düz duramaz ki," dedi Alice, şalı onun için usulca düzeltirken, "hem, aman Tanrım, saçlarınız ne halde!"

"Fırça içine dolandı!" dedi Kraliçe iç çekerek. "Tarağı da dün kaybettim."

Alice fırçayı dikkatle kurtardı ve saçları düzene sokmak için elinden geleni yaptı. "İşte, şimdi epey daha iyi görünüyorsunuz!" dedi, iğnelerin çoğunun yerini değiştirdikten sonra. "Ama gerçekten bir hizmetçiniz olmalı!"

"Seni seve seve alırım, eminim!" dedi Kraliçe. "Haftada iki kuruş, bir de gün aşırı reçel."

Alice gülmekten kendini alamadı ve şöyle dedi: "Beni işe almanızı istemiyorum; hem reçeli de pek sevmem."

"Çok güzel bir reçeldir," dedi Kraliçe.

"Eh, her halükârda bugün hiç istemiyorum."

"İsteseydin de alamazdın," dedi Kraliçe. "Kural şudur: yarın reçel, dün reçel, ama asla bugün reçel yok."

"Bir gün 'bugün reçel'e gelinmesi gerek," diye itiraz etti Alice.

"Hayır, gelinemez," dedi Kraliçe. "Gün aşırı reçel: bugün aşırı bir gün değil, biliyorsun."

"Sizi anlamıyorum," dedi Alice. "Korkunç kafa karıştırıcı!"

"Geriye doğru yaşamanın etkisi budur," dedi Kraliçe nazikçe, "ilk başta hep insanın başını biraz döndürür..."

"Geriye doğru yaşamak mı!" diye tekrarladı Alice büyük bir şaşkınlıkla. "Hiç böyle bir şey duymadım!"

"...ama bunun büyük bir yararı var: insanın belleği iki yönde de çalışır."

"Benimki yalnızca bir yönde çalışıyor, eminim," dedi Alice. "Şeyleri olmadan önce hatırlayamıyorum."

"Yalnızca geriye doğru çalışan bellek pek zavallı bir bellektir," dedi Kraliçe.

"En iyi ne tür şeyleri hatırlarsınız?" diye sormaya cesaret etti Alice.

"Ah, gelecek haftadan sonraki hafta olan şeyleri," diye cevap verdi Kraliçe kayıtsız bir sesle. "Örneğin şimdi," diye devam etti, konuşurken parmağına kocaman bir yara bandı yapıştırarak, "Kral'ın Ulağı var. Şu an hapiste, cezasını çekiyor; yargılanması daha gelecek çarşambaya kadar başlamıyor bile; suç da elbette en sona kalıyor."

"Ya suçu hiç işlemezse?" dedi Alice.

"Bu daha da iyi olurdu, değil mi?" dedi Kraliçe, yara bandını bir parça kurdeleyle parmağına sararken.

Alice bunun inkâr edilemeyeceğini hissetti. "Elbette daha iyi olurdu," dedi, "ama cezalandırılmış olması daha iyi olmazdı."

"Orada her halükârda yanılıyorsun," dedi Kraliçe. "Sen hiç cezalandırıldın mı?"

"Yalnızca kabahatlerim için," dedi Alice.

"Ve bu senin için daha iyi oldu, biliyorum!" dedi Kraliçe zafer kazanmış gibi.

"Evet, ama ben cezalandırıldığım şeyleri yapmıştım," dedi Alice, "bütün fark da orada."

"Ama onları yapmamış olsaydın," dedi Kraliçe, "bu daha da iyi olurdu; daha iyi, daha iyi, daha da iyi!" Sesi her "daha iyi"de biraz daha yükseldi, sonunda tam bir ciyaklamaya vardı.

Alice tam "Bir yerde bir yanlışlık var..." demeye başlıyordu ki Kraliçe öyle yüksek sesle çığlık atmaya başladı ki cümlesini yarım bırakmak zorunda kaldı. "Ah, ah, ah!" diye bağırdı Kraliçe, elini sanki elinden kurtulmak istermiş gibi sallayarak. "Parmağım kanıyor! Ah, ah, ah, ah!"

Çığlıkları bir buhar makinesinin düdüğüne öyle tıpatıp benziyordu ki Alice iki eliyle kulaklarını kapamak zorunda kaldı.

"Ne oldu?" dedi, sesini duyurma fırsatı bulur bulmaz. "Parmağınıza bir şey mi battı?"

"Daha batmadı," dedi Kraliçe, "ama birazdan batacak... ah, ah, ah!"

"Ne zaman olmasını bekliyorsunuz?" diye sordu Alice, gülmeye pek hevesli olduğunu hissederek.

"Şalımı yeniden iğnelediğimde," diye inledi zavallı Kraliçe, "broş hemen açılacak. Ah, ah!" Bu sözleri söylerken broş birden açıldı; Kraliçe çılgınca ona sarıldı ve yeniden iliştirmeye çalıştı.

"Dikkat edin!" diye bağırdı Alice. "Büsbütün yamuk tutuyorsunuz!" Ve broşa uzandı; ama artık çok geçti: iğne kaymış ve Kraliçe'nin parmağına batmıştı.

"Kanamanın sebebi bu işte, görüyorsun," dedi Alice'e gülümseyerek. "Artık burada işlerin nasıl olduğunu anlıyorsun."

"Ama neden şimdi çığlık atmıyorsunuz?" diye sordu Alice, ellerini yeniden kulaklarına kapamaya hazır tutarak.

"E, bütün çığlıkları zaten attım," dedi Kraliçe. "Hepsini baştan bir daha yaşamanın ne faydası olur?"

Bu arada hava aydınlanıyordu. "Karga uçup gitmiş olmalı, sanırım," dedi Alice, "gittiğine öyle sevindim ki. Gecenin bastırdığını sanmıştım."

"Keşke ben de sevinmeyi becerebilsem!" dedi Kraliçe. "Yalnızca kuralı hiç hatırlayamıyorum. Sen bu ormanda yaşayıp ne zaman istersen sevinerek çok mutlu olmalısın!"

"Yalnızca burası öyle yalnız ki!" dedi Alice hüzünlü bir sesle; yalnızlığını düşününce yanaklarından iki iri gözyaşı yuvarlandı.

"Ah, öyle yapma!" diye bağırdı zavallı Kraliçe, çaresizlik içinde ellerini ovuşturarak. "Ne kadar büyük bir kız olduğunu düşün. Bugün ne kadar uzun bir yoldan geldiğini düşün. Saatin kaç olduğunu düşün. Herhangi bir şey düşün, yeter ki ağlama!"

Alice gözyaşlarının ortasında bile buna gülmekten kendini alamadı. "Bir şeyler düşünerek ağlamaktan kendinizi tutabiliyor musunuz?" diye sordu.

"Bu iş böyle yapılır," dedi Kraliçe büyük bir kararlılıkla, "kimse aynı anda iki şey yapamaz, biliyorsun. Başlangıç olarak yaşını düşünelim: kaç yaşındasın?"

"Tam tamına yedi buçuk yaşındayım."

"'Tamı tamına' demene gerek yok," dedi Kraliçe, "ona öyle de inanabilirim. Şimdi ben sana inanacak bir şey vereyim. Ben tam yüz bir yaşında, beş aylık ve bir günlüğüm."

"Buna inanamam!" dedi Alice.

"İnanamaz mısın?" dedi Kraliçe acıyan bir sesle. "Bir daha dene: derin bir nefes al ve gözlerini kapa."

Alice güldü. "Denemenin faydası yok," dedi, "insan olanaksız şeylere inanamaz."

"Herhalde pek alıştırma yapmadın," dedi Kraliçe. "Ben senin yaşındayken bunu her gün yarım saat yapardım. Hatta bazen kahvaltıdan önce altı tane olanaksız şeye inandığım olurdu. İşte şal yine gidiyor!"

Kraliçe konuşurken broş açılmıştı ve ani bir rüzgâr Kraliçe'nin şalını küçük bir derenin öbür yanına uçurdu. Kraliçe yeniden kollarını açtı ve uçarcasına peşinden gitti; bu sefer kendi başına yakalamayı başardı. "Yakaladım!" diye bağırdı zafer dolu bir sesle. "Şimdi onu bir daha, tek başıma, nasıl iğnelediğimi göreceksin!"

"O zaman umarım parmağınız şimdi daha iyidir?" dedi Alice çok kibarca, Kraliçe'nin ardından küçük dereyi geçerken.

* * *

"Ah, çok daha iyi!" diye bağırdı Kraliçe, devam ettikçe sesi bir ciyaklamaya dönüşerek. "Çok daha iyi-i! İyi-i! İyi-i-i-i! Me-e-ee!" Son sözcük öyle uzun bir melemeyle bitti ki tıpkı bir koyuna benziyordu; Alice yerinden sıçradı.

Kraliçe'ye baktı; sanki birden yünlere bürünmüş gibiydi. Alice gözlerini ovuşturdu ve yeniden baktı. Ne olduğunu hiç çıkaramadı. Bir dükkânda mıydı? Hem tezgâhın öbür yanında oturan gerçekten... gerçekten bir koyun muydu? Ne kadar ovuştursa da bundan fazlasını çıkaramadı: küçük, karanlık bir dükkândaydı, dirseklerini tezgâha dayamıştı; karşısında da bir koltukta oturmuş örgü ören yaşlı bir Koyun vardı; arada bir örgüyü bırakıp kocaman bir gözlüğün ardından ona bakıyordu.

"Ne almak istiyorsun?" dedi Koyun sonunda, bir an örgüsünden başını kaldırarak.

"Henüz tam bilmiyorum," dedi Alice çok yumuşak bir sesle. "İzin verirseniz önce çevreme şöyle bir bakmak isterim."

"İstersen önüne ve iki yanına bakabilirsin," dedi Koyun, "ama çevrene bakamazsın; ensende de gözlerin yoksa."

Ama işte Alice'in ensesinde gözleri yoktu: bu yüzden dönerek, önüne gelen rafları seyretmekle yetindi.

Dükkân her türlü tuhaf şeyle dolu görünüyordu; ama hepsinin en garip yanı, üstünde tam olarak ne olduğunu anlamak için hangi rafa dikkatle baksa o rafın hep bomboş olmasıydı; oysa çevresindeki öteki raflar alabildikleri kadar tıka basa doluydu.

"Burada şeyler ne çok akıp duruyor!" dedi sonunda yakınan bir sesle, bazen bir bebeğe, bazen bir dikiş kutusuna benzeyen ve hep baktığı rafın bir üstündeki rafta duran büyük, parlak bir şeyi bir dakika kadar boşuna kovaladıktan sonra. "Hem bu hepsinin en sinir bozucusu; ama bak ne yapacağım..." diye ekledi, aklına birden bir fikir gelince, "onu ta en üst rafa kadar izleyeceğim. Tavandan geçmek onu şaşırtacaktır herhalde!"

Ama bu plan bile işe yaramadı: 'şey' sanki buna pek alışıkmış gibi olabildiğince sessizce tavandan geçip gitti.

"Sen bir çocuk musun, yoksa bir topaç mı?" dedi Koyun, bir çift şiş daha alırken. "Öyle dönüp durursan birazdan başımı döndüreceksin." Şimdi bir seferde on dört çift şişle örüyordu; Alice de büyük bir şaşkınlıkla ona bakmaktan kendini alamadı.

"Bu kadar çok şişle nasıl örebiliyor?" diye düşündü şaşkın çocuk kendi kendine. "Her dakika biraz daha kirpiye benziyor!"

"Kürek çekebilir misin?" diye sordu Koyun, konuşurken ona bir çift örgü şişi uzatarak.

"Evet, biraz; ama karada değil, hem şişlerle de değil..." diye söylemeye başlıyordu Alice ki şişler birden elinde küreklere dönüştü ve kıyılar arasında süzülen küçük bir kayıkta olduklarını gördü: elinden geleni yapmaktan başka çare yoktu.

"Tüyle!" diye bağırdı Koyun, bir çift şiş daha alarak.

Bu cevap gerektiren bir söz gibi gelmedi, bu yüzden Alice hiçbir şey demedi, ama çekmeye devam etti. Suyun çok tuhaf bir hali vardı, diye düşündü, çünkü kürekler arada bir suya saplanıp kalıyor ve oradan zor çıkıyordu.

"Tüyle! Tüyle!" diye bağırdı Koyun yine, daha çok şiş alarak. "Birazdan bir yengeç yakalayacaksın."

"Sevimli küçük bir yengeç!" diye düşündü Alice. "Bu hoşuma giderdi."

"'Tüyle' dediğimi duymadın mı?" diye bağırdı Koyun öfkeyle, koca bir demet şiş alarak.

"Elbette duydum," dedi Alice, "çok sık söylediniz, hem de çok yüksek sesle. Lütfen, yengeçler nerede?"

"Suyun içinde elbette!" dedi Koyun, elleri dolu olduğu için şişlerin bazılarını saçına sokarak. "Tüyle, diyorum!"

"Neden durmadan 'Tüyle' diyorsunuz?" diye sordu Alice sonunda, epey canı sıkılarak. "Ben kuş değilim!"

"Öylesin," dedi Koyun, "küçük bir kazsın."

Bu Alice'i biraz gücendirdi; bu yüzden bir iki dakika hiç konuşulmadı; kayık usulca süzülmeye devam etti; bazen yosun yataklarının arasından (bunlar kürekleri her zamankinden de beter suya saplıyordu), bazen ağaçların altından; ama hep aynı yüksek nehir kıyıları başlarının üstünde kaşlarını çatıyordu.

"Ah, lütfen! Şurada kokulu sazlar var!" diye bağırdı Alice, birden sevince kapılarak. "Gerçekten var, hem de ne güzeller!"

"Onlar için bana 'lütfen' demene gerek yok," dedi Koyun, örgüsünden başını kaldırmadan, "onları oraya ben koymadım, ben de almayacağım."

"Hayır, ama demek istediğim... lütfen, durup biraz toplayabilir miyiz?" diye yalvardı Alice. "Kayığı bir dakika durdurmakta sakınca görmezseniz."

"Onu nasıl durdurayım?" dedi Koyun. "Kürek çekmeyi bırakırsan kendiliğinden durur."

Böylece kayık dalgalanan sazların arasına usulca süzülene kadar akıntıyla istediği gibi sürüklenmeye bırakıldı. Sonra küçük kollar dikkatle sıvandı ve sazları koparmadan önce epey aşağıdan tutabilmek için küçük kollar dirseklere kadar suya daldırıldı; bir süre Alice, karışık saçlarının uçları suya değerek kayığın kenarından eğilmiş, parlak, hevesli gözlerle o sevimli kokulu sazlardan demet demet koparırken Koyunu ve örgüyü büsbütün unuttu.

"Umarım kayık devrilmez!" dedi kendi kendine. "Ah, ne güzel bir tane! Ama tam erişemedim." Kayık süzülüp geçerken bir sürü güzel saz toplamayı başarsa da her zaman erişemediği daha güzel bir tane olması gerçekten de biraz sinir bozucu görünüyordu ("neredeyse bilerek oluyormuş gibi," diye düşündü).

"En güzelleri hep daha uzakta!" dedi sonunda, sazların öyle uzakta büyümekteki inatlarına iç çekerek; yanakları kızarmış, saçları ve elleri damlayarak yerine geri tırmandı ve yeni bulduğu hazinelerini düzenlemeye başladı.

Sazların, kopardığı andan itibaren solmaya, bütün kokularını ve güzelliklerini yitirmeye başlamış olmaları o an onun ne umurundaydı? Gerçek kokulu sazlar bile, biliyorsunuz, çok kısa süre dayanır; bunlar ise düş sazları olduklarından, ayaklarının dibinde yığınlar halinde yatarken neredeyse kar gibi eriyip gidiyordu; ama Alice bunu pek fark etmedi, düşünecek o kadar başka tuhaf şey vardı ki.

Pek fazla ilerlememişlerdi ki küreklerden birinin palası suya saplandı ve bir daha çıkmadı (Alice sonradan böyle anlattı); bunun sonucu da kürek sapının onu çenesinin altından yakalaması oldu; zavallı Alice'in bir dizi küçük 'Ah, ah, ah!' çığlığına rağmen kürek onu oturduğu yerden dosdoğru süpürüp saz yığınının içine düşürdü.

Ama hiç incinmedi ve çok geçmeden yeniden kalktı: Koyun bütün bu süre boyunca sanki hiçbir şey olmamış gibi örgüsüne devam etti. "Güzel bir yengeç yakaladın!" dedi, Alice kendini hâlâ kayıkta bulduğu için çok rahatlamış halde yerine dönerken.

"Öyle mi? Görmedim," dedi Alice, kayığın kenarından karanlık suya dikkatle göz atarak. "Keşke bırakmasaydı; eve götürmek için küçük bir yengeç öyle isterdim ki!" Ama Koyun yalnızca küçümseyerek güldü ve örgüsüne devam etti.

"Burada çok yengeç var mı?" dedi Alice.

"Yengeçler de var, her türlü şey de," dedi Koyun, "seçenek bol, yalnızca kararını ver. Şimdi, ne almak istiyorsun?"

"Almak mı!" diye yankıladı Alice, yarı şaşkın yarı korkmuş bir sesle; çünkü kürekler, kayık ve nehir bir anda yok olmuş, o da yeniden küçük, karanlık dükkâna dönmüştü.

"Bir yumurta almak isterim, lütfen," dedi çekinerek. "Kaça satıyorsunuz?"

"Bir tanesi beş buçuk kuruş, ikisi iki kuruş," diye cevap verdi Koyun.

"Yani iki tane bir taneden ucuz mu?" dedi Alice şaşkın bir sesle, para çantasını çıkararak.

"Yalnız iki tane alırsan ikisini de yemek zorundasın," dedi Koyun.

"O zaman bir tane alayım, lütfen," dedi Alice, parayı tezgâhın üstüne koyarken. Çünkü kendi kendine şöyle düşünmüştü: "Hiç de güzel olmayabilirler, biliyorsun."

Koyun parayı aldı ve bir kutuya koydu; sonra şöyle dedi: "Ben hiçbir şeyi insanların eline vermem; bu hiç olmaz; onu kendin almalısın." Bunu söyleyerek dükkânın öbür ucuna gitti ve yumurtayı bir rafın üstüne dik koydu.

"Acaba neden olmazmış?" diye düşündü Alice, masalar ve sandalyeler arasında el yordamıyla yolunu bulurken, çünkü dükkân sonlara doğru çok karanlıktı. "Yumurtaya doğru yürüdükçe o daha da uzaklaşıyor gibi. Dur bakayım, bu bir sandalye mi? Aa, vallahi dalları var! Burada ağaç yetişmesi ne tuhaf! Hem işte gerçekten küçük bir dere! Eh, bu gördüğüm en tuhaf dükkân!"

* * *

Böylece her adımda daha çok şaşırarak devam etti, çünkü yanına vardığı anda her şey bir ağaca dönüşüyordu; yumurtanın da aynısını yapmasını büsbütün bekliyordu.$kitap$, 1352) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 6, $kitap$VI. Humpty Dumpty$kitap$, $kitap$Ama yumurta yalnızca gittikçe büyüdü, gittikçe insana benzedi: birkaç adım yaklaşınca gözleri, burnu ve ağzı olduğunu gördü; iyice yanına varınca da bunun HUMPTY DUMPTY'nin ta kendisi olduğunu açıkça gördü. "Başka biri olamaz!" dedi kendi kendine. "Adı yüzünün her yerine yazılmış gibi bundan eminim."

O kocaman yüze adı rahatça yüz kere yazılabilirdi. Humpty Dumpty yüksek bir duvarın tepesinde bağdaş kurmuş oturuyordu; duvar öyle dardı ki Alice dengesini nasıl koruyabildiğine büsbütün şaştı; gözleri de kıpırdamadan ters yöne dikili olduğundan ve ona en ufak bir ilgi göstermediğinden, Alice onun sonuçta doldurulmuş bir kukla olması gerektiğini düşündü.

"Hem nasıl da tıpatıp bir yumurtaya benziyor!" dedi yüksek sesle, onu yakalamaya hazır elleriyle dururken, çünkü her an düşmesini bekliyordu.

"Çok sinir bozucu," dedi Humpty Dumpty uzun bir sessizlikten sonra, konuşurken Alice'ten başka yöne bakarak, "insana yumurta denmesi; çok!"

"Yumurtaya benzediğinizi söyledim, efendim," diye açıkladı Alice nazikçe. "Hem bazı yumurtalar çok güzeldir, biliyorsunuz," diye ekledi, sözünü bir tür iltifata çevirmeyi umarak.

"Bazı insanların," dedi Humpty Dumpty, her zamanki gibi ondan başka yöne bakarak, "bir bebekten fazla aklı yoktur!"

Alice buna ne diyeceğini bilemedi: bunun hiç sohbete benzemediğini düşündü, çünkü ona hiçbir şey söylemiyordu; aslında son sözü belli ki bir ağaca yönelikti; bu yüzden durup kendi kendine usulca tekrarladı:

"Humpty Dumpty bir duvara oturdu:
Humpty Dumpty bir düştü, pir düştü.
Kral'ın bütün atları, Kral'ın bütün adamları
Humpty Dumpty'yi bir daha yerine koyamadılar."

"Son dize şiir için çok uzun," diye ekledi, Humpty Dumpty'nin onu duyacağını unutarak, neredeyse yüksek sesle.

"Orada durup kendi kendine öyle gevezelik etme," dedi Humpty Dumpty, ilk kez ona bakarak, "bana adını ve ne işin olduğunu söyle."

"Adım Alice, ama..."

"Epey aptalca bir ad!" diye araya girdi Humpty Dumpty sabırsızca. "Ne anlama geliyor?"

"Bir adın bir anlamı olmak zorunda mı?" diye sordu Alice kuşkuyla.

"Elbette olmak zorunda," dedi Humpty Dumpty kısa bir kahkahayla, "benim adım benim biçimim demek; hem de güzel, yakışıklı bir biçim. Seninki gibi bir adla neredeyse herhangi bir biçimde olabilirsin."

"Neden burada tek başınıza oturuyorsunuz?" dedi Alice, bir tartışma başlatmak istemeyerek.

"E, çünkü yanımda kimse yok!" diye bağırdı Humpty Dumpty. "Bunun cevabını bilmediğimi mi sandın? Başka bir tane sor."

"Yerde daha güvende olacağınızı düşünmüyor musunuz?" diye devam etti Alice; yeni bir bilmece sormak niyetiyle değil, yalnızca bu tuhaf yaratık için duyduğu iyi yürekli kaygıyla. "Şu duvar öyle dar ki!"

"Ne müthiş kolay bilmeceler soruyorsun!" diye homurdandı Humpty Dumpty. "Elbette öyle düşünmüyorum! E, bir gün düşecek olsam... ki buna hiç ihtimal yok... ama düşsem..." Burada dudaklarını büzdü ve öyle ciddi, öyle görkemli göründü ki Alice gülmekten kendini zor tuttu. "Düşsem," diye devam etti, "Kral bana söz verdi... ah, istersen benzin atabilir! Bunu söyleyeceğimi düşünmemiştin, değil mi? Kral bana söz verdi, hem de kendi ağzıyla... şeye... şeye..."

"Bütün atlarını ve bütün adamlarını göndermeye," diye araya girdi Alice, pek akıllıca olmayarak.

"Vallahi bu çok kötü!" diye bağırdı Humpty Dumpty, birden öfkeye kapılarak. "Sen kapıları dinliyormuşsun, ağaçların arkasından, bacalardan aşağı... yoksa bunu bilemezdin!"

"Hiç de dinlemedim!" dedi Alice çok yumuşak bir sesle. "Bir kitapta yazıyor."

"Ah, peki! Kitaplara öyle şeyler yazabilirler," dedi Humpty Dumpty daha sakin bir sesle. "İşte İngiltere Tarihi dediğin şey budur, evet. Şimdi bana iyice bak! Ben bir Kral'la konuşmuş biriyim, evet ben: belki bir daha böylesini hiç görmezsin; gurursuz olduğumu göstermek için de benimle el sıkışabilirsin!" Ve öne eğilirken (bunu yaparken neredeyse duvardan düşüyordu) neredeyse kulaktan kulağa sırıttı ve Alice'e elini uzattı. Alice elini tutarken onu biraz kaygıyla seyretti. "Biraz daha gülümsese ağzının uçları arkada buluşabilir," diye düşündü, "o zaman da başına ne olur bilmiyorum! Korkarım kopar!"

"Evet, bütün atları ve bütün adamları," diye devam etti Humpty Dumpty. "Beni bir dakikada yerden kaldırırlardı, kaldırırlardı! Ama bu sohbet biraz fazla hızlı gidiyor: sondan bir önceki söze dönelim."

"Korkarım onu tam hatırlayamıyorum," dedi Alice çok kibarca.

"O halde baştan başlarız," dedi Humpty Dumpty, "konu seçme sırası da bende..." ("Sanki bir oyunmuş gibi konuşuyor!" diye düşündü Alice.) "İşte sana bir soru. Kaç yaşında olduğunu söylemiştin?"

Alice kısa bir hesap yaptı ve "Yedi yıl altı ay," dedi.

"Yanlış!" diye haykırdı Humpty Dumpty zafer kazanmış gibi. "Öyle bir söz hiç söylemedin!"

"'Kaç yaşındasın?' demek istediğinizi sandım," diye açıkladı Alice.

"Öyle demek isteseydim öyle derdim," dedi Humpty Dumpty.

Alice yeni bir tartışma başlatmak istemedi, o yüzden hiçbir şey demedi.

"Yedi yıl altı ay!" diye tekrarladı Humpty Dumpty düşünceli düşünceli. "Rahatsız edici bir yaş. Bana danışsaydın, 'Yedide bırak,' derdim; ama artık çok geç."

"Ben büyümek konusunda hiç kimseye danışmam," dedi Alice öfkeyle.

"Fazla mı gururlusun?" diye sordu öteki.

Alice bu imaya daha da öfkelendi. "Demek istediğim," dedi, "insan yaşlanmaya engel olamaz."

"Tek kişi olamaz belki," dedi Humpty Dumpty, "ama iki kişi olabilir. Uygun yardımla yedide bırakabilirdin."

"Ne güzel bir kemer takmışsınız!" dedi Alice birden. (Yaş konusunu yeterince konuştuklarını düşündü: hem gerçekten sırayla konu seçeceklerse şimdi sıra ondaydı.) "Yani," diye düzeltti kendini bir daha düşününce, "güzel bir kravat demeliydim; hayır, kemer demek istedim; affedersiniz!" diye ekledi dehşetle, çünkü Humpty Dumpty iyice gücenmiş görünüyordu ve Alice bu konuyu seçmemiş olmayı dilemeye başladı. "Keşke bilsem," diye düşündü kendi kendine, "hangisi boyun, hangisi bel!"

Humpty Dumpty bir iki dakika hiçbir şey söylemese de belli ki çok kızmıştı. Yeniden konuştuğunda derin bir homurtuyla konuştu.

"İnsanın," dedi sonunda, "kravatı kemerden ayıramaması, son derece, sinir bozucu, bir şeydir!"

"Çok cahilce olduğunu biliyorum," dedi Alice öyle alçakgönüllü bir sesle ki Humpty Dumpty yumuşadı.

"Bu bir kravat, çocuk, hem de dediğin gibi güzel bir kravat. Beyaz Kral ile Kraliçe'nin hediyesi. İşte!"

"Gerçekten mi?" dedi Alice, sonuçta iyi bir konu seçmiş olduğuna pek sevinerek.

"Onu bana verdiler," diye devam etti Humpty Dumpty düşünceli düşünceli, bir dizini ötekinin üstüne atıp ellerini çevresine kenetlerken, "onu bana verdiler... doğum-olmayan-günü hediyesi olarak."

"Affedersiniz?" dedi Alice şaşkın bir tavırla.

"Gücenmedim ki," dedi Humpty Dumpty.

"Yani, doğum-olmayan-günü hediyesi nedir?"

"Doğum günün olmadığında verilen bir hediye, elbette."

Alice biraz düşündü. "Ben en çok doğum günü hediyelerini severim," dedi sonunda.

"Ne dediğini bilmiyorsun!" diye bağırdı Humpty Dumpty. "Bir yılda kaç gün var?"

"Üç yüz altmış beş," dedi Alice.

"Peki senin kaç doğum günün var?"

"Bir."

"Peki üç yüz altmış beşten bir çıkarırsan ne kalır?"

"Üç yüz altmış dört, elbette."

Humpty Dumpty kuşkulu göründü. "Bunun kâğıt üstünde yapıldığını görmeyi tercih ederim," dedi.

Alice not defterini çıkarıp hesabı onun için yaparken gülümsemekten kendini alamadı:

365
-  1
———
364

Humpty Dumpty defteri aldı ve dikkatle baktı. "Doğru yapılmış gibi görünüyor..." diye başladı.

"Ters tutuyorsunuz!" diye araya girdi Alice.

"Gerçekten de öyle tutuyormuşum!" dedi Humpty Dumpty neşeyle, Alice defteri onun için çevirirken. "Biraz tuhaf göründüğünü düşünmüştüm. Dediğim gibi, doğru yapılmış gibi görünüyor; gerçi şu an iyice gözden geçirecek vaktim yok; bu da gösteriyor ki doğum-olmayan-günü hediyesi alabileceğin üç yüz altmış dört gün var..."

"Elbette," dedi Alice.

"Doğum günü hediyeleri içinse yalnızca bir gün, biliyorsun. İşte sana şan!"

"'Şan' derken ne demek istediğinizi bilmiyorum," dedi Alice.

Humpty Dumpty küçümseyerek gülümsedi. "Elbette bilmezsin, ben söyleyene kadar. 'İşte sana yere seren güzel bir kanıt!' demek istedim."

"Ama 'şan', 'yere seren güzel bir kanıt' demek değil ki," diye itiraz etti Alice.

"Ben bir sözcük kullandığımda," dedi Humpty Dumpty epey küçümseyici bir sesle, "o sözcük tam da benim seçtiğim anlama gelir; ne fazla, ne eksik."

"Mesele şu," dedi Alice, "sözcüklere bu kadar çok farklı anlam yükleyebilir misiniz?"

"Mesele şu," dedi Humpty Dumpty, "efendi kim olacak; hepsi bu."

Alice bir şey söyleyemeyecek kadar şaşırmıştı, bu yüzden bir dakika sonra Humpty Dumpty yeniden başladı. "Bazılarının huyu vardır; özellikle fiillerin, onlar en gururlularıdır; sıfatlarla her şeyi yapabilirsin, ama fiillerle değil; ama ben hepsiyle başa çıkabilirim! Nüfuz edilemezlik! İşte ben böyle derim!"

"Lütfen bana söyler misiniz," dedi Alice, "bu ne demek?"

"İşte şimdi akıllı bir çocuk gibi konuşuyorsun," dedi Humpty Dumpty, çok memnun görünerek. "'Nüfuz edilemezlik' derken o konuyu yeterince konuştuğumuzu ve bundan sonra ne yapmak niyetinde olduğunu söylemenin iyi olacağını kastettim, çünkü herhalde ömrünün geri kalanını burada geçirmeye niyetin yoktur."

"Tek bir sözcüğe çok fazla anlam yüklemek bu," dedi Alice düşünceli bir sesle.

"Bir sözcüğe böyle çok iş yaptırdığımda," dedi Humpty Dumpty, "ona her zaman fazladan ödeme yaparım."

"Ah!" dedi Alice. Başka bir şey söyleyemeyecek kadar şaşırmıştı.

"Ah, cumartesi akşamları başıma nasıl üşüştüklerini görmelisin," diye devam etti Humpty Dumpty, başını ciddi ciddi iki yana sallayarak, "ücretlerini almak için, biliyorsun."

(Alice onlara neyle ödeme yaptığını sormaya cesaret edemedi; yani görüyorsunuz ya, ben de size söyleyemem.)

"Sözcükleri açıklamakta çok ustaya benziyorsunuz, efendim," dedi Alice. "Bana 'Cabbarvok' adlı şiirin anlamını söyler misiniz, lütfen?"

"Dinleyelim," dedi Humpty Dumpty. "Bugüne kadar uydurulmuş bütün şiirleri, daha uydurulmamış birçoğunu da açıklayabilirim."

Bu çok umut verici geldi, bu yüzden Alice ilk dörtlüğü okudu:

"Kızarçaktı; kıvışkan tovlar
Fırıldar, burgulardı ötebede;
Pek çelimsefti borogovlar,
Yuvsuz ratlar böğhapsıkladı."

"Başlangıç için bu kadarı yeter," diye araya girdi Humpty Dumpty, "orada bir sürü zor sözcük var. 'Kızarçak' öğleden sonra saat dört demek; akşam yemeği için bir şeyleri kızartmaya başladığın saat."

"Çok güzel olur," dedi Alice, "peki 'kıvışkan'?"

"Eh, 'kıvışkan', 'kıvrak ve yapışkan' demek. 'Kıvrak', 'çevik' ile aynı şeydir. Görüyorsun, bu bir bavul gibi: iki anlam tek bir sözcüğün içine paketlenmiş."

"Şimdi anlıyorum," dedi Alice düşünceli düşünceli, "peki 'tovlar' ne?"

"Eh, 'tovlar' biraz porsuklara benzer; biraz kertenkelelere benzerler; biraz da tirbuşonlara."

"Çok tuhaf görünüşlü yaratıklar olmalılar."

"Öyledirler," dedi Humpty Dumpty, "ayrıca yuvalarını güneş saatlerinin altına yaparlar; ayrıca peynirle beslenirler."

"Peki 'fırıldamak' ve 'burgulamak' ne?"

"'Fırıldamak' bir fırıldak gibi dönüp durmaktır. 'Burgulamak' da bir burgu gibi delik açmaktır."

"'Ötebe' de güneş saatinin çevresindeki çimenlik olmalı, herhalde?" dedi Alice, kendi zekâsına şaşırarak.

"Elbette öyle. Ona 'ötebe' denir, biliyorsun, çünkü önünde ta ötelere uzanır, arkasında da ta ötelere..."

"İki yanında da ta ötelere," diye ekledi Alice.

"Aynen öyle. Sonra 'çelimsef', 'çelimsiz ve sefil' demek (işte sana bir bavul daha). 'Borogov' da tüyleri her yandan dışarı fırlamış, ince, pejmürde görünüşlü bir kuştur; canlı bir paspas gibi bir şey."

"Peki 'yuvsuz ratlar'?" dedi Alice. "Korkarım size çok zahmet veriyorum."

"Eh, 'rat' bir tür yeşil domuzdur; ama 'yuvsuz'dan emin değilim. Sanırım 'yuvasız'ın kısaltması; yani yollarını kaybetmişlerdi, biliyorsun."

"Peki 'böğhapsıklamak' ne demek?"

"Eh, 'böğhapsıklamak' böğürmekle ıslık çalmak arası bir şey, ortasında da bir çeşit hapşırık var: neyse, belki duyarsın, şuradaki ormanda; bir kez duyunca da büsbütün yetinirsin. Bütün o zor şeyleri sana kim okudu?"

"Bir kitapta okudum," dedi Alice. "Ama bana bundan çok daha kolay şiirler de okundu; Tweedledee okumuştu, sanırım."

"Şiire gelince, biliyorsun," dedi Humpty Dumpty, koca ellerinden birini uzatarak, "iş ona kalırsa, ben de başkaları kadar iyi şiir okuyabilirim..."

"Ah, işin ona kalmasına gerek yok!" dedi Alice aceleyle, onun başlamasını engellemeyi umarak.

"Okuyacağım parça," diye devam etti, onun sözünü fark etmeden, "tamamen senin eğlencen için yazıldı."

Alice o durumda gerçekten dinlemesi gerektiğini hissetti, bu yüzden oturdu ve epey üzgün bir sesle "Teşekkür ederim," dedi.

"Kışın, tarlalar bembeyazken,
Bu şarkıyı söylerim sen sevin diye...

yalnız söylemiyorum," diye ekledi, açıklama olarak.

"Söylemediğinizi görüyorum," dedi Alice.

"Söyleyip söylemediğimi görebiliyorsan çoğu kişiden keskin gözlerin var," dedi Humpty Dumpty sertçe. Alice sustu.

"İlkbaharda, ormanlar yeşerirken,
Ne demek istediğimi anlatmaya çalışırım."

"Çok teşekkür ederim," dedi Alice.

"Yazın, günler uzunken,
Belki anlarsın şarkıyı:

Güzün, yapraklar kahverengiyken,
Al kalemle mürekkebi, yaz onu."

"Yazarım, o kadar uzun süre hatırlayabilirsem," dedi Alice.

"Böyle sözler söyleyip durmana gerek yok," dedi Humpty Dumpty, "akıllıca değiller ve aklımı karıştırıyorlar."

"Balıklara bir haber yolladım:
'Benim dileğim bu,' dedim onlara.

Denizin küçük balıkları
Bana bir cevap gönderdiler.

Küçük balıkların cevabı şuydu:
'Bunu yapamayız, efendim, çünkü...'"

"Korkarım tam anlamıyorum," dedi Alice.

"İlerledikçe kolaylaşıyor," diye cevap verdi Humpty Dumpty.

"Onlara bir daha haber yolladım:
'İtaat etmeniz daha iyi olur.'

Balıklar sırıtarak cevap verdi:
'Aman, ne de öfkelisiniz!'

Bir kez söyledim, iki kez söyledim:
Öğüt dinlemediler bir türlü.

Kocaman, yepyeni bir çaydanlık aldım,
Yapacağım işe tam uygun.

Kalbim hop etti, kalbim güm etti;
Çaydanlığı tulumbadan doldurdum.

Sonra biri geldi de dedi ki:
'Küçük balıklar yatakta.'

Ona dedim, açık açık dedim:
'O zaman onları yeniden uyandırmalısın.'

Çok yüksek ve net söyledim;
Gidip kulağına bağırdım."

Humpty Dumpty bu dörtlüğü okurken sesini neredeyse bir çığlığa kadar yükseltti; Alice de ürpererek düşündü: "Dünyada hiçbir şey için o ulak olmak istemezdim!"

"Ama o çok kaskatı ve gururluydu;
'Bu kadar yüksek sesle bağırmana gerek yok!' dedi.

Hem çok gururlu ve kaskatıydı;
'Gidip onları uyandırırdım, eğer...' dedi.

Raftan bir tirbuşon aldım:
Onları kendim uyandırmaya gittim.

Kapının kilitli olduğunu görünce,
Çektim, ittim, tekmeledim, vurdum.

Kapının kapalı olduğunu görünce,
Kolu çevirmeye çalıştım, ama..."

Uzun bir sessizlik oldu.

"Hepsi bu mu?" diye sordu Alice çekinerek.

"Hepsi bu," dedi Humpty Dumpty. "Hoşça kal."

Bu epey ani oldu, diye düşündü Alice; ama gitmesi gerektiğine dair bu kadar güçlü bir imadan sonra kalmanın pek kibarlık olmayacağını hissetti. Bu yüzden kalktı ve elini uzattı. "Hoşça kalın, yeniden görüşene dek!" dedi olabildiğince neşeyle.

"Görüşsek de seni tanımazdım," diye cevap verdi Humpty Dumpty hoşnutsuz bir sesle, sıkması için ona parmaklarından birini uzatarak, "başkalarına o kadar tıpatıp benziyorsun ki."

"İnsan genellikle yüze bakar," dedi Alice düşünceli bir sesle.

"İşte benim yakındığım şey de bu," dedi Humpty Dumpty. "Senin yüzün herkesinki gibi: iki göz, şöyle..." (başparmağıyla havada yerlerini işaretleyerek) "ortada burun, altta ağız. Hep aynı. Oysa örneğin iki gözün burnunun aynı yanında olsaydı, ya da ağzın tepede, bunun biraz faydası olurdu."

"Güzel görünmezdi," diye itiraz etti Alice. Ama Humpty Dumpty yalnızca gözlerini kapadı ve "Denemeden bilemezsin," dedi.

Alice yeniden konuşacak mı diye bir dakika bekledi, ama Humpty Dumpty gözlerini hiç açmadığı ve ona bir daha hiç ilgi göstermediği için bir kez daha "Hoşça kalın!" dedi ve buna cevap alamayınca sessizce uzaklaştı; ama giderken kendi kendine şunu söylemekten alamadı: "Bugüne kadar tanıdığım bütün hoşnut etmeyen..." (bunu yüksek sesle tekrarladı, çünkü söyleyecek bu kadar uzun bir sözcüğü olmak büyük bir teselliydi) "hiç hoşnut etmeyen insanların içinde..." Cümlesini hiç bitiremedi, çünkü tam o anda ağır bir gürültü ormanı baştan başa sarstı.$kitap$, 1391) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 7, $kitap$VII. Aslan ile Tekboynuz$kitap$, $kitap$Bir sonraki anda ormanın içinden askerler koşarak geldi; önce ikişer üçer, sonra on ya da yirmi kişi birden, sonunda da öyle kalabalık gruplar halinde ki bütün ormanı dolduruyor gibiydiler. Alice ezilmekten korkarak bir ağacın arkasına geçti ve geçişlerini seyretti.

Hayatı boyunca ayakları üstünde bu kadar kararsız askerler hiç görmediğini düşündü: durmadan şuna buna takılıp düşüyorlardı; biri ne zaman yere yuvarlansa birkaç kişi daha her seferinde onun üstüne düşüyordu, öyle ki çok geçmeden yer küçük adam yığınlarıyla kaplandı.

Sonra atlar geldi. Dört ayakları olduğundan bunlar piyadelerden biraz daha iyi idare ediyordu; ama onlar da arada bir tökezliyordu; bir atın ne zaman tökezlese binicisinin hemen düşmesi de değişmez bir kural gibiydi. Karışıklık her an daha da kötüleşiyordu ve Alice ormandan açık bir yere çıkabildiği için çok sevindi; orada Beyaz Kral'ı yere oturmuş, not defterine hararetle bir şeyler yazarken buldu.

"Hepsini gönderdim!" diye bağırdı Kral sevinçli bir sesle, Alice'i görünce. "Ormandan geçerken hiç askerle karşılaştın mı canım?"

"Evet, karşılaştım," dedi Alice, "birkaç bin tane, sanırım."

"Dört bin iki yüz yedi, tam sayı bu," dedi Kral, defterine bakarak. "Bütün atları gönderemedim, biliyorsun, çünkü ikisi oyunda gerekli. İki Ulağı da göndermedim. İkisi de kasabaya gitti. Şöyle yola bir bak da bana ikisinden birini görüp göremediğini söyle."

"Yolda kimseyi görmüyorum," dedi Alice.

"Keşke benim de böyle gözlerim olsaydı," dedi Kral huysuz bir sesle. "Kimseyi görebilmek! Hem de o uzaklıktan! Aa, bu ışıkta ben gerçek insanları bile zor görüyorum!"

Bütün bunlar, bir eliyle gözlerini gölgeleyip hâlâ dikkatle yola bakan Alice'in kulağına girmedi bile. "Şimdi birini görüyorum!" diye haykırdı sonunda. "Ama çok yavaş geliyor; hem ne tuhaf duruşlara giriyor!" (Çünkü Ulak, gelirken durmadan bir aşağı bir yukarı sekiyor, bir yılanbalığı gibi kıvrılıyor, kocaman ellerini iki yana yelpaze gibi açıyordu.)

"Hiç de değil," dedi Kral. "O bir Anglo-Sakson Ulağı; bunlar da Anglo-Sakson duruşları. Onları yalnızca mutluyken yapar. Adı Haigha." (Adını 'hayya' diye telaffuz etti.)

"Sevdiğimi H ile severim," diye başlamaktan kendini alamadı Alice, "çünkü Hoştur. Ondan H ile nefret ederim, çünkü Hantaldır. Onu... onu... Hindi sandviçi ve Hayvan otuyla besledim. Adı Haigha, ve oturduğu yer..."

"Höyük'te oturur," dedi Kral yalın bir şekilde, oyuna katıldığından en ufak bir haberi olmadan; Alice ise hâlâ H ile başlayan bir kasaba adı bulmak için duraksıyordu. "Öteki Ulağın adı Hatta. İki tane olmalı, biliyorsun; gelip gitmek için. Biri gelmek için, biri gitmek için."

"Pardon?" dedi Alice.

"Pardon dilemek yakışık almaz," dedi Kral.

"Yalnızca anlamadığımı söylemek istemiştim," dedi Alice. "Neden biri gelmek, biri gitmek için?"

"Söylemiyor muyum?" diye tekrarladı Kral sabırsızca. "İki tane olmalı; getirip götürmek için. Biri getirmek için, biri götürmek için."

Tam o anda Ulak geldi: tek söz söyleyemeyecek kadar soluk soluğaydı; yalnızca ellerini sallayabiliyor ve zavallı Kral'a en korkunç suratları yapabiliyordu.

"Bu genç hanım seni H ile seviyor," dedi Kral, Ulağın dikkatini kendisinden uzaklaştırmak umuduyla Alice'i tanıştırarak; ama hiçbir faydası olmadı; Anglo-Sakson duruşları her an daha da olağanüstüleşti, iri gözleri de çılgınca bir o yana bir bu yana döndü.

"Beni korkutuyorsun!" dedi Kral. "Bayılacak gibiyim... Bana bir hindi sandviçi ver!"

Bunun üzerine Ulak, Alice'i çok eğlendirerek, boynuna asılı bir torbayı açtı ve Kral'a bir sandviç uzattı; Kral da onu açgözlülükle silip süpürdü.

"Bir sandviç daha!" dedi Kral.

"Artık yalnızca ot kaldı," dedi Ulak, torbanın içine göz atarak.

"Ot öyleyse," diye mırıldandı Kral cılız bir fısıltıyla.

Alice otun onu epey kendine getirdiğini görünce sevindi. "Bayılacak gibiyken ot yemek gibisi yoktur," dedi Kral ona, çiğneyip dururken.

"Bence üstünüze soğuk su dökmek daha iyi olurdu," diye önerdi Alice, "ya da biraz koklama tuzu."

"Daha iyisi yoktur demedim," diye cevap verdi Kral. "Onun gibisi yoktur dedim." Alice de bunu inkâr etmeye cesaret edemedi.

"Yolda kimi geçtin?" diye devam etti Kral, biraz daha ot için elini Ulağa uzatarak.

"Kimseyi," dedi Ulak.

"Çok doğru," dedi Kral, "bu genç hanım da onu gördü. Demek ki Kimse elbette senden yavaş yürüyor."

"Elimden geleni yapıyorum," dedi Ulak somurtkan bir sesle. "Eminim kimse benden çok daha hızlı yürümüyor!"

"Bunu yapamaz," dedi Kral, "yoksa buraya ilk o gelirdi. Neyse, şimdi nefesin yerine geldiğine göre kasabada neler olduğunu anlatabilirsin."

"Fısıldayacağım," dedi Ulak, ellerini bir boru gibi ağzına götürüp Kral'ın kulağına yaklaşmak için eğilerek. Alice buna üzüldü, çünkü o da haberleri duymak istiyordu. Ama Ulak fısıldayacağı yerde avazı çıktığı kadar düpedüz bağırdı: "Yine başladılar!"

"Sen buna fısıltı mı diyorsun?" diye bağırdı zavallı Kral, yerinden fırlayıp silkinerek. "Bir daha böyle bir şey yaparsan seni tereyağına bulatırım! Başımın içinden bir deprem gibi geçti!"

"Çok minicik bir deprem olmalı!" diye düşündü Alice. "Kimler yine başladı?" diye sormaya cesaret etti.

"E, Aslan ile Tekboynuz, elbette," dedi Kral.

"Taç için mi dövüşüyorlar?"

"Evet, elbette," dedi Kral, "işin en komik yanı da bütün bu süre boyunca onun benim tacım olması! Koşalım da onları görelim." Ve tıpış tıpış koşmaya başladılar; Alice de koşarken eski tekerlemenin sözlerini kendi kendine tekrarlıyordu:

"Aslan ile Tekboynuz taç için dövüşürdü:
Aslan Tekboynuz'u bütün kasaba boyunca dövdü.
Kimi beyaz ekmek verdi onlara, kimi esmer;
Kimi üzümlü kek verdi, davullarla kasabadan kovdu."

"Kazanan... tacı... alıyor mu?" diye sordu, elinden geldiğince, çünkü koşu nefesini büsbütün kesiyordu.

"Aman Tanrım, hayır!" dedi Kral. "Ne fikir ama!"

"Lütfeder misiniz," diye soludu Alice, biraz daha koştuktan sonra, "bir dakika durmayı... yalnızca insanın... nefesini toplaması için?"

"Lütfedecek kadar iyiyim," dedi Kral, "yalnızca yeterince güçlü değilim. Görüyorsun, bir dakika öyle korkunç hızlı geçiyor ki. Bir Bandırsnaç'ı durdurmaya çalışsan daha iyi!"

Alice'in konuşacak nefesi kalmamıştı, bu yüzden büyük bir kalabalığa gelene dek sessizce koşmaya devam ettiler; kalabalığın ortasında Aslan ile Tekboynuz dövüşüyordu. Öyle bir toz bulutunun içindeydiler ki Alice ilk başta hangisinin hangisi olduğunu çıkaramadı; ama çok geçmeden Tekboynuz'u boynuzundan ayırt etmeyi başardı.

Öteki Ulak Hatta'nın, bir elinde bir fincan çay, öbüründe bir dilim tereyağlı ekmekle dövüşü seyrederek durduğu yerin yakınına yerleştiler.

"Daha yeni hapisten çıktı; içeri gönderildiğinde çayını bitirmemişti," diye fısıldadı Haigha Alice'e, "orada da onlara yalnızca istiridye kabuğu veriyorlar; yani görüyorsun ya, çok aç ve susuz. Nasılsın, sevgili çocuk?" diye devam etti, kolunu sevgiyle Hatta'nın boynuna dolayarak.

Hatta dönüp baktı, başını salladı ve tereyağlı ekmeğine devam etti.

"Hapiste mutlu muydun, sevgili çocuk?" dedi Haigha.

Hatta bir kez daha dönüp baktı ve bu sefer yanağından bir iki damla yaş süzüldü; ama tek söz söylemedi.

"Konuşsana!" diye bağırdı Haigha sabırsızca. Ama Hatta yalnızca çiğnemeye devam etti ve biraz daha çay içti.

"Konuşmayacak mısın!" diye bağırdı Kral. "Dövüşte durum nasıl?"

Hatta çaresiz bir çaba gösterdi ve büyük bir parça tereyağlı ekmeği yuttu. "Çok iyi gidiyorlar," dedi boğuk bir sesle, "ikisi de seksen yedi kez kadar yere düştü."

"O zaman herhalde birazdan beyaz ekmekle esmer ekmeği getirirler?" demeye cesaret etti Alice.

"Şimdi onları bekliyor," dedi Hatta, "benim yediğim de ondan bir parça."

Tam o sırada dövüşte bir ara verildi; Aslan ile Tekboynuz soluk soluğa oturdular; Kral da "Ferahlamak için on dakika ara!" diye seslendi. Haigha ile Hatta hemen işe koyuldular ve beyaz ve esmer ekmek tepsilerini dolaştırmaya başladılar. Alice tadına bakmak için bir parça aldı, ama çok kuruydu.

"Bugün daha fazla dövüşeceklerini sanmıyorum," dedi Kral Hatta'ya, "git de davullara başlamalarını emret." Hatta da bir çekirge gibi sekerek uzaklaştı.

Alice bir iki dakika sessizce durup onu seyretti. Birden yüzü aydınlandı. "Bakın, bakın!" diye bağırdı, hevesle işaret ederek. "İşte Beyaz Kraliçe kırların içinden koşuyor! Şuradaki ormandan uçarcasına çıktı. Bu Kraliçeler ne hızlı koşabiliyor!"

"Hiç kuşkusuz peşinde bir düşman vardır," dedi Kral, dönüp bakmadan bile. "O orman onlarla dolu."

"Ama koşup ona yardım etmeyecek misiniz?" diye sordu Alice, onun bunu bu kadar sakin karşılamasına çok şaşırarak.

"Faydası yok, faydası yok!" dedi Kral. "O öyle korkunç hızlı koşar ki. Bir Bandırsnaç'ı yakalamaya çalışsan daha iyi! Ama istersen onun hakkında bir not alırım. O sevgili, iyi bir yaratıktır," diye tekrarladı usulca kendi kendine, not defterini açarken. "'Yaratık'ı iki 'k' ile mi yazıyorsun?"

Tam o anda Tekboynuz elleri ceplerinde, ağır ağır yanlarından geçti. "Bu sefer üstün gelen ben miydim?" dedi Kral'a, geçerken ona şöyle bir bakarak.

"Biraz, biraz," diye cevap verdi Kral, epey tedirgin. "Onu boynuzunla delip geçmemeliydin, biliyorsun."

"Canını acıtmadı," dedi Tekboynuz kayıtsızca ve yoluna devam edecekti ki gözü Alice'e takıldı: hemen döndü ve bir süre en derin bir tiksinti havasıyla ona bakarak durdu.

"Bu... da... ne?" dedi sonunda.

"Bu bir çocuk!" diye cevap verdi Haigha hevesle, onu tanıştırmak için Alice'in önüne geçip iki elini bir Anglo-Sakson duruşuyla ona doğru açarak. "Daha bugün bulduk. Hayattaki kadar büyük, iki kat da doğal!"

"Ben hep onların masal canavarları olduğunu sanardım!" dedi Tekboynuz. "Canlı mı?"

"Konuşabiliyor," dedi Haigha ciddiyetle.

Tekboynuz düşlere dalmış gibi Alice'e baktı ve "Konuş, çocuk," dedi.

Alice söze başlarken dudaklarının bir gülümsemeyle kıvrılmasına engel olamadı: "Biliyor musun, ben de hep Tekboynuzların masal canavarları olduğunu sanardım! Daha önce hiç canlısını görmemiştim!"

"Eh, şimdi birbirimizi gördüğümüze göre," dedi Tekboynuz, "sen bana inanırsan ben de sana inanırım. Anlaştık mı?"

"Evet, istersen," dedi Alice.

"Hadi, üzümlü keki çıkar, ihtiyar!" diye devam etti Tekboynuz, ondan Kral'a dönerek. "Bana esmer ekmeğinden falan istemem!"

"Elbette, elbette!" diye mırıldandı Kral ve Haigha'ya işaret etti. "Torbayı aç!" diye fısıldadı. "Çabuk! O değil, o ot dolu!"

Haigha torbadan kocaman bir kek çıkardı ve kendisi bir tabakla bir et bıçağı çıkarırken tutması için Alice'e verdi. Hepsinin oradan nasıl çıktığını Alice tahmin edemedi. Tıpkı bir hokkabazlık numarası gibiydi, diye düşündü.

Bu sırada Aslan da onlara katılmıştı: çok yorgun ve uykulu görünüyordu, gözleri yarı kapalıydı. "Bu da ne!" dedi, tembel tembel Alice'e gözlerini kırpıştırarak; büyük bir çanın çalışına benzeyen derin, boğuk bir sesle konuşuyordu.

"Ah, ne bakalım?" diye bağırdı Tekboynuz hevesle. "Asla tahmin edemezsin! Ben edemedim."

Aslan yorgun yorgun Alice'e baktı. "Hayvan mısın, bitki mi, yoksa maden mi?" dedi, her iki sözcükte bir esneyerek.

"Bu bir masal canavarı!" diye bağırdı Tekboynuz, Alice cevap veremeden.

"O zaman üzümlü keki dağıt, Canavar," dedi Aslan, yere uzanıp çenesini patilerinin üstüne koyarak. "Siz de oturun, ikiniz de," (Kral'a ve Tekboynuz'a), "kekte hakça davranılsın, biliyorsunuz!"

Kral'ın iki büyük yaratığın arasına oturmak zorunda kalmaktan hiç rahat olmadığı belliydi; ama başka yer yoktu. "Şimdi taç için ne dövüş yapabilirdik!" dedi Tekboynuz, sinsice taca bakarak; zavallı Kral öyle titriyordu ki taç neredeyse başından düşüyordu.

"Kolayca kazanırdım," dedi Aslan.

"Bundan o kadar emin değilim," dedi Tekboynuz.

"E, seni bütün kasaba boyunca dövdüm, seni korkak tavuk!" diye cevap verdi Aslan öfkeyle, konuşurken yarı doğrularak.

Burada Kral, kavganın sürmesini önlemek için araya girdi: çok tedirgindi, sesi titriyordu. "Bütün kasaba boyunca mı?" dedi. "Epey uzun bir yol. Eski köprüden mi gittiniz, yoksa çarşı meydanından mı? En güzel manzara eski köprüden görünür."

"Bilmiyorum, eminim," diye homurdandı Aslan, yeniden uzanırken. "Bir şey göremeyecek kadar toz vardı. Canavar keki kesmekle ne kadar oyalanıyor!"

Alice küçük bir derenin kıyısına oturmuş, kocaman tabak dizlerinde, bıçakla gayretle testere gibi kesiyordu.

"Çok sinir bozucu!" dedi Aslan'a cevap olarak (kendisine 'Canavar' denmesine epey alışmaya başlamıştı). "Daha şimdiden birkaç dilim kestim, ama hep yeniden birleşiyorlar!"

"Ayna keklerini nasıl idare edeceğini bilmiyorsun," dedi Tekboynuz. "Önce dağıt, sonra kes."

Bu saçma geldi, ama Alice çok itaatkârca kalktı ve tabağı dolaştırdı; bunu yaparken kek kendi kendine üç parçaya bölündü. "Şimdi kes," dedi Aslan, Alice boş tabakla yerine dönerken.

"Bakın, bu hakça değil!" diye bağırdı Tekboynuz, Alice elinde bıçakla nasıl başlayacağını bilemeden şaşkın şaşkın otururken. "Canavar Aslan'a benden iki kat fazla verdi!"

"Her halükârda kendine hiç ayırmadı," dedi Aslan. "Üzümlü kek sever misin, Canavar?"

Ama Alice ona cevap veremeden davullar başladı.

Gürültünün nereden geldiğini çıkaramadı: hava onunla dolu gibiydi ve başının içinde öyle çınladı ki kendini büsbütün sağır olmuş hissetti. Korkuyla ayağa fırladı ve küçük derenin üstünden atladı;

* * *

Aslan ile Tekboynuz'un, ziyafetlerinin bölünmesine öfkeli bakışlarla ayağa kalktıklarını görmeye ancak vakti oldu; sonra dizlerinin üstüne çöktü ve o korkunç gürültüyü dışarıda bırakmaya boşuna çalışarak elleriyle kulaklarını kapadı.

"Bu onları 'davullarla kasabadan kovmazsa,'" diye düşündü kendi kendine, "hiçbir şey kovamaz!"$kitap$, 1163) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 8, $kitap$VIII. "Kendi İcadım."$kitap$, $kitap$Bir süre sonra gürültü yavaş yavaş dinmeye başladı gibi, sonunda her yer ölüm sessizliğine gömüldü; Alice de biraz telaşla başını kaldırdı. Görünürde kimse yoktu ve ilk düşüncesi Aslan ile Tekboynuz ve o tuhaf Anglo-Sakson Ulakları hakkında rüya görmüş olması gerektiğiydi. Ama üzümlü keki kesmeye çalıştığı kocaman tabak hâlâ ayaklarının dibinde duruyordu. "Demek rüya görmüyormuşum," dedi kendi kendine, "yoksa... yoksa hepimiz aynı rüyanın parçasıyız. Yalnızca umarım bu benim rüyamdır, Kırmızı Kral'ınki değil! Başka birinin rüyasına ait olmaktan hoşlanmıyorum," diye devam etti epey yakınan bir sesle, "gidip onu uyandırmak ve ne olacağını görmek için büyük bir istek duyuyorum!"

Tam o anda düşünceleri yüksek sesle bağırılan bir "Hey! Hey! Şah!" ile bölündü ve koyu kırmızı zırh giymiş bir Atlı, kocaman bir topuz sallayarak dörtnala üstüne geldi. Tam yanına vardığında at birden durdu: "Sen benim tutsağımsın!" diye bağırdı Atlı, atından yuvarlanırken.

Ne kadar irkilmiş olsa da Alice o an kendisinden çok onun için korktu ve yeniden atına binerken onu biraz kaygıyla seyretti. Atlı eyere rahatça yerleşir yerleşmez bir kez daha başladı: "Sen benim..." ama burada başka bir ses araya girdi: "Hey! Hey! Şah!" Alice de yeni düşmanı görmek için biraz şaşkınlıkla çevresine bakındı.

Bu sefer gelen bir Beyaz Atlıydı. Alice'in yanında durdu ve tıpkı Kırmızı Atlı'nın yaptığı gibi atından yuvarlandı; sonra yeniden bindi ve iki Atlı bir süre hiç konuşmadan oturup birbirlerine baktılar. Alice biraz şaşkınlıkla bir birine bir ötekine baktı.

"O benim tutsağım, biliyorsun!" dedi Kırmızı Atlı sonunda.

"Evet, ama sonra ben geldim ve onu kurtardım!" diye cevap verdi Beyaz Atlı.

"Eh, o zaman onun için dövüşmeliyiz," dedi Kırmızı Atlı, miğferini (eyerden asılıydı ve biraz at başı biçimindeydi) alıp giyerken.

"Savaş Kurallarına elbette uyacaksın?" dedi Beyaz Atlı, o da miğferini giyerek.

"Her zaman uyarım," dedi Kırmızı Atlı ve öyle bir öfkeyle birbirlerine vurmaya başladılar ki Alice darbelerden uzak durmak için bir ağacın arkasına geçti.

"Acaba Savaş Kuralları ne?" dedi kendi kendine, saklandığı yerden çekinerek dışarı bakıp dövüşü seyrederken. "Bir Kural şu gibi görünüyor: bir Atlı ötekine vurursa onu atından düşürür, ıskalarsa da kendisi düşer; başka bir Kural da topuzlarını sanki Karagöz ile Hacivat'mış gibi kollarıyla tutmaları. Düşerken ne gürültü yapıyorlar! Tıpkı bütün bir ocak takımının şömine parmaklığına düşmesi gibi! Hem atlar ne kadar sakin! Sanki masaymışlar gibi binip inmelerine izin veriyorlar!"

Alice'in fark etmediği başka bir Savaş Kuralı da hep başlarının üstüne düşmeleri gibiydi; dövüş ikisinin de bu şekilde yan yana düşmesiyle bitti: yeniden kalktıklarında el sıkıştılar, sonra Kırmızı Atlı atına binip dörtnala uzaklaştı.

"Şanlı bir zaferdi, değil mi?" dedi Beyaz Atlı, soluk soluğa yanına gelerek.

"Bilmiyorum," dedi Alice kuşkuyla. "Ben kimsenin tutsağı olmak istemiyorum. Kraliçe olmak istiyorum."

"Olacaksın da, bir sonraki dereyi geçtiğinde," dedi Beyaz Atlı. "Seni ormanın sonuna kadar güvenle götüreceğim; sonra geri dönmeliyim, biliyorsun. Hamlemin sonu orası."

"Çok teşekkür ederim," dedi Alice. "Miğferinizi çıkarmanıza yardım edebilir miyim?" Belli ki bunu tek başına beceremiyordu; ama Alice sonunda onu silkeleyerek miğferin içinden çıkarmayı başardı.

"Şimdi insan daha rahat nefes alabiliyor," dedi Atlı, iki eliyle gür saçlarını geriye atıp yumuşak yüzünü ve iri, uysal gözlerini Alice'e çevirerek. Alice hayatı boyunca bu kadar tuhaf görünüşlü bir asker hiç görmediğini düşündü.

Üstüne hiç oturmayan teneke bir zırh giymişti; omuzlarına da ters çevrilmiş, kapağı sarkık açık duran, tuhaf biçimli küçük bir çam kutu bağlıydı. Alice ona büyük bir merakla baktı.

"Görüyorum ki küçük kutuma hayran kalıyorsun," dedi Atlı dostça bir sesle. "Kendi icadım; giysileri ve sandviçleri koymak için. Görüyorsun, onu ters taşıyorum ki yağmur içine giremesin."

"Ama eşyalar dışarı çıkabilir," dedi Alice nazikçe. "Kapağın açık olduğunu biliyor musunuz?"

"Bilmiyordum," dedi Atlı, yüzünden bir sıkıntı gölgesi geçerek. "O zaman bütün eşyalar düşmüş olmalı! Onlar olmadan da kutunun hiçbir faydası yok." Konuşurken kutuyu çözdü ve tam çalıların arasına fırlatacaktı ki aklına birden bir şey gelmiş gibi oldu ve onu dikkatle bir ağaca astı. "Bunu neden yaptığımı tahmin edebilir misin?" dedi Alice'e.

Alice başını iki yana salladı.

"Belki bazı arılar içine yuva yapar diye; o zaman balı ben alırım."

"Ama eyerinize bağlı bir arı kovanınız var; ya da ona benzer bir şey," dedi Alice.

"Evet, çok iyi bir arı kovanı," dedi Atlı hoşnutsuz bir sesle, "en iyi türden. Ama daha tek bir arı yanına yaklaşmadı. Öteki şey de bir fare kapanı. Herhalde fareler arıları uzak tutuyor; ya da arılar fareleri, hangisi bilmiyorum."

"Fare kapanının ne işe yaradığını merak ediyordum," dedi Alice. "Atın sırtında fare olması pek olası değil."

"Pek olası değil belki," dedi Atlı, "ama gelirlerse ortalıkta koşturmalarını istemem."

"Görüyorsun," diye devam etti bir duraklamadan sonra, "insanın her şeye hazırlıklı olması iyidir. Atın ayaklarının çevresinde bütün o halkaların olmasının sebebi de bu."

"Ama onlar ne işe yarıyor?" diye sordu Alice büyük bir merakla.

"Köpekbalığı ısırıklarına karşı korumak için," diye cevap verdi Atlı. "Kendi icadım. Şimdi binmeme yardım et. Seninle ormanın sonuna kadar geleceğim. O tabak ne için?"

"Üzümlü kek için," dedi Alice.

"Onu yanımıza alsak iyi olur," dedi Atlı. "Üzümlü kek bulursak işe yarar. Onu bu torbaya koymama yardım et."

Bu işi becermek uzun sürdü, gerçi Alice torbayı çok dikkatle açık tutuyordu, çünkü Atlı tabağı koyarken çok beceriksizdi: ilk iki üç denemesinde tabak yerine kendisi içine düştü. "Biraz sıkı oluyor, görüyorsun," dedi, sonunda tabağı içine soktuklarında, "torbada o kadar çok şamdan var ki." Ve torbayı zaten havuç demetleri, ocak takımları ve daha bir sürü şeyle yüklü olan eyere astı.

"Umarım saçların iyice bağlıdır?" diye devam etti, yola koyulduklarında.

"Yalnızca her zamanki gibi," dedi Alice gülümseyerek.

"Bu pek yetmez," dedi kaygıyla. "Görüyorsun, burada rüzgâr öyle güçlü ki. Çorba kadar koyu."

"Saçların uçup gitmesini önlemek için bir plan icat ettiniz mi?" diye sordu Alice.

"Henüz değil," dedi Atlı. "Ama dökülmesini önlemek için bir planım var."

"Bunu duymayı çok isterim."

"Önce dik bir sopa alırsın," dedi Atlı. "Sonra saçlarını bir meyve ağacı gibi onun üstüne tırmandırırsın. Saçların dökülmesinin sebebi aşağı sarkmalarıdır; şeyler asla yukarı doğru düşmez, biliyorsun. Kendi icadım bir plan. İstersen deneyebilirsin."

Bu pek rahat bir plana benzemiyordu, diye düşündü Alice, ve birkaç dakika bu fikir üstüne kafa yorarak, arada bir de kesinlikle iyi bir binici olmayan zavallı Atlı'ya yardım etmek için durarak sessizce yürüdü.

At ne zaman dursa (bunu çok sık yapıyordu) Atlı önden düşüyordu; ne zaman yeniden yürümeye başlasa (bunu genellikle epey ani yapıyordu) arkadan düşüyordu. Bunun dışında oldukça iyi idare ediyordu; yalnız arada bir yana doğru düşmek gibi bir huyu vardı; bunu da genellikle Alice'in yürüdüğü taraftan yaptığı için Alice çok geçmeden ata pek yakın yürümemenin en iyi plan olduğunu anladı.

"Korkarım binicilikte pek alıştırma yapmamışsınız," demeye cesaret etti, onu beşinci düşüşünden kaldırmasına yardım ederken.

Atlı bu söze çok şaşırmış ve biraz gücenmiş göründü. "Bunu neden söylüyorsun?" diye sordu, öbür yandan düşmemek için bir eliyle Alice'in saçını tutarak eyere geri tırmanırken.

"Çünkü insanlar çok alıştırma yapınca bu kadar sık düşmezler."

"Bol bol alıştırma yaptım," dedi Atlı çok ciddi bir sesle, "bol bol alıştırma!"

Alice "Öyle mi?" demekten daha iyi bir şey düşünemedi, ama bunu olabildiğince içtenlikle söyledi. Bundan sonra biraz sessizce ilerlediler; Atlı gözleri kapalı, kendi kendine mırıldanıyordu; Alice ise kaygıyla bir sonraki düşüşü kolluyordu.

"Biniciliğin büyük sanatı," diye başladı Atlı birden yüksek bir sesle, konuşurken sağ kolunu sallayarak, "şudur..." Burada cümle başladığı kadar ani bitti, çünkü Atlı tam Alice'in yürüdüğü yolun üstüne, tepesinin üstüne ağırca düştü. Alice bu sefer epey korktu ve onu kaldırırken kaygılı bir sesle şöyle dedi: "Umarım hiçbir kemiğiniz kırılmamıştır?"

"Söz etmeye değer bir şey yok," dedi Atlı, sanki iki üç tanesinin kırılmasına aldırmıyormuş gibi. "Biniciliğin büyük sanatı, dediğim gibi, dengeni gerektiği gibi korumaktır. Şöyle, biliyorsun..."

Dizgini bıraktı ve ne demek istediğini Alice'e göstermek için iki kolunu birden açtı; bu sefer atın ayaklarının tam altına sırtüstü düştü.

"Bol bol alıştırma!" diye tekrarlayıp durdu, Alice onu yeniden ayağa kaldırırken. "Bol bol alıştırma!"

"Bu çok gülünç!" diye bağırdı Alice, bu sefer bütün sabrını yitirerek. "Size tekerlekli tahta bir at lazım, işte o!"

"O tür düzgün gider mi?" diye sordu Atlı büyük bir ilgiyle, konuşurken yeniden düşmemek için tam zamanında kollarını atın boynuna dolayarak.

"Canlı bir attan çok daha düzgün," dedi Alice, engellemek için ne yaptıysa da küçük bir kahkaha çığlığıyla.

"Bir tane alacağım," dedi Atlı düşünceli düşünceli kendi kendine. "Bir ya da iki; birkaç tane."

Bundan sonra kısa bir sessizlik oldu, sonra Atlı yeniden devam etti. "Bir şeyler icat etmekte çok ustayımdır. Şimdi, beni son kaldırdığında epey düşünceli göründüğümü fark etmişsindir herhalde?"

"Biraz ciddiydiniz," dedi Alice.

"Eh, tam o sırada bir kapının üstünden geçmenin yeni bir yolunu icat ediyordum; duymak ister misin?"

"Çok isterim," dedi Alice kibarca.

"Bunu nasıl düşündüğümü anlatayım," dedi Atlı. "Görüyorsun, kendi kendime dedim ki: 'Tek güçlük ayaklarla ilgili: baş zaten yeterince yüksek.' Önce başımı kapının tepesine koyarım; o zaman baş yeterince yüksektir; sonra başımın üstünde dururum; o zaman da ayaklar yeterince yüksektir, görüyorsun; sonra da öbür taraftayımdır, görüyorsun."

"Evet, bu yapılınca öbür tarafta olurdunuz herhalde," dedi Alice düşünceli düşünceli, "ama sizce epey zor olmaz mı?"

"Henüz denemedim," dedi Atlı ciddiyetle, "bu yüzden kesin söyleyemem; ama korkarım biraz zor olur."

Bu fikre öyle canı sıkılmış göründü ki Alice konuyu aceleyle değiştirdi. "Ne tuhaf bir miğferiniz var!" dedi neşeyle. "O da sizin icadınız mı?"

Atlı eyerden sarkan miğferine gururla baktı. "Evet," dedi, "ama bundan daha iyisini icat ettim; bir kelle şeker gibi. Onu taktığım zamanlar attan düşersem hemen yere değerdi. Yani düşeceğim yol çok kısa olurdu, görüyorsun... Ama elbette içine düşme tehlikesi vardı. Bu bir keresinde başıma geldi; işin en kötüsü de ben yeniden çıkamadan öteki Beyaz Atlı gelip onu taktı. Kendi miğferi sanmış."

Atlı bundan öyle ciddi ciddi söz ediyordu ki Alice gülmeye cesaret edemedi. "Korkarım onun canını acıtmışsınızdır," dedi titrek bir sesle, "başının tepesinde durduğunuza göre."

"Elbette onu tekmelemek zorunda kaldım," dedi Atlı çok ciddi bir şekilde. "Sonra o da miğferi yeniden çıkardı; ama beni oradan çıkarmak saatler sürdü. Şimşek gibi çakılmıştım, biliyorsun."

"Ama o başka türlü bir çakmak," diye itiraz etti Alice.

Atlı başını salladı. "Bende her türlü çakma vardı, seni temin ederim!" dedi. Bunu söylerken heyecanla ellerini kaldırdı ve hemen eyerden yuvarlanarak derin bir hendeğe tepetaklak düştü.

Alice onu görmek için hendeğin kenarına koştu. Düşüş onu epey ürkütmüştü, çünkü Atlı bir süredir çok iyi idare ediyordu; bu sefer gerçekten yaralanmış olmasından korktu. Ama ayak tabanlarından başka bir şey göremese de onun her zamanki sesiyle konuşmaya devam ettiğini duyunca çok rahatladı. "Her türlü çakma," diye tekrarladı, "ama başka bir adamın miğferini, hem de adam içindeyken takması dikkatsizlikti."

"Baş aşağı dururken nasıl bu kadar sakin konuşmaya devam edebiliyorsunuz?" diye sordu Alice, onu ayaklarından çekip çıkarıp kıyıya bir yığın halinde yatırırken.

Atlı bu soruya şaşırmış göründü. "Bedenimin nerede olduğunun ne önemi var?" dedi. "Aklım yine aynı şekilde çalışmaya devam ediyor. Hatta ne kadar baş aşağı olursam o kadar çok yeni şey icat ederim."

"Şimdi, bu türden yaptığım en akıllıca şey," diye devam etti bir duraklamadan sonra, "et yemeği sırasında yeni bir puding icat etmekti."

"Bir sonraki yemeğe pişirilecek kadar zamanında mı?" dedi Alice. "Eh, bu kesinlikle hızlı bir işti!"

"Eh, bir sonraki yemeğe değil," dedi Atlı yavaş, düşünceli bir sesle, "hayır, kesinlikle bir sonraki yemeğe değil."

"O zaman ertesi gün olması gerekirdi. Herhalde bir akşam yemeğinde iki puding faslı olmazdı?"

"Eh, ertesi gün de değil," diye tekrarladı Atlı önceki gibi, "ertesi gün değil. Aslında," diye devam etti, başını öne eğip sesi gittikçe alçalarak, "o pudingin hiç pişirildiğine inanmıyorum! Aslında o pudingin hiçbir zaman pişirileceğine de inanmıyorum! Yine de icat etmesi çok akıllıca bir pudingti."

"Neyden yapılmasını düşünmüştünüz?" diye sordu Alice, onu neşelendirmeyi umarak, çünkü zavallı Atlı bu yüzden büsbütün kederlenmiş gibiydi.

"Kurutma kâğıdıyla başlıyordu," diye cevap verdi Atlı bir iniltiyle.

"Korkarım bu pek güzel olmazdı..."

"Tek başına pek güzel olmaz," diye araya girdi Atlı, epey hevesle, "ama başka şeylerle, örneğin barutla ve mühür mumuyla karıştırınca ne fark yarattığını bilemezsin. Burada da senden ayrılmalıyım." Ormanın sonuna tam varmışlardı.

Alice yalnızca şaşkın görünebildi: pudingi düşünüyordu.

"Üzgünsün," dedi Atlı kaygılı bir sesle, "seni avutmak için sana bir şarkı söyleyeyim."

"Çok uzun mu?" diye sordu Alice, çünkü o gün epey şiir dinlemişti.

"Uzun," dedi Atlı, "ama çok, çok güzel. Onu söylediğimi duyan herkesin ya gözleri yaşarır, ya da..."

"Ya da ne?" dedi Alice, çünkü Atlı birden durmuştu.

"Ya da yaşarmaz, biliyorsun. Şarkının adının adı 'Mezgit Gözleri.'"

"Ah, şarkının adı bu, öyle mi?" dedi Alice, ilgileniyormuş gibi hissetmeye çalışarak.

"Hayır, anlamıyorsun," dedi Atlı, biraz canı sıkılmış görünerek. "Adın adı bu. Adın kendisi aslında 'Yaşlı mı Yaşlı Adam.'"

"O zaman 'Şarkının adı bu' mu demeliydim?" diye düzeltti kendini Alice.

"Hayır, dememeliydin: o bambaşka bir şey! Şarkının adı 'Yollar ve Yöntemler': ama bu yalnızca ona verilen ad, biliyorsun!"

"Peki öyleyse şarkının kendisi ne?" dedi Alice, artık büsbütün şaşkına dönmüştü.

"Ona geliyordum," dedi Atlı. "Şarkının kendisi aslında 'Bir Kapıda Oturup': ezgisi de kendi icadım."

Bunu söyleyerek atını durdurdu ve dizginleri atın boynuna bıraktı; sonra bir eliyle yavaş yavaş tempo tutarak ve yumuşak, saf yüzünü sanki şarkısının müziğinden zevk alıyormuş gibi silik bir gülümseme aydınlatırken başladı.

Alice'in Aynanın İçinden yaptığı yolculukta gördüğü bütün tuhaf şeyler arasında en açık seçik hatırladığı hep bu oldu. Yıllar sonra bütün sahneyi, sanki daha dünmüş gibi, yeniden gözünün önüne getirebiliyordu: Atlı'nın uysal mavi gözleri ve sevecen gülümsemesi; saçlarının arasından parıldayan, zırhında onu büsbütün kamaştıran bir ışık alevi halinde parlayan batan güneş; dizginleri boynunda gevşekçe sarkarak sakin sakin dolaşan, ayaklarının dibindeki otları otlayan at; arkadaki ormanın kara gölgeleri; bütün bunları bir resim gibi içine aldı; bir eliyle gözlerini gölgeleyip bir ağaca yaslanmış, bu tuhaf ikiliyi seyrediyor ve yarı düş içinde şarkının hüzünlü ezgisini dinliyordu.

"Ama ezgi onun icadı değil," dedi kendi kendine, "bu 'Sana her şeyimi veriyorum, daha fazlasını veremem.'" Durup çok dikkatle dinledi, ama gözlerine hiç yaş gelmedi.

"Sana anlatabildiğim her şeyi anlatayım;
Anlatacak pek bir şey yok.
Yaşlı mı yaşlı bir adam gördüm,
Bir kapıda oturuyordu.
'Kimsin, yaşlı adam?' dedim.
'Hem nasıl geçinirsin?'
Cevabı da kafamdan aktı gitti
Kalburdan akan su gibi.

Dedi ki: 'Buğdayların arasında uyuyan
Kelebekleri ararım:
Onlardan koyun etli börek yapar,
Sokakta satarım.
Onları,' dedi, 'fırtınalı denizlerde
Yelken açan adamlara satarım;
İşte ekmeğimi böyle kazanırım—
Bir sadaka, lütfen.'

Ama ben insanın bıyıklarını
Yeşile boyamanın bir planını düşünüyordum,
Hem hep öyle büyük bir yelpaze kullanmanın
Ki bıyıklar görünmesin.
Böylece yaşlı adamın söylediğine
Verecek cevabım olmadığından,
'Hadi, anlat bana nasıl geçinirsin!' diye bağırdım
Ve başına bir yumruk indirdim.

Yumuşak sesiyle hikâyeyi sürdürdü:
Dedi ki: 'Yoluma giderim,
Bir dağ deresi bulunca da
Onu ateşe veririm;
Ondan da adına Rowlands'ın
Makasar Yağı dedikleri bir şey yaparlar—
Ama zahmetim için bana verdikleri
Topu topu iki buçuk kuruş.'

Ama ben insanın kendini hamurla besleyip
Böylece günden güne
Biraz daha şişmanlayarak
Yaşamanın bir yolunu düşünüyordum.
Onu iyice bir o yana bir bu yana salladım,
Yüzü mosmor olana dek:
'Hadi, anlat bana nasıl geçinirsin,' diye bağırdım,
'Hem ne iş yaparsın!'

Dedi ki: 'Parlak fundalıkların arasında
Mezgit gözleri avlarım,
Sessiz gecede onlardan
Yelek düğmeleri yaparım.
Onları altına da satmam,
Gümüş parıltılı paraya da,
Bir bakır yarım kuruşa satarım,
O da dokuz tane alır.

'Bazen tereyağlı çörek kazarım,
Ya da yengeçler için ökseli dal kurarım;
Bazen çimenli tepeciklerde
Fayton tekerlekleri ararım.
İşte böyle,' (göz kırptı)
'Servetimi kazanırım—
Hem büyük bir sevinçle içerim
Zatıâlinizin sağlığına.'

O zaman onu duydum, çünkü daha yeni
Tamamlamıştım tasarımımı:
Menai köprüsünü paslanmaktan korumak için
Onu şarapta kaynatmak.
Servetini nasıl kazandığını
Bana anlattığı için ona çok teşekkür ettim,
Ama en çok da benim yüce sağlığıma
İçmek istediği için.

Ve şimdi, bir gün kazara
Parmaklarımı tutkala sokarsam,
Ya da çılgınca bir sağ ayağı
Sol ayakkabıya sıkıştırırsam,
Ya da ayak parmağıma
Çok ağır bir şey düşürürsem,
Ağlarım, çünkü bana öyle hatırlatır ki
Bir zamanlar tanıdığım o yaşlı adamı—
Bakışı yumuşaktı, sözü ağırdı,
Saçı kardan da beyazdı,
Yüzü kargaya pek benzerdi,
Gözleri kor gibi yanardı,
Derdinden aklı başından gitmişti,
Gövdesini ileri geri sallardı,
Alçak sesle mırıl mırıl mırıldanırdı,
Sanki ağzı hamurla doluydu,
Bir manda gibi burnundan solurdu—
O yaz akşamı, çok zaman önce,
Bir kapıda oturup."

Atlı türkünün son sözlerini söylerken dizginleri topladı ve atının başını geldikleri yola çevirdi. "Yalnızca birkaç adım yolun kaldı," dedi, "tepeden aşağı ve şu küçük derenin üstünden; sonra Kraliçe olacaksın... Ama önce kalıp beni uğurlarsın, değil mi?" diye ekledi, Alice gösterdiği yöne hevesle döndüğünde. "Uzun sürmez. Yoldaki şu dönemece vardığımda bekleyip mendilini sallarsın, değil mi? Bunun bana cesaret vereceğini düşünüyorum, görüyorsun."

"Elbette beklerim," dedi Alice, "bu kadar uzağa kadar geldiğiniz için de çok teşekkür ederim; şarkı için de; çok hoşuma gitti."

"Umarım öyledir," dedi Atlı kuşkuyla, "ama sandığım kadar ağlamadın."

Böylece el sıkıştılar, sonra Atlı ağır ağır ormana doğru uzaklaştı. "Onu uğurlamak uzun sürmez, herhalde," dedi Alice kendi kendine, durup onu seyrederken. "İşte gidiyor! Her zamanki gibi tam başının üstüne! Ama oldukça kolay yeniden biniyor; atın çevresine o kadar çok şey asılı olmasından..." Böylece atın yol boyunca ağır ağır yürüyüşünü ve Atlı'nın önce bir yandan, sonra öbür yandan düşüşünü seyrederken kendi kendine konuşmaya devam etti. Dördüncü ya da beşinci düşüşten sonra Atlı dönemece vardı; Alice de ona mendilini salladı ve gözden kaybolana kadar bekledi.

"Umarım ona cesaret vermiştir," dedi, tepeden aşağı koşmak için dönerken, "ve şimdi son dere, sonra da Kraliçe olmak! Ne görkemli geliyor kulağa!" Çok az bir adım onu derenin kıyısına getirdi. "Sonunda Sekizinci Kare!" diye bağırdı, sıçrayıp karşıya geçerken,

* * *

ve dinlenmek için kendini oraya buraya serpiştirilmiş küçük çiçek tarhlarıyla süslü, yosun kadar yumuşak bir çimenliğe attı. "Ah, buraya vardığıma ne çok sevindim! Hem başımdaki bu da ne?" diye haykırdı dehşet dolu bir sesle, ellerini başının çevresine sımsıkı oturan çok ağır bir şeye götürürken.

"Ama ben fark etmeden oraya nasıl gelmiş olabilir?" dedi kendi kendine, onu çıkarıp ne olabileceğini anlamak için kucağına koyarken.

Bu altından bir taçtı.$kitap$, 1719) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 9, $kitap$IX. Kraliçe Alice$kitap$, $kitap$"Eh, bu harika!" dedi Alice. "Bu kadar çabuk Kraliçe olacağımı hiç beklemiyordum; size bir şey söyleyeyim, Majesteleri," diye devam etti sert bir sesle (kendini azarlamayı her zaman epey severdi), "çimenlerin üstünde böyle yayılıp durmanız hiç olmaz! Kraliçeler ağırbaşlı olmalı, biliyorsunuz!"

Böylece kalktı ve dolaştı; ilk başta tacın düşmesinden korktuğu için epey kaskatı; ama kendisini görecek kimse olmadığını düşünerek kendini avuttu. "Hem gerçekten Kraliçeysem," dedi yeniden otururken, "zamanla bunu pekâlâ becerebilirim."

Her şey öyle tuhaf oluyordu ki Kırmızı Kraliçe ile Beyaz Kraliçe'yi, biri bir yanında biri öbür yanında, hemen yakınında otururken bulmaya hiç şaşırmadı: oraya nasıl geldiklerini onlara sormayı çok isterdi, ama bunun pek kibarlık olmayacağından korktu. Yine de oyunun bitip bitmediğini sormakta bir sakınca olmaz, diye düşündü. "Lütfen, bana söyler misiniz..." diye başladı, çekinerek Kırmızı Kraliçe'ye bakarak.

"Sana söz verilmedikçe konuşma!" diye keskin bir sesle sözünü kesti Kraliçe.

"Ama herkes bu kurala uysaydı," dedi her zaman küçük bir tartışmaya hazır olan Alice, "siz de yalnızca size söz verildiğinde konuşsaydınız ve öteki kişi de her zaman sizin başlamanızı bekleseydi, görüyorsunuz ya, kimse hiçbir zaman hiçbir şey söylemezdi, öyle ki..."

"Saçma!" diye bağırdı Kraliçe. "Görmüyor musun, çocuk..." burada kaşlarını çatarak durdu ve bir dakika düşündükten sonra birden sohbetin konusunu değiştirdi. "'Gerçekten Kraliçeysem' derken ne demek istiyorsun? Kendine öyle demeye ne hakkın var? Gerekli sınavı geçmeden Kraliçe olamazsın, biliyorsun. Hem ne kadar çabuk başlarsak o kadar iyi."

"Ben yalnızca 'eğer' dedim!" diye yalvardı zavallı Alice acınacak bir sesle.

İki Kraliçe birbirine baktı ve Kırmızı Kraliçe hafifçe ürpererek şöyle dedi: "Yalnızca 'eğer' dediğini söylüyor..."

"Ama bundan çok daha fazlasını söyledi!" diye inledi Beyaz Kraliçe, ellerini ovuşturarak. "Ah, bundan çok çok daha fazlasını!"

"Gerçekten öyle yaptın, biliyorsun," dedi Kırmızı Kraliçe Alice'e. "Her zaman doğruyu söyle; konuşmadan önce düşün; sonra da yaz."

"Eminim demek istemedim ki..." diye başlıyordu Alice, ama Kırmızı Kraliçe sabırsızca sözünü kesti.

"İşte benim yakındığım da bu! Bir şey demek istemeliydin! Bir anlamı olmayan çocuğun ne faydası olur sanıyorsun? Bir şakanın bile bir anlamı olmalı; bir çocuk da bir şakadan daha önemlidir, umarım. Bunu iki elinle denesen bile inkâr edemezsin."

"Ben şeyleri ellerimle inkâr etmem," diye itiraz etti Alice.

"Kimse ettiğini söylemedi," dedi Kırmızı Kraliçe. "Denesen edemezsin dedim."

"O öyle bir ruh halinde ki," dedi Beyaz Kraliçe, "bir şeyi inkâr etmek istiyor; yalnızca neyi inkâr edeceğini bilmiyor!"

"Çirkin, huysuz bir mizaç," dedi Kırmızı Kraliçe; sonra bir iki dakika rahatsız edici bir sessizlik oldu.

Kırmızı Kraliçe sessizliği Beyaz Kraliçe'ye şöyle diyerek bozdu: "Seni bu öğleden sonra Alice'in akşam yemeği davetine davet ediyorum."

Beyaz Kraliçe cılız bir gülümsemeyle, "Ben de seni davet ediyorum," dedi.

"Bir davet vereceğimden hiç haberim yoktu," dedi Alice, "ama verilecekse konukları benim davet etmem gerekir, sanırım."

"Sana bunu yapma fırsatı verdik," dedi Kırmızı Kraliçe, "ama herhalde henüz pek görgü dersi almadın?"

"Görgü derslerde öğretilmez," dedi Alice. "Derslerde hesap yapmayı ve onun gibi şeyleri öğretirler."

"Toplama yapabilir misin?" diye sordu Beyaz Kraliçe. "Bir artı bir artı bir artı bir artı bir artı bir artı bir artı bir artı bir artı bir kaç eder?"

"Bilmiyorum," dedi Alice. "Saymayı şaşırdım."

"Toplama yapamıyor," diye araya girdi Kırmızı Kraliçe. "Çıkarma yapabilir misin? Sekizden dokuzu çıkar."

"Sekizden dokuzu çıkaramam, biliyorsunuz," diye cevap verdi Alice hemen, "ama..."

"Çıkarma yapamıyor," dedi Beyaz Kraliçe. "Bölme yapabilir misin? Bir somunu bir bıçağa böl; bunun cevabı ne?"

"Herhalde..." diye başlıyordu Alice, ama Kırmızı Kraliçe onun yerine cevap verdi. "Tereyağlı ekmek, elbette. Bir çıkarma daha dene. Bir köpekten bir kemiği çıkar: geriye ne kalır?"

Alice düşündü. "Kemiği alırsam elbette kemik kalmaz; köpek de kalmaz, beni ısırmaya gelir; ben de kalmam, eminim!"

"Yani sence geriye hiçbir şey kalmaz mı?" dedi Kırmızı Kraliçe.

"Bence cevap bu."

"Her zamanki gibi yanlış," dedi Kırmızı Kraliçe, "köpeğin sabrı kalır."

"Ama nasıl olduğunu anlamıyorum..."

"E, bak bakalım!" diye bağırdı Kırmızı Kraliçe. "Köpek sabrını yitirir, değil mi?"

"Belki yitirir," diye cevap verdi Alice dikkatle.

"O zaman köpek gidince sabrı geride kalır!" diye haykırdı Kraliçe zafer kazanmış gibi.

Alice olabildiğince ciddi bir sesle, "Farklı yönlere gidebilirler," dedi. Ama kendi kendine şöyle düşünmekten alamadı: "Ne korkunç saçmalıklar konuşuyoruz!"

"Hiç hesap yapamıyor!" dedi Kraliçeler hep birlikte, büyük bir vurguyla.

"Siz hesap yapabiliyor musunuz?" dedi Alice, birden Beyaz Kraliçe'ye dönerek, çünkü bu kadar çok kusur bulunmasından hoşlanmıyordu.

Kraliçe soluğu kesildi ve gözlerini kapadı. "Toplama yapabilirim," dedi, "bana zaman verirsen; ama çıkarmayı hiçbir koşulda yapamam!"

"Alfabeni elbette biliyorsundur?" dedi Kırmızı Kraliçe.

"Elbette biliyorum," dedi Alice.

"Ben de," diye fısıldadı Beyaz Kraliçe, "sık sık birlikte tekrarlarız, canım. Hem sana bir sır vereyim: tek harfli sözcükleri okuyabiliyorum! Harika değil mi? Ama cesaretin kırılmasın. Zamanla sen de oraya varırsın."

Burada Kırmızı Kraliçe yeniden başladı. "Faydalı sorulara cevap verebilir misin?" dedi. "Ekmek nasıl yapılır?"

"Onu biliyorum!" diye bağırdı Alice hevesle. "Biraz un alırsınız..."

"Unu nereden toplarsın?" diye sordu Beyaz Kraliçe. "Bahçeden mi, yoksa çalılıklardan mı?"

"Şey, hiç toplanmaz ki," diye açıkladı Alice, "öğütülür..."

"Kaç tane öğüt?" dedi Beyaz Kraliçe. "Bu kadar çok şeyi atlamamalısın."

"Başını yelpazeleyin!" diye kaygıyla araya girdi Kırmızı Kraliçe. "Bu kadar düşünmekten ateşlenecek." Böylece işe koyuldular ve onu yaprak demetleriyle yelpazelediler; sonunda saçlarını öyle uçuşturdu ki Alice bırakmaları için yalvarmak zorunda kaldı.

"Şimdi yine iyi," dedi Kırmızı Kraliçe. "Yabancı dil biliyor musun? 'Hıdı mıdı'nın Fransızcası ne?"

"'Hıdı mıdı' Türkçe değil ki," diye cevap verdi Alice ciddiyetle.

"Kim Türkçe olduğunu söyledi ki?" dedi Kırmızı Kraliçe.

Alice bu sefer güçlükten bir çıkış yolu gördüğünü düşündü. "'Hıdı mıdı'nın hangi dil olduğunu söylerseniz Fransızcasını söylerim!" diye haykırdı zafer kazanmış gibi.

Ama Kırmızı Kraliçe epey kaskatı bir şekilde dikleşti ve "Kraliçeler asla pazarlık yapmaz," dedi.

"Keşke Kraliçeler asla soru da sormasa," diye düşündü Alice kendi kendine.

"Kavga etmeyelim," dedi Beyaz Kraliçe kaygılı bir sesle. "Şimşeğin sebebi nedir?"

"Şimşeğin sebebi," dedi Alice çok kararlı bir şekilde, çünkü bundan büsbütün emin olduğunu hissediyordu, "gök gürültüsüdür... hayır, hayır!" diye düzeltti kendini aceleyle. "Tersini demek istedim."

"Düzeltmek için çok geç," dedi Kırmızı Kraliçe, "bir şeyi bir kez söyledin mi o sabitlenir, sonuçlarına da katlanmalısın."

"Bu bana şunu hatırlattı..." dedi Beyaz Kraliçe, aşağı bakıp ellerini tedirginlikle kenetleyip açarak, "geçen salı öyle bir fırtına oldu ki... yani son salılar takımından birinde, biliyorsun."

Alice şaşırdı. "Bizim ülkemizde," dedi, "bir seferde yalnızca bir gün olur."

Kırmızı Kraliçe şöyle dedi: "Bu işleri yapmanın pek cılız, pek zavallı bir yolu. Burada ise günlerimiz ve gecelerimiz çoğunlukla ikişer üçer gelir, bazen kışın bir seferde beş gece birden alırız; sıcak tutsun diye, biliyorsun."

"Beş gece bir geceden daha mı sıcak, öyleyse?" diye sormaya cesaret etti Alice.

"Beş kat daha sıcak, elbette."

"Ama aynı kurala göre beş kat daha soğuk da olmalılar..."

"Aynen öyle!" diye bağırdı Kırmızı Kraliçe. "Beş kat daha sıcak, beş kat daha soğuk; tıpkı benim senden beş kat daha zengin, beş kat daha akıllı olmam gibi!"

Alice iç çekti ve vazgeçti. "Tıpkı cevabı olmayan bir bilmece gibi!" diye düşündü.

"Humpty Dumpty de gördü," diye devam etti Beyaz Kraliçe alçak bir sesle, daha çok kendi kendine konuşuyormuş gibi. "Elinde bir tirbuşonla kapıya geldi..."

"Ne istiyordu?" dedi Kırmızı Kraliçe.

"İçeri gireceğini söyledi," diye devam etti Beyaz Kraliçe, "çünkü bir suaygırı arıyormuş. Oysa o sabah evde öyle bir şey yoktu."

"Genellikle olur mu?" diye sordu Alice şaşkın bir sesle.

"Eh, yalnızca perşembeleri," dedi Kraliçe.

"Ne için geldiğini biliyorum," dedi Alice, "balıkları cezalandırmak istiyordu, çünkü..."

Burada Beyaz Kraliçe yeniden başladı. "Öyle bir fırtınaydı ki, düşünemezsin!" ("O hiç düşünemezdi zaten, biliyorsun," dedi Kırmızı Kraliçe.) "Çatının bir kısmı uçtu, içeri bir sürü gök gürültüsü girdi; kocaman topaklar halinde odanın içinde yuvarlanıp durdu, masaları ve öteki şeyleri devirdi; sonunda öyle korktum ki kendi adımı hatırlayamadım!"

Alice kendi kendine düşündü: "Bir kazanın ortasında adımı hatırlamaya hiç çalışmazdım! Bunun ne faydası olurdu ki?" Ama zavallı Kraliçe'nin gönlünü kırmaktan korkarak bunu yüksek sesle söylemedi.

"Majesteleri onu bağışlamalı," dedi Kırmızı Kraliçe Alice'e, Beyaz Kraliçe'nin bir elini kendi eline alıp usulca okşayarak, "iyi niyetlidir, ama genel bir kural olarak aptalca şeyler söylemekten kendini alamaz."

Beyaz Kraliçe çekinerek Alice'e baktı; Alice de nazik bir şey söylemesi gerektiğini hissetti, ama o an gerçekten hiçbir şey düşünemedi.

"Hiçbir zaman gerçekten iyi yetiştirilmedi," diye devam etti Kırmızı Kraliçe, "ama ne kadar iyi huylu olması şaşılacak şey! Başını okşa da ne kadar sevineceğini gör!" Ama bu Alice'in cesaretinin yetmeyeceği bir şeydi.

"Biraz şefkat, bir de saçlarını bigudiye sarmak, onun üstünde mucizeler yaratır..."

Beyaz Kraliçe derin bir iç çekti ve başını Alice'in omzuna koydu. "Öyle uykum var ki!" diye inledi.

"Yoruldu, zavallıcık!" dedi Kırmızı Kraliçe. "Saçını düzelt, ona gece takkeni ödünç ver ve ona yatıştırıcı bir ninni söyle."

"Yanımda gece takkesi yok," dedi Alice, ilk talimata uymaya çalışırken, "hem hiç yatıştırıcı ninni bilmiyorum."

"O zaman kendim yapmalıyım," dedi Kırmızı Kraliçe ve başladı:

"Uyu, hanımcık, Alice'in kucağında!
Ziyafet hazır olana dek bir şekerleme vaktimiz var:
Ziyafet bitince baloya gideriz—
Kırmızı Kraliçe, Beyaz Kraliçe, Alice, hepimiz!"

"Şimdi sözlerini bildiğine göre," diye ekledi, başını Alice'in öbür omzuna koyarken, "bana baştan sona söyleyiver. Benim de uykum geliyor." Bir sonraki anda iki Kraliçe de mışıl mışıl uyuyor ve yüksek sesle horluyordu.

"Ne yapacağım?" diye haykırdı Alice, büyük bir şaşkınlık içinde çevresine bakınarak; önce bir yuvarlak baş, sonra öteki omzundan kayıp kucağına ağır bir yumru gibi düştü. "Daha önce hiç kimsenin aynı anda uyuyan iki Kraliçe'ye bakmak zorunda kaldığını sanmıyorum! Hayır, bütün İngiltere Tarihi'nde bile; olamazdı da, biliyorsun, çünkü hiçbir zaman bir seferde birden fazla Kraliçe olmadı. Hadi uyanın, sizi ağır şeyler!" diye devam etti sabırsız bir sesle; ama yumuşak bir horlamadan başka cevap gelmedi.

Horlama her dakika daha belirginleşti ve daha çok bir ezgiye benzemeye başladı: sonunda sözcükleri bile seçebildi; öyle hevesle dinledi ki iki büyük baş birden kucağından yok olduğunda onları pek aramadı bile.

Üstünde büyük harflerle KRALİÇE ALICE yazan kemerli bir kapının önünde duruyordu; kemerin iki yanında birer çan kolu vardı; birinin üstünde "Konuk Çanı", öbürünün üstünde "Hizmetçi Çanı" yazıyordu.

"Şarkı bitene kadar bekleyeceğim," diye düşündü Alice, "sonra da şeyi... şeyi çalacağım... hangi çanı çalmalıyım?" diye devam etti, adlara çok şaşırarak. "Ben konuk değilim, hizmetçi de değilim. Üstünde 'Kraliçe' yazan bir tane olmalıydı, biliyorsun..."

Tam o sırada kapı biraz aralandı ve uzun gagalı bir yaratık bir an başını dışarı uzatıp "Gelecek haftadan sonraki haftaya kadar giriş yok!" dedi ve kapıyı bir gürültüyle yeniden kapadı.

Alice uzun süre boşuna kapıyı vurup çanı çaldı; ama sonunda bir ağacın altında oturan çok yaşlı bir Kurbağa kalktı ve aksaya aksaya yavaşça ona doğru geldi: parlak sarılar giymişti, ayağında da kocaman çizmeler vardı.

"Ne var yine?" dedi Kurbağa derin, boğuk bir fısıltıyla.

Alice kim olursa olsun kusur bulmaya hazır halde döndü. "Kapıya bakmak görevi olan hizmetçi nerede?" diye başladı öfkeyle.

"Hangi kapıya?" dedi Kurbağa.

Alice onun konuşmasındaki ağır, uzatmalı tavırdan neredeyse sinirden tepinecekti. "Bu kapıya, elbette!"

Kurbağa bir dakika kocaman, donuk gözleriyle kapıya baktı: sonra daha da yaklaştı ve sanki boyanın çıkıp çıkmayacağını deniyormuş gibi başparmağıyla ovuşturdu; sonra Alice'e baktı.

"Kapıya bakmak mı?" dedi. "İşte baktım. Ne istiyormuş ki?" Öyle boğuk konuşuyordu ki Alice onu zar zor duyabiliyordu.

"Ne demek istediğinizi anlamıyorum," dedi.

"Türkçe konuşuyom, di mi?" diye devam etti Kurbağa. "Yoksa sağır mısın? Senden ne istedi?"

"Hiçbir şey!" dedi Alice sabırsızca. "Ben onu çalıp duruyordum!"

"Yapmamalı, yapmamalı..." diye mırıldandı Kurbağa. "Kızdırıyon onu, biliyon." Sonra gidip kocaman ayaklarından biriyle kapıya bir tekme attı. "Sen onu rahat bırak," diye soludu, aksaya aksaya ağacına dönerken, "o da seni rahat bırakır, biliyon."

Tam o anda kapı ardına kadar açıldı ve tiz bir sesin şarkı söylediği duyuldu:

"Ayna dünyasına Alice dedi ki:
'Elimde asam, başımda tacım var;
Ayna yaratıkları, kim olursa olsun,
Gelsin, Kırmızı Kraliçe, Beyaz Kraliçe ve benimle yemek yesin!'"

Yüzlerce ses de nakarata katıldı:

"Doldurun kadehleri olabildiğince çabuk,
Masaya düğme ve kepek serpin:
Kahveye kedi, çaya fare koyun—
Kraliçe Alice'i otuz kere üç alkışla karşılayın!"

Ardından karmakarışık bir alkış gürültüsü geldi; Alice de kendi kendine düşündü: "Otuz kere üç doksan eder. Acaba sayan biri var mı?" Bir dakika içinde yeniden sessizlik oldu ve aynı tiz ses bir dörtlük daha söyledi:

"'Ey Ayna yaratıkları,' dedi Alice, 'yaklaşın!
Beni görmek bir şeref, duymak bir lütuftur:
Kırmızı Kraliçe, Beyaz Kraliçe ve benimle
Akşam yemeği ve çay, yüce bir ayrıcalıktır!'"

Sonra nakarat yine geldi:

"Doldurun kadehleri pekmezle, mürekkeple,
Ya da içmesi hoş başka ne varsa;
Elma şarabına kum, şaraba yün karıştırın—
Kraliçe Alice'i doksan kere dokuz alkışla karşılayın!"

"Doksan kere dokuz!" diye tekrarladı Alice umutsuzca. "Ah, bu asla bitmez! Hemen içeri girsem iyi olacak..." Ve içeri girdi; göründüğü anda ölüm sessizliği oldu.

Alice büyük salonda yürürken masa boyunca tedirgin tedirgin göz gezdirdi ve her türden elli kadar konuk olduğunu fark etti: bazıları hayvan, bazıları kuştu; aralarında birkaç çiçek bile vardı. "Davet edilmeyi beklemeden geldiklerine sevindim," diye düşündü, "kimleri davet etmem gerektiğini asla bilemezdim!"

Masanın başında üç sandalye vardı; Kırmızı ve Beyaz Kraliçeler ikisine çoktan oturmuştu, ama ortadaki boştu. Alice oraya oturdu; sessizlikten epey rahatsızdı ve birinin konuşmasını özlemle bekliyordu.

Sonunda Kırmızı Kraliçe başladı. "Çorbayı ve balığı kaçırdın," dedi. "Eti getirin!" Garsonlar da Alice'in önüne bir koyun budu koydular; Alice de daha önce hiç but kesmek zorunda kalmadığı için ona epey kaygıyla baktı.

"Biraz çekingen görünüyorsun; seni şu koyun buduyla tanıştırayım," dedi Kırmızı Kraliçe. "Alice, Koyun Budu; Koyun Budu, Alice." Koyun budu tabağın içinde kalktı ve Alice'e hafifçe eğilerek selam verdi; Alice de korksun mu eğlensin mi bilemeden selama karşılık verdi.

"Size bir dilim verebilir miyim?" dedi, bıçağı ve çatalı alıp bir Kraliçe'ye bir ötekine bakarak.

"Kesinlikle hayır," dedi Kırmızı Kraliçe çok kararlı bir şekilde, "tanıştırıldığın birini kesmek görgü kurallarına aykırıdır. Eti kaldırın!" Garsonlar da onu götürdüler ve yerine kocaman bir üzümlü puding getirdiler.

"Lütfen pudingle tanıştırılmayayım," dedi Alice epey aceleyle, "yoksa hiç yemek yiyemeyeceğiz. Size biraz verebilir miyim?"

Ama Kırmızı Kraliçe somurttu ve homurdandı: "Puding, Alice; Alice, Puding. Pudingi kaldırın!" Garsonlar da onu öyle çabuk götürdüler ki Alice selamını karşılayamadı.

Ama Alice yalnızca Kırmızı Kraliçe'nin emir vermesi için bir sebep göremedi; bu yüzden bir deneme olarak, "Garson! Pudingi geri getir!" diye seslendi; puding de bir hokkabazlık numarası gibi bir anda yeniden oradaydı. Öyle büyüktü ki koyun budunda olduğu gibi ona karşı da biraz çekingen hissetmekten kendini alamadı; ama büyük bir çabayla çekingenliğini yendi, bir dilim kesti ve Kırmızı Kraliçe'ye uzattı.

"Ne küstahlık!" dedi Puding. "Ben senden bir dilim kesseydim nasıl hoşuna giderdi acaba, seni yaratık!"

Kalın, iç yağı gibi bir sesle konuşuyordu; Alice de cevap olarak tek söz söyleyemedi: yalnızca oturup ona bakabiliyor ve soluğu kesiliyordu.

"Bir şey söyle," dedi Kırmızı Kraliçe, "bütün sohbeti pudinge bırakmak gülünç!"

"Biliyor musunuz, bugün bana o kadar çok şiir okundu ki," diye başladı Alice; dudaklarını açtığı anda ölüm sessizliği olduğunu ve bütün gözlerin ona dikildiğini görünce biraz korkmuştu, "hem bence çok tuhaf bir şey: her şiir şu ya da bu şekilde balıklarla ilgiliydi. Buralarda neden balıklara bu kadar düşkün olduklarını biliyor musunuz?"

Kırmızı Kraliçe'ye konuşmuştu; onun cevabı ise biraz konunun dışındaydı. "Balıklara gelince," dedi, çok yavaş ve ağırbaşlı bir şekilde, ağzını Alice'in kulağına yaklaştırarak, "Beyaz Majesteleri çok güzel bir bilmece bilir; baştan sona şiir; baştan sona balıklarla ilgili. Okusun mu?"

"Kırmızı Majesteleri bundan söz ederek çok incelik gösteriyor," diye mırıldandı Beyaz Kraliçe Alice'in öbür kulağına, bir güvercinin kuğuldamasına benzeyen bir sesle. "Ne büyük bir zevk olurdu! Okuyabilir miyim?"

"Lütfen okuyun," dedi Alice çok kibarca.

Beyaz Kraliçe sevinçle güldü ve Alice'in yanağını okşadı. Sonra başladı:

"'Önce balık tutulmalı.'
Bu kolay: bir bebek bile tutabilirdi, sanırım.
'Sonra balık satın alınmalı.'
Bu kolay: bir kuruş bile ona yeterdi, sanırım.

'Şimdi pişir bana balığı!'
Bu kolay, bir dakikadan fazla sürmez.
'Bir tabakta yatsın!'
Bu kolay, çünkü zaten içinde.

'Getir buraya! Yiyeyim!'
Böyle bir tabağı masaya koymak kolay.
'Kaldır tabağın kapağını!'
Ah, bu öyle zor ki korkarım yapamam!

Çünkü onu tutkal gibi tutuyor;
Kapağı tabağa tutuyor, o ortada yatarken:
Hangisini yapmak daha kolay,
Balığın kapağını açmak mı, bilmecenin kapağını mı?"

"Bir dakika düşün, sonra tahmin et," dedi Kırmızı Kraliçe. "Bu arada senin sağlığına içeceğiz; Kraliçe Alice'in sağlığına!" diye çığlık attı avazı çıktığı kadar; bütün konuklar da hemen içmeye başladılar; hem de çok tuhaf bir biçimde içtiler: bazıları kadehlerini mum söndürücü gibi başlarının üstüne koydu ve yüzlerinden süzülen her şeyi içti; bazıları sürahileri devirdi ve şarabı masanın kenarlarından akarken içti; içlerinden üçü (kangurulara benziyorlardı) koyun kızartması tabağına tırmandı ve sosu hevesle yalamaya başladı; "tıpkı yalaktaki domuzlar gibi!" diye düşündü Alice.

"Güzel bir konuşmayla teşekkür etmelisin," dedi Kırmızı Kraliçe, konuşurken Alice'e kaşlarını çatarak.

"Sana destek olmalıyız, biliyorsun," diye fısıldadı Beyaz Kraliçe, Alice bunu yapmak için çok itaatkâr ama biraz korkmuş bir halde kalkarken.

"Çok teşekkür ederim," diye fısıldadı Alice karşılık olarak, "ama onsuz da pekâlâ yapabilirim."

"Bu hiç de yakışık almazdı," dedi Kırmızı Kraliçe çok kararlı bir şekilde; bu yüzden Alice buna iyi bir yüzle katlanmaya çalıştı.

("Hem öyle itiyorlardı ki!" dedi sonradan, ziyafetin hikâyesini ablasına anlatırken. "Beni yassılaştırmak istediklerini sanırdın!")

Aslında konuşmasını yaparken yerinde durması epey zordu: iki Kraliçe, biri bir yanından biri öbür yanından, onu öyle itiyordu ki neredeyse havaya kaldırıyorlardı: "Teşekkür etmek için ayağa kalkıyorum..." diye başladı Alice; ve konuşurken gerçekten de birkaç santim yükseldi; ama masanın kenarına tutundu ve kendini yeniden aşağı çekmeyi başardı.

"Kendine dikkat et!" diye çığlık attı Beyaz Kraliçe, iki eliyle Alice'in saçını yakalayarak. "Bir şey olacak!"

Ve sonra (Alice'in sonradan anlattığına göre) bir anda her türlü şey oldu. Mumların hepsi tavana kadar uzadı; tepelerinde havai fişekler olan bir saz tarhına benziyorlardı. Şişelere gelince, her biri bir çift tabak aldı, aceleyle onları kanat olarak taktı ve böylece çatallar da bacak olarak her yöne kanat çırpıp uçmaya başladı: "hem çok da kuşlara benziyorlar," diye düşündü Alice kendi kendine, başlayan korkunç karışıklıkta elinden geldiğince.

Tam o anda yanında boğuk bir kahkaha duydu ve Beyaz Kraliçe'ye ne olduğunu görmek için döndü; ama Kraliçe'nin yerine sandalyede koyun budu oturuyordu. "İşte buradayım!" diye bağırdı çorba kâsesinden bir ses; Alice yine döndü ve Kraliçe'nin geniş, iyi huylu yüzünün bir an kâsenin kenarından ona sırıttığını, sonra çorbanın içinde kaybolduğunu görmeye ancak yetişti.

Kaybedecek bir an bile yoktu. Konuklardan birkaçı şimdiden tabakların içine uzanmıştı, çorba kepçesi de masa boyunca Alice'in sandalyesine doğru yürüyor ve yolundan çekilmesi için ona sabırsızca işaret ediyordu.

"Buna daha fazla dayanamam!" diye bağırdı, ayağa fırlayıp masa örtüsünü iki eliyle yakalarken: iyi bir çekiş ve tabaklar, kâseler, konuklar ve mumlar yerde bir yığın halinde gürültüyle birlikte yıkıldı.

"Size gelince," diye devam etti, bütün yaramazlığın sebebi saydığı Kırmızı Kraliçe'ye öfkeyle dönerek; ama Kraliçe artık yanında değildi; birden küçük bir bebek boyuna kadar küçülmüştü ve şimdi masanın üstünde, arkasında sürüklenen kendi şalının peşinde neşeyle dönüp dönüp koşuyordu.

Başka herhangi bir zaman Alice buna şaşırırdı, ama şimdi herhangi bir şeye şaşıramayacak kadar heyecanlıydı. "Size gelince," diye tekrarladı, tam masaya yeni konmuş bir şişenin üstünden atlarken küçük yaratığı yakalayarak, "sizi sarsa sarsa kedi yavrusuna çevireceğim, işte öyle!"$kitap$, 1876) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 10, $kitap$X. Sarsılış · Uyanış$kitap$, $kitap$Bunu söylerken onu masadan aldı ve var gücüyle ileri geri sarstı.

Kırmızı Kraliçe hiç karşı koymadı; yalnızca yüzü çok küçüldü, gözleri de kocaman ve yemyeşil oldu: Alice onu sarsmaya devam ettikçe de gittikçe kısaldı... şişmanladı... yumuşadı... yuvarlaklaştı... ve...

UYANIŞ

...ve sonunda gerçekten de bir kedi yavrusuydu.$kitap$, 28) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('looking-glass', 'tr', 11, $kitap$XII. Rüyayı Kim Gördü?$kitap$, $kitap$"Kırmızı Majesteleri bu kadar yüksek sesle mırlamamalı," dedi Alice, gözlerini ovuşturarak ve kedi yavrusuna saygıyla, ama biraz da sertlikle seslenerek. "Beni ah, öyle güzel bir rüyadan uyandırdın ki! Hem sen de benimleydin, Pisicik; bütün Ayna dünyası boyunca. Bunu biliyor muydun, canım?"

Kedi yavrularının çok sıkıntı verici bir huyu vardır (Alice bunu bir keresinde söylemişti): onlara ne derseniz deyin, hep mırlarlar. "Keşke 'evet' için mırlasalar, 'hayır' için miyavlasalar, ya da öyle bir kural olsa," demişti, "o zaman insan bir sohbeti sürdürebilirdi! Ama hep aynı şeyi söyleyen biriyle nasıl konuşabilirsin ki?"

Bu sefer de yavru yalnızca mırladı: 'evet' mi 'hayır' mı demek istediğini tahmin etmek olanaksızdı.

Bunun üzerine Alice Kırmızı Kraliçe'yi bulana kadar masanın üstündeki satranç taşlarının arasını aradı: sonra ocak önündeki halının üstüne diz çöktü ve yavruyla Kraliçe'yi birbirlerine bakacak şekilde koydu. "Hadi bakalım, Pisicik!" diye bağırdı, zafer kazanmış gibi el çırparak. "İtiraf et, işte buna dönüşmüştün!"

("Ama ona bakmadı," dedi sonradan, olanları ablasına anlatırken, "başını çevirdi ve onu görmüyormuş gibi yaptı; ama biraz utanmış görünüyordu, o yüzden bence Kırmızı Kraliçe o olmalı.")

"Biraz daha dik otur, canım!" diye bağırdı Alice neşeli bir kahkahayla. "Hem ne... ne mırlayacağını düşünürken reverans yap. Zaman kazandırır, unutma!" Ve onu kucağına alıp küçük bir öpücük kondurdu, "yalnızca bir Kırmızı Kraliçe olmuş olmasının şerefine."

"Kartopu, sevgilim!" diye devam etti, omzunun üstünden hâlâ sabırla yıkanmaya katlanan Beyaz Yavruya bakarak, "acaba Dinah Beyaz Majestelerinle ne zaman işini bitirecek? Rüyamda o kadar dağınık olmanın sebebi bu olmalı. Dinah! Bir Beyaz Kraliçe'yi ovaladığını biliyor musun? Gerçekten, bu senin için çok saygısızca!

"Peki Dinah neye dönüştü acaba?" diye gevezelik etmeyi sürdürdü, yavruları seyretmek için bir dirseğini halıya dayayıp çenesini eline koyarak rahatça yerleşirken. "Söyle bana Dinah, sen Humpty Dumpty'ye mi dönüştün? Bence öyle; ama şimdilik bunu arkadaşlarına söylemesen iyi olur, çünkü emin değilim.

"Bu arada, Pisicik, rüyamda gerçekten benimle olsaydın çok hoşuna gidecek bir şey vardı: bana o kadar çok şiir okundu ki, hepsi de balıklarla ilgili! Yarın sabah sana gerçek bir ziyafet var. Sen kahvaltını yerken bütün süre boyunca sana 'Mors ile Marangoz'u okuyacağım; sen de onların istiridye olduğunu hayal edersin, canım!

"Şimdi Pisicik, bütün bu rüyayı kimin gördüğünü düşünelim. Bu ciddi bir soru, canım, sen de patini öyle yalayıp durmamalısın; sanki Dinah bu sabah seni yıkamamış gibi! Görüyorsun, Pisicik, ya ben olmalıyım ya da Kırmızı Kral. O elbette benim rüyamın bir parçasıydı; ama ben de onun rüyasının bir parçasıydım! Kırmızı Kral mıydı, Pisicik? Sen onun karısıydın, canım, o yüzden bilmen gerek. Ah, Pisicik, hadi bunu çözmeye yardım et! Eminim patin bekleyebilir!" Ama sinir bozucu yavru yalnızca öbür patisine başladı ve soruyu duymamış gibi yaptı.

Sizce hangisiydi?

Güneşli bir göğün altında bir kayık,
Düşler içinde ağır ağır süzülür
Bir temmuz akşamında—

Üç çocuk sokulmuş yanı başına,
Hevesli gözler, istekli kulaklar,
Basit bir masalı dinlemekten mutlu—

Çoktan soldu o güneşli gök:
Yankılar silinir, anılar ölür:
Güz ayazları öldürdü temmuzu.

Yine de bir hayal gibi peşimde o,
Uyanık gözlerin hiç görmediği
Göklerin altında dolaşan Alice.

Masalı dinlemek için çocuklar yine,
Hevesli gözler, istekli kulaklar,
Sevgiyle sokulacak yanı başına.

Bir Harikalar Diyarı'nda yatarlar,
Günler geçip giderken düş görürler,
Yazlar ölürken düş görürler:

Hep akıntıyla sürüklenerek—
Altın ışıltıda oyalanarak—
Hayat, bir düşten başka nedir ki?

SON.$kitap$, 320) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- jungle-book [en, tr]
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('jungle-book', $kitap$Rudyard Kipling$kitap$, array['klasik', 'oyku']::text[], '#1A3A24', '#E8F4EA', null, $kitap${"tr": "Kurtların büyüttüğü insan yavrusu Mowgli'nin, bilge ayı Baloo'nun, kara panter Bagheera'nın ve kaplan Shere Khan'ın hikâyeleri; yanında Beyaz Fok, Rikki-Tikki-Tavi ve Fillerin Toomai'si. Yedi öykü ve şarkılarıyla tam metin.", "en": "The stories of Mowgli, the man-cub raised by wolves, with Baloo, Bagheera and Shere Khan — plus The White Seal, Rikki-Tikki-Tavi and Toomai of the Elephants. All seven stories with their songs.", "uz": "Bo‘rilar boqib olgan odam bolasi Maugli, dono ayiq Balu, qora qoplon Bagira va yo‘lbars Sherxon haqidagi hikoyalar; shuningdek Oq tyulen, Rikki-Tikki-Tavi va Fillar Tumaysi. Yetti hikoya va qo‘shiqlari bilan to‘liq matn."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('jungle-book', 'en', $kitap$The Jungle Book$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'jungle-book' and lang = 'en' and idx >= 7;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jungle-book', 'en', 0, $kitap$Mowgli’s Brothers$kitap$, $kitap$It was seven o’clock of a very warm evening in the Seeonee hills when Father Wolf woke up from his day’s rest, scratched himself, yawned, and spread out his paws one after the other to get rid of the sleepy feeling in the tips. Mother Wolf lay with her big gray nose dropped across her four tumbling, squealing cubs, and the moon shone into the mouth of the cave where they all lived. “Augrh!” said Father Wolf, “it is time to hunt again”; and he was going to spring downhill when a little shadow with a bushy tail crossed the threshold and whined: “Good luck go with you, O Chief of the Wolves; and good luck and strong white teeth go with the noble children, that they may never forget the hungry in this world.”

It was the jackal⁠—Tabaqui, the Dish-licker⁠—and the wolves of India despise Tabaqui because he runs about making mischief, and telling tales, and eating rags and pieces of leather from the village rubbish-heaps. They are afraid of him too, because Tabaqui, more than anyone else in the jungle, is apt to go mad, and then he forgets that he was ever afraid of anyone, and runs through the forest biting everything in his way. Even the tiger hides when little Tabaqui goes mad, for madness is the most disgraceful thing that can overtake a wild creature. We call it hydrophobia, but they call it dewanee⁠—the madness⁠—and run.

“Enter, then, and look,” said Father Wolf, stiffly; “but there is no food here.”

“For a wolf, no,” said Tabaqui; “but for so mean a person as myself a dry bone is a good feast. Who are we, the Gidur-log [the Jackal People], to pick and choose?” He scuttled to the back of the cave, where he found the bone of a buck with some meat on it, and sat cracking the end merrily.

“All thanks for this good meal,” he said, licking his lips. “How beautiful are the noble children! How large are their eyes! And so young too! Indeed, indeed, I might have remembered that the children of kings are men from the beginning.”

Now, Tabaqui knew as well as anyone else that there is nothing so unlucky as to compliment children to their faces; and it pleased him to see Mother and Father Wolf look uncomfortable.

Tabaqui sat still, rejoicing in the mischief that he had made, and then he said spitefully:

“Shere Khan, the Big One, has shifted his hunting-grounds. He will hunt among these hills during the next moon, so he has told me.”

Shere Khan was the tiger who lived near the Waingunga River, twenty miles away.

“He has no right!” Father Wolf began angrily. “By the Law of the Jungle he has no right to change his quarters without fair warning. He will frighten every head of game within ten miles; and I⁠—I have to kill for two, these days.”

“His mother did not call him Lungri [the Lame One] for nothing,” said Mother Wolf, quietly. “He has been lame in one foot from his birth. That is why he has only killed cattle. Now the villagers of the Waingunga are angry with him, and he has come here to make our villagers angry. They will scour the jungle for him when he is far away, and we and our children must run when the grass is set alight. Indeed, we are very grateful to Shere Khan!”

“Shall I tell him of your gratitude?” said Tabaqui.

“Out!” snapped Father Wolf. “Out, and hunt with thy master. Thou hast done harm enough for one night.”

“I go,” said Tabaqui, quietly. “Ye can hear Shere Khan below in the thickets. I might have saved myself the message.”

Father Wolf listened, and in the dark valley that ran down to a little river, he heard the dry, angry, snarly, singsong whine of a tiger who has caught nothing and does not care if all the jungle knows it.

“The fool!” said Father Wolf. “To begin a night’s work with that noise! Does he think that our buck are like his fat Waingunga bullocks?”

“H’sh! It is neither bullock nor buck that he hunts tonight,” said Mother Wolf; “it is Man.” The whine had changed to a sort of humming purr that seemed to roll from every quarter of the compass. It was the noise that bewilders woodcutters, and gipsies sleeping in the open, and makes them run sometimes into the very mouth of the tiger.

“Man!” said Father Wolf, showing all his white teeth. “Faugh! Are there not enough beetles and frogs in the tanks that he must eat Man⁠—and on our ground too!”

The Law of the Jungle, which never orders anything without a reason, forbids every beast to eat Man except when he is killing to show his children how to kill, and then he must hunt outside the hunting-grounds of his pack or tribe. The real reason for this is that man-killing means, sooner or later, the arrival of white men on elephants, with guns, and hundreds of brown men with gongs and rockets and torches. Then everybody in the jungle suffers. The reason the beasts give among themselves is that Man is the weakest and most defenseless of all living things, and it is unsportsmanlike to touch him. They say too⁠—and it is true⁠—that man-eaters become mangy, and lose their teeth.

The purr grew louder, and ended in the full-throated “Aaarh!” of the tiger’s charge.

Then there was a howl⁠—an untigerish howl⁠—from Shere Khan. “He has missed,” said Mother Wolf. “What is it?”

Father Wolf ran out a few paces and heard Shere Khan muttering and mumbling savagely, as he tumbled about in the scrub.

“The fool has had no more sense than to jump at a woodcutters’ campfire, so he has burned his feet,” said Father Wolf, with a grunt. “Tabaqui is with him.”

“Something is coming uphill,” said Mother Wolf, twitching one ear. “Get ready.”

The bushes rustled a little in the thicket, and Father Wolf dropped with his haunches under him, ready for his leap. Then, if you had been watching, you would have seen the most wonderful thing in the world⁠—the wolf checked in mid-spring. He made his bound before he saw what it was he was jumping at, and then he tried to stop himself. The result was that he shot up straight into the air for four or five feet, landing almost where he left ground.

“Man!” he snapped. “A man’s cub. Look!”

Directly in front of him, holding on by a low branch, stood a naked brown baby who could just walk⁠—as soft and as dimpled a little thing as ever came to a wolf’s cave at night. He looked up into Father Wolf’s face and laughed.

“Is that a man’s cub?” said Mother Wolf. “I have never seen one. Bring it here.”

A wolf accustomed to moving his own cubs can, if necessary, mouth an egg without breaking it, and though Father Wolf’s jaws closed right on the child’s back not a tooth even scratched the skin, as he laid it down among the cubs.

“How little! How naked, and⁠—how bold!” said Mother Wolf, softly. The baby was pushing his way between the cubs to get close to the warm hide. “Ahai! He is taking his meal with the others. And so this is a man’s cub. Now, was there ever a wolf that could boast of a man’s cub among her children?”

“I have heard now and again of such a thing, but never in our pack or in my time,” said Father Wolf. “He is altogether without hair, and I could kill him with a touch of my foot. But see, he looks up and is not afraid.”

The moonlight was blocked out of the mouth of the cave, for Shere Khan’s great square head and shoulders were thrust into the entrance. Tabaqui, behind him, was squeaking: “My Lord, my Lord, it went in here!”

“Shere Khan does us great honor,” said Father Wolf, but his eyes were very angry. “What does Shere Khan need?”

“My quarry. A man’s cub went this way,” said Shere Khan. “Its parents have run off. Give it to me.”

Shere Khan had jumped at a woodcutter’s campfire, as Father Wolf had said, and was furious from the pain of his burned feet. But Father Wolf knew that the mouth of the cave was too narrow for a tiger to come in by. Even where he was, Shere Khan’s shoulders and fore paws were cramped for want of room, as a man’s would be if he tried to fight in a barrel.

“The Wolves are a free people,” said Father Wolf. “They take orders from the Head of the Pack, and not from any striped cattle-killer. The man’s cub is ours⁠—to kill if we choose.”

“Ye choose and ye do not choose! What talk is this of choosing? By the Bull that I killed, am I to stand nosing into your dog’s den for my fair dues? It is I, Shere Khan, who speak!”

The tiger’s roar filled the cave with thunder. Mother Wolf shook herself clear of the cubs and sprang forward, her eyes, like two green moons in the darkness, facing the blazing eyes of Shere Khan.

“And it is I, Raksha [the Demon], who answer. The man’s cub is mine, Lungri⁠—mine to me! He shall not be killed. He shall live to run with the Pack and to hunt with the Pack; and in the end, look you, hunter of little naked cubs⁠—frog-eater⁠—fish-killer, he shall hunt thee! Now get hence, or by the Sambhur that I killed (I eat no starved cattle), back thou goest to thy mother, burned beast of the jungle, lamer than ever thou camest into the world! Go!”

Father Wolf looked on amazed. He had almost forgotten the days when he won Mother Wolf in fair fight from five other wolves, when she ran in the Pack and was not called the Demon for compliment’s sake. Shere Khan might have faced Father Wolf, but he could not stand up against Mother Wolf, for he knew that where he was she had all the advantage of the ground, and would fight to the death. So he backed out of the cave-mouth growling, and when he was clear he shouted:

“Each dog barks in his own yard! We will see what the Pack will say to this fostering of man-cubs. The cub is mine, and to my teeth he will come in the end, O bush-tailed thieves!”

Mother Wolf threw herself down panting among the cubs, and Father Wolf said to her gravely:

“Shere Khan speaks this much truth. The cub must be shown to the Pack. Wilt thou still keep him, Mother?”

“Keep him!” she gasped. “He came naked, by night, alone and very hungry; yet he was not afraid! Look, he has pushed one of my babes to one side already. And that lame butcher would have killed him, and would have run off to the Waingunga while the villagers here hunted through all our lairs in revenge! Keep him? Assuredly I will keep him. Lie still, little frog. O thou Mowgli⁠—for Mowgli, the Frog, I will call thee⁠—the time will come when thou wilt hunt Shere Khan as he has hunted thee!”

“But what will our Pack say?” said Father Wolf.

The Law of the Jungle lays down very clearly that any wolf may, when he marries, withdraw from the Pack he belongs to; but as soon as his cubs are old enough to stand on their feet he must bring them to the Pack Council, which is generally held once a month at full moon, in order that the other wolves may identify them. After that inspection the cubs are free to run where they please, and until they have killed their first buck no excuse is accepted if a grown wolf of the Pack kills one of them. The punishment is death where the murderer can be found; and if you think for a minute you will see that this must be so.

Father Wolf waited till his cubs could run a little, and then on the night of the Pack Meeting took them and Mowgli and Mother Wolf to the Council Rock⁠—a hilltop covered with stones and boulders where a hundred wolves could hide. Akela, the great gray Lone Wolf, who led all the Pack by strength and cunning, lay out at full length on his rock, and below him sat forty or more wolves of every size and color, from badger-colored veterans who could handle a buck alone, to young black three-year-olds who thought they could. The Lone Wolf had led them for a year now. He had fallen twice into a wolf-trap in his youth, and once he had been beaten and left for dead; so he knew the manners and customs of men.

There was very little talking at the Rock. The cubs tumbled over one another in the center of the circle where their mothers and fathers sat, and now and again a senior wolf would go quietly up to a cub, look at him carefully, and return to his place on noiseless feet. Sometimes a mother would push her cub far out into the moonlight, to be sure that he had not been overlooked. Akela from his rock would cry: “Ye know the Law⁠—ye know the Law! Look well, O Wolves!” And the anxious mothers would take up the call: “Look⁠—look well, O Wolves!”

At last⁠—and Mother Wolf’s neck-bristles lifted as the time came⁠—Father Wolf pushed “Mowgli, the Frog,” as they called him, into the center, where he sat laughing and playing with some pebbles that glistened in the moonlight.

Akela never raised his head from his paws, but went on with the monotonous cry, “Look well!” A muffled roar came up from behind the rocks⁠—the voice of Shere Khan crying, “The cub is mine; give him to me. What have the Free People to do with a man’s cub?”

Akela never even twitched his ears. All he said was, “Look well, O Wolves! What have the Free People to do with the orders of any save the Free People? Look well!”

There was a chorus of deep growls, and a young wolf in his fourth year flung back Shere Khan’s question to Akela: “What have the Free People to do with a man’s cub?”

Now the Law of the Jungle lays down that if there is any dispute as to the right of a cub to be accepted by the Pack, he must be spoken for by at least two members of the Pack who are not his father and mother.

“Who speaks for this cub?” said Akela. “Among the Free People, who speaks?” There was no answer, and Mother Wolf got ready for what she knew would be her last fight, if things came to fighting.

Then the only other creature who is allowed at the Pack Council⁠—Baloo, the sleepy brown bear who teaches the wolf cubs the Law of the Jungle; old Baloo, who can come and go where he pleases because he eats only nuts and roots and honey⁠—rose up on his hind quarters and grunted.

“The man’s cub⁠—the man’s cub?” he said. “I speak for the man’s cub. There is no harm in a man’s cub. I have no gift of words, but I speak the truth. Let him run with the Pack, and be entered with the others. I myself will teach him.”

“We need yet another,” said Akela. “Baloo has spoken, and he is our teacher for the young cubs. Who speaks besides Baloo?”

A black shadow dropped down into the circle. It was Bagheera, the Black Panther, inky black all over, but with the panther markings showing up in certain lights like the pattern of watered silk. Everybody knew Bagheera, and nobody cared to cross his path; for he was as cunning as Tabaqui, as bold as the wild buffalo, and as reckless as the wounded elephant. But he had a voice as soft as wild honey dripping from a tree, and a skin softer than down.

“O Akela, and ye, the Free People,” he purred, “I have no right in your assembly; but the Law of the Jungle says that if there is a doubt which is not a killing matter in regard to a new cub, the life of that cub may be bought at a price. And the Law does not say who may or may not pay that price. Am I right?”

“Good! good!” said the young wolves, who are always hungry. “Listen to Bagheera. The cub can be bought for a price. It is the Law.”

“Knowing that I have no right to speak here, I ask your leave.”

“Speak then,” cried twenty voices.

“To kill a naked cub is shame. Besides, he may make better sport for you when he is grown. Baloo has spoken in his behalf. Now to Baloo’s word I will add one bull, and a fat one, newly killed, not half a mile from here, if ye will accept the man’s cub according to the Law. Is it difficult?”

There was a clamor of scores of voices, saying: “What matter? He will die in the winter rains. He will scorch in the sun. What harm can a naked frog do us? Let him run with the Pack. Where is the bull, Bagheera? Let him be accepted.” And then came Akela’s deep bay, crying: “Look well⁠—look well, O Wolves!”

Mowgli was still playing with the pebbles, and he did not notice when the wolves came and looked at him one by one. At last they all went down the hill for the dead bull, and only Akela, Bagheera, Baloo, and Mowgli’s own wolves were left. Shere Khan roared still in the night, for he was very angry that Mowgli had not been handed over to him.

“Ay, roar well,” said Bagheera, under his whiskers; “for the time comes when this naked thing will make thee roar to another tune, or I know nothing of Man.”

“It was well done,” said Akela. “Men and their cubs are very wise. He may be a help in time.”

“Truly, a help in time of need; for none can hope to lead the Pack forever,” said Bagheera.

Akela said nothing. He was thinking of the time that comes to every leader of every pack when his strength goes from him and he gets feebler and feebler, till at last he is killed by the wolves and a new leader comes up⁠—to be killed in his turn.

“Take him away,” he said to Father Wolf, “and train him as befits one of the Free People.”

And that is how Mowgli was entered into the Seeonee wolf-pack for the price of a bull and on Baloo’s good word.

Now you must be content to skip ten or eleven whole years, and only guess at all the wonderful life that Mowgli led among the wolves, because if it were written out it would fill ever so many books. He grew up with the cubs, though they of course were grown wolves almost before he was a child, and Father Wolf taught him his business, and the meaning of things in the jungle, till every rustle in the grass, every breath of the warm night air, every note of the owls above his head, every scratch of a bat’s claws as it roosted for a while in a tree, and every splash of every little fish jumping in a pool, meant just as much to him as the work of his office means to a business man. When he was not learning he sat out in the sun and slept, and ate, and went to sleep again; when he felt dirty or hot he swam in the forest pools; and when he wanted honey (Baloo told him that honey and nuts were just as pleasant to eat as raw meat) he climbed up for it, and that Bagheera showed him how to do.

Bagheera would lie out on a branch and call, “Come along, Little Brother,” and at first Mowgli would cling like the sloth, but afterward he would fling himself through the branches almost as boldly as the gray ape. He took his place at the Council Rock, too, when the Pack met, and there he discovered that if he stared hard at any wolf, the wolf would be forced to drop his eyes, and so he used to stare for fun.

At other times he would pick the long thorns out of the pads of his friends, for wolves suffer terribly from thorns and burs in their coats. He would go down the hillside into the cultivated lands by night, and look very curiously at the villagers in their huts, but he had a mistrust of men because Bagheera showed him a square box with a drop-gate so cunningly hidden in the jungle that he nearly walked into it, and told him it was a trap.

He loved better than anything else to go with Bagheera into the dark warm heart of the forest, to sleep all through the drowsy day, and at night see how Bagheera did his killing. Bagheera killed right and left as he felt hungry, and so did Mowgli⁠—with one exception. As soon as he was old enough to understand things, Bagheera told him that he must never touch cattle because he had been bought into the Pack at the price of a bull’s life. “All the jungle is thine,” said Bagheera, “and thou canst kill everything that thou art strong enough to kill; but for the sake of the bull that bought thee thou must never kill or eat any cattle young or old. That is the Law of the Jungle.” Mowgli obeyed faithfully.

And he grew and grew strong as a boy must grow who does not know that he is learning any lessons, and who has nothing in the world to think of except things to eat.

Mother Wolf told him once or twice that Shere Khan was not a creature to be trusted, and that some day he must kill Shere Khan; but though a young wolf would have remembered that advice every hour, Mowgli forgot it because he was only a boy⁠—though he would have called himself a wolf if he had been able to speak in any human tongue.

Shere Khan was always crossing his path in the jungle, for as Akela grew older and feebler the lame tiger had come to be great friends with the younger wolves of the Pack, who followed him for scraps, a thing Akela would never have allowed if he had dared to push his authority to the proper bounds. Then Shere Khan would flatter them and wonder that such fine young hunters were content to be led by a dying wolf and a man’s cub. “They tell me,” Shere Khan would say, “that at Council ye dare not look him between the eyes”; and the young wolves would growl and bristle.

Bagheera, who had eyes and ears everywhere, knew something of this, and once or twice he told Mowgli in so many words that Shere Khan would kill him some day; and Mowgli would laugh and answer: “I have the Pack and I have thee; and Baloo, though he is so lazy, might strike a blow or two for my sake. Why should I be afraid?”

It was one very warm day that a new notion came to Bagheera⁠—born of something that he had heard. Perhaps Ikki, the Porcupine, had told him; but he said to Mowgli when they were deep in the jungle, as the boy lay with his head on Bagheera’s beautiful black skin: “Little Brother, how often have I told thee that Shere Khan is thy enemy?”

“As many times as there are nuts on that palm,” said Mowgli, who, naturally, could not count. “What of it? I am sleepy, Bagheera, and Shere Khan is all long tail and loud talk, like Mao, the Peacock.”

“But this is no time for sleeping. Baloo knows it, I know it, the Pack know it, and even the foolish, foolish deer know. Tabaqui has told thee too.”

“Ho! ho!” said Mowgli. “Tabaqui came to me not long ago with some rude talk that I was a naked man’s cub, and not fit to dig pignuts; but I caught Tabaqui by the tail and swung him twice against a palm-tree to teach him better manners.”

“That was foolishness; for though Tabaqui is a mischief-maker, he would have told thee of something that concerned thee closely. Open those eyes, Little Brother! Shere Khan dares not kill thee in the jungle for fear of those that love thee; but remember, Akela is very old, and soon the day comes when he cannot kill his buck, and then he will be leader no more. Many of the wolves that looked thee over when thou wast brought to the Council first are old too, and the young wolves believe, as Shere Khan has taught them, that a man-cub has no place with the Pack. In a little time thou wilt be a man.”

“And what is a man that he should not run with his brothers?” said Mowgli. “I was born in the jungle; I have obeyed the Law of the Jungle; and there is no wolf of ours from whose paws I have not pulled a thorn. Surely they are my brothers!”

Bagheera stretched himself at full length and half shut his eyes. “Little Brother,” said he, “feel under my jaw.”

Mowgli put up his strong brown hand, and just under Bagheera’s silky chin, where the giant rolling muscles were all hid by the glossy hair, he came upon a little bald spot.

“There is no one in the jungle that knows that I, Bagheera, carry that mark⁠—the mark of the collar; and yet, Little Brother, I was born among men, and it was among men that my mother died⁠—in the cages of the King’s Palace at Oodeypore. It was because of this that I paid the price for thee at the Council when thou wast a little naked cub. Yes, I too was born among men. I had never seen the jungle. They fed me behind bars from an iron pan till one night I felt that I was Bagheera, the Panther, and no man’s plaything, and I broke the silly lock with one blow of my paw, and came away; and because I had learned the ways of men, I became more terrible in the jungle than Shere Khan. Is it not so?”

“Yes,” said Mowgli; “all the jungle fear Bagheera⁠—all except Mowgli.”

“Oh, thou art a man’s cub,” said the Black Panther, very tenderly; “and even as I returned to my jungle, so thou must go back to men at last⁠—to the men who are thy brothers⁠—if thou art not killed in the Council.”

“But why⁠—but why should any wish to kill me?” said Mowgli.

“Look at me,” said Bagheera; and Mowgli looked at him steadily between the eyes. The big panther turned his head away in half a minute.

“That is why,” he said, shifting his paw on the leaves. “Not even I can look thee between the eyes, and I was born among men, and I love thee, Little Brother. The others they hate thee because their eyes cannot meet thine; because thou art wise; because thou hast pulled out thorns from their feet⁠—because thou art a man.”

“I did not know these things,” said Mowgli, sullenly; and he frowned under his heavy black eyebrows.

“What is the Law of the Jungle? Strike first and then give tongue. By thy very carelessness they know that thou art a man. But be wise. It is in my heart that when Akela misses his next kill⁠—and at each hunt it costs him more to pin the buck⁠—the Pack will turn against him and against thee. They will hold a jungle Council at the Rock, and then⁠—and then⁠ ⁠… I have it!” said Bagheera, leaping up. “Go thou down quickly to the men’s huts in the valley, and take some of the Red Flower which they grow there, so that when the time comes thou mayest have even a stronger friend than I or Baloo or those of the Pack that love thee. Get the Red Flower.”

By Red Flower Bagheera meant fire, only no creature in the jungle will call fire by its proper name. Every beast lives in deadly fear of it, and invents a hundred ways of describing it.

“The Red Flower?” said Mowgli. “That grows outside their huts in the twilight. I will get some.”

“There speaks the man’s cub,” said Bagheera, proudly. “Remember that it grows in little pots. Get one swiftly, and keep it by thee for time of need.”

“Good!” said Mowgli. “I go. But art thou sure, O my Bagheera”⁠—he slipped his arm round the splendid neck, and looked deep into the big eyes⁠—“art thou sure that all this is Shere Khan’s doing?”

“By the Broken Lock that freed me, I am sure, Little Brother.”

“Then, by the Bull that bought me, I will pay Shere Khan full tale for this, and it may be a little over,” said Mowgli; and he bounded away.

“That is a man. That is all a man,” said Bagheera to himself, lying down again. “Oh, Shere Khan, never was a blacker hunting than that frog-hunt of thine ten years ago!”

Mowgli was far and far through the forest, running hard, and his heart was hot in him. He came to the cave as the evening mist rose, and drew breath, and looked down the valley. The cubs were out, but Mother Wolf, at the back of the cave, knew by his breathing that something was troubling her frog.

“What is it, Son?” she said.

“Some bat’s chatter of Shere Khan,” he called back. “I hunt among the plowed fields tonight”; and he plunged downward through the bushes, to the stream at the bottom of the valley. There he checked, for he heard the yell of the Pack hunting, heard the bellow of a hunted Sambhur, and the snort as the buck turned at bay. Then there were wicked, bitter howls from the young wolves: “Akela! Akela! Let the Lone Wolf show his strength. Room for the leader of our Pack! Spring, Akela!”

The Lone Wolf must have sprung and missed his hold, for Mowgli heard the snap of his teeth and then a yelp as the Sambhur knocked him over with his fore foot.

He did not wait for anything more, but dashed on; and the yells grew fainter behind him as he ran into the crop-lands where the villagers lived.

“Bagheera spoke truth,” he panted, as he nestled down in some cattle-fodder by the window of a hut. “Tomorrow is one day for Akela and for me.”

Then he pressed his face close to the window and watched the fire on the hearth. He saw the husbandman’s wife get up and feed it in the night with black lumps; and when the morning came and the mists were all white and cold, he saw the man’s child pick up a wicker pot plastered inside with earth, fill it with lumps of red-hot charcoal, put it under his blanket, and go out to tend the cows in the byre.

“Is that all?” said Mowgli. “If a cub can do it, there is nothing to fear”; so he strode around the corner and met the boy, took the pot from his hand, and disappeared into the mist while the boy howled with fear.

“They are very like me,” said Mowgli, blowing into the pot, as he had seen the woman do. “This thing will die if I do not give it things to eat”; and he dropped twigs and dried bark on the red stuff. Halfway up the hill he met Bagheera with the morning dew shining like moonstones on his coat.

“Akela has missed,” said the panther. “They would have killed him last night, but they needed thee also. They were looking for thee on the hill.”

“I was among the plowed lands. I am ready. Look!” Mowgli held up the fire-pot.

“Good! Now, I have seen men thrust a dry branch into that stuff, and presently the Red Flower blossomed at the end of it. Art thou not afraid?”

“No. Why should I fear? I remember now⁠—if it is not a dream⁠—how, before I was a wolf, I lay beside the Red Flower, and it was warm and pleasant.”

All that day Mowgli sat in the cave tending his fire-pot and dipping dry branches into it to see how they looked. He found a branch that satisfied him, and in the evening when Tabaqui came to the cave and told him, rudely enough, that he was wanted at the Council Rock, he laughed till Tabaqui ran away. Then Mowgli went to the Council, still laughing.

Akela the Lone Wolf lay by the side of his rock as a sign that the leadership of the Pack was open, and Shere Khan with his following of scrap-fed wolves walked to and fro openly, being flattered. Bagheera lay close to Mowgli, and the fire-pot was between Mowgli’s knees. When they were all gathered together, Shere Khan began to speak⁠—a thing he would never have dared to do when Akela was in his prime.

“He has no right,” whispered Bagheera. “Say so. He is a dog’s son. He will be frightened.”

Mowgli sprang to his feet. “Free People,” he cried, “does Shere Khan lead the Pack? What has a tiger to do with our leadership?”

“Seeing that the leadership is yet open, and being asked to speak⁠—” Shere Khan began.

“By whom?” said Mowgli. “Are we all jackals, to fawn on this cattle-butcher? The leadership of the Pack is with the Pack alone.”

There were yells of “Silence, thou man’s cub!” “Let him speak; he has kept our law!” And at last the seniors of the Pack thundered: “Let the Dead Wolf speak!”

When a leader of the Pack has missed his kill, he is called the Dead Wolf as long as he lives, which is not long, as a rule.

Akela raised his old head wearily:

“Free People, and ye too, jackals of Shere Khan, for twelve seasons I have led ye to and from the kill, and in all that time not one has been trapped or maimed. Now I have missed my kill. Ye know how that plot was made. Ye know how ye brought me up to an untried buck to make my weakness known. It was cleverly done. Your right is to kill me here on the Council Rock now. Therefore I ask, ‘Who comes to make an end of the Lone Wolf?’ For it is my right, by the Law of the Jungle, that ye come one by one.”

There was a long hush, for no single wolf cared to fight Akela to the death. Then Shere Khan roared: “Bah! What have we to do with this toothless fool? He is doomed to die! It is the man-cub who has lived too long. Free People, he was my meat from the first. Give him to me. I am weary of this man-wolf folly. He has troubled the jungle for ten seasons. Give me the man-cub, or I will hunt here always, and not give you one bone! He is a man⁠—a man’s child, and from the marrow of my bones I hate him!”

Then more than half the Pack yelled: “A man⁠—a man! What has a man to do with us? Let him go to his own place.”

“And turn all the people of the villages against us?” snarled Shere Khan. “No; give him to me. He is a man, and none of us can look him between the eyes.”

Akela lifted his head again, and said: “He has eaten our food; he has slept with us; he has driven game for us; he has broken no word of the Law of the Jungle.”

“Also, I paid for him with a bull when he was accepted. The worth of a bull is little, but Bagheera’s honor is something that he will perhaps fight for,” said Bagheera in his gentlest voice.

“A bull paid ten years ago!” the Pack snarled. “What do we care for bones ten years old?”

“Or for a pledge?” said Bagheera, his white teeth bared under his lip. “Well are ye called the Free People!”

“No man’s cub can run with the people of the jungle!” roared Shere Khan. “Give him to me.”

“He is our brother in all but blood,” Akela went on; “and ye would kill him here. In truth, I have lived too long. Some of ye are eaters of cattle, and of others I have heard that, under Shere Khan’s teaching, ye go by dark night and snatch children from the villager’s doorstep. Therefore I know ye to be cowards, and it is to cowards I speak. It is certain that I must die, and my life is of no worth, or I would offer that in the man-cub’s place. But for the sake of the Honor of the Pack⁠—a little matter that, by being without a leader, ye have forgotten⁠—I promise that if ye let the man-cub go to his own place, I will not, when my time comes to die, bare one tooth against ye. I will die without fighting. That will at least save the Pack three lives. More I cannot do; but, if ye will, I can save ye the shame that comes of killing a brother against whom there is no fault⁠—a brother spoken for and bought into the Pack according to the Law of the Jungle.”

“He is a man⁠—a man⁠—a man!” snarled the Pack; and most of the wolves began to gather round Shere Khan, whose tail was beginning to switch.

“Now the business is in thy hands,” said Bagheera to Mowgli. “We can do no more except fight.”

Mowgli stood upright⁠—the fire-pot in his hands. Then he stretched out his arms, and yawned in the face of the Council; but he was furious with rage and sorrow, for, wolf-like, the wolves had never told him how they hated him.

“Listen, you!” he cried. “There is no need for this dog’s jabber. Ye have told me so often tonight that I am a man (though indeed I would have been a wolf with you to my life’s end) that I feel your words are true. So I do not call ye my brothers any more, but sag [dogs], as a man should. What ye will do, and what ye will not do, is not yours to say. That matter is with me; and that we may see the matter more plainly, I, the man, have brought here a little of the Red Flower which ye, dogs, fear.”

He flung the fire-pot on the ground, and some of the red coals lit a tuft of dried moss that flared up as all the Council drew back in terror before the leaping flames.

Mowgli thrust his dead branch into the fire till the twigs lit and crackled, and whirled it above his head among the cowering wolves.

“Thou art the master,” said Bagheera, in an undertone. “Save Akela from the death. He was ever thy friend.”

Akela, the grim old wolf who had never asked for mercy in his life, gave one piteous look at Mowgli as the boy stood all naked, his long black hair tossing over his shoulders in the light of the blazing branch that made the shadows jump and quiver.

“Good!” said Mowgli, staring around slowly, and thrusting out his lower lip. “I see that ye are dogs. I go from you to my own people⁠—if they be my own people. The jungle is shut to me, and I must forget your talk and your companionship; but I will be more merciful than ye are. Because I was all but your brother in blood, I promise that when I am a man among men I will not betray ye to men as ye have betrayed me.” He kicked the fire with his foot, and the sparks flew up. “There shall be no war between any of us and the Pack. But here is a debt to pay before I go.” He strode forward to where Shere Khan sat blinking stupidly at the flames, and caught him by the tuft on his chin. Bagheera followed close, in case of accidents. “Up, dog!” Mowgli cried. “Up, when a man speaks, or I will set that coat ablaze!”

Shere Khan’s ears lay flat back on his head, and he shut his eyes, for the blazing branch was very near.

“This cattle-killer said he would kill me in the Council because he had not killed me when I was a cub. Thus and thus, then, do we beat dogs when we are men! Stir a whisker, Lungri, and I ram the Red Flower down thy gullet!” He beat Shere Khan over the head with the branch, and the tiger whimpered and whined in an agony of fear.

“Pah! Singed jungle-cat⁠—go now! But remember when next I come to the Council Rock, as a man should come, it will be with Shere Khan’s hide on my head. For the rest, Akela goes free to live as he pleases. Ye will not kill him, because that is not my will. Nor do I think that ye will sit here any longer, lolling out your tongues as though ye were somebodies, instead of dogs whom I drive out⁠—thus! Go!”

The fire was burning furiously at the end of the branch, and Mowgli struck right and left round the circle, and the wolves ran howling with the sparks burning their fur. At last there were only Akela, Bagheera, and perhaps ten wolves that had taken Mowgli’s part. Then something began to hurt Mowgli inside him, as he had never been hurt in his life before, and he caught his breath and sobbed, and the tears ran down his face.

“What is it? What is it?” he said. “I do not wish to leave the jungle, and I do not know what this is. Am I dying, Bagheera?”

“No, Little Brother. Those are only tears such as men use,” said Bagheera. “Now I know thou art a man, and a man’s cub no longer. The jungle is shut indeed to thee henceforward. Let them fall, Mowgli; they are only tears.” So Mowgli sat and cried as though his heart would break; and he had never cried in all his life before.

“Now,” he said, “I will go to men. But first I must say farewell to my mother”; and he went to the cave where she lived with Father Wolf, and he cried on her coat, while the four cubs howled miserably.

“Ye will not forget me?” said Mowgli.

“Never while we can follow a trail,” said the cubs. “Come to the foot of the hill when thou art a man, and we will talk to thee; and we will come into the crop-lands to play with thee by night.”

“Come soon!” said Father Wolf. “Oh, wise little Frog, come again soon; for we be old, thy mother and I.”

“Come soon,” said Mother Wolf, “little naked son of mine; for, listen, child of man, I loved thee more than ever I loved my cubs.”

“I will surely come,” said Mowgli; “and when I come it will be to lay out Shere Khan’s hide upon the Council Rock. Do not forget me! Tell them in the jungle never to forget me!”

The dawn was beginning to break when Mowgli went down the hillside alone to the crops to meet those mysterious things that are called men.

As the dawn was breaking the Sambhur belled
Once, twice, and again!
And a doe leaped up⁠—and a doe leaped up
From the pond in the wood where the wild deer sup.
This I, scouting alone, beheld,
Once, twice, and again!

As the dawn was breaking the Sambhur belled
Once, twice, and again!
And a wolf stole back⁠—and a wolf stole back
To carry the word to the waiting Pack;
And we sought and we found and we bayed on his track
Once, twice, and again!

As the dawn was breaking the Wolf-pack yelled
Once, twice, and again!
Feet in the jungle that leave no mark!
Eyes that can see in the dark⁠—the dark!
Tongue⁠—give tongue to it! Hark! O Hark!
Once, twice, and again!$kitap$, 3391) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('jungle-book', 'en', 1, $kitap$Kaa’s Hunting$kitap$, $kitap$All that is told here happened some time before Mowgli was turned out of the Seeonee wolf-pack. It was in the days when Baloo was teaching him the Law of the Jungle. The big, serious, old brown bear was delighted to have so quick a pupil, for the young wolves will only learn as much of the Law of the Jungle as applies to their own pack and tribe, and run away as soon as they can repeat the Hunting Verse: “Feet that make no noise; eyes that can see in the dark; ears that can hear the winds in their lairs, and sharp white teeth⁠—all these things are the marks of our brothers except Tabaqui and the Hyena, whom we hate.” But Mowgli, as a man-cub, had to learn a great deal more than this. Sometimes Bagheera, the Black Panther, would come lounging through the jungle to see how his pet was getting on, and would purr with his head against a tree while Mowgli recited the day’s lesson to Baloo. The boy could climb almost as well as he could swim, and swim almost as well as he could run; so Baloo, the Teacher of the Law, taught him the Wood and Water laws: how to tell a rotten branch from a sound one; how to speak politely to the wild bees when he came upon a hive of them fifty feet aboveground; what to say to Mang, the Bat, when he disturbed him in the branches at midday; and how to warn the water-snakes in the pools before he splashed down among them. None of the Jungle People like being disturbed, and all are very ready to fly at an intruder. Then, too, Mowgli was taught the Strangers’ Hunting Call, which must be repeated aloud till it is answered, whenever one of the Jungle People hunts outside his own grounds. It means, translated: “Give me leave to hunt here because I am hungry”; and the answer is: “Hunt, then, for food, but not for pleasure.”

All this will show you how much Mowgli had to learn by heart, and he grew very tired of repeating the same thing a hundred times; but, as Baloo said to Bagheera one day when Mowgli had been cuffed and had run off in a temper: “A man’s cub is a man’s cub, and he must learn all the Law of the Jungle.”

“But think how small he is,” said the Black Panther, who would have spoiled Mowgli if he had had his own way. “How can his little head carry all thy long talk?”

“Is there anything in the jungle too little to be killed? No. That is why I teach him these things, and that is why I hit him, very softly, when he forgets.”

“Softly! What dost thou know of softness, old Iron-feet?” Bagheera grunted. “His face is all bruised today by thy⁠—softness. Ugh!”

“Better he should be bruised from head to foot by me who love him than that he should come to harm through ignorance,” Baloo answered, very earnestly. “I am now teaching him the Master Words of the Jungle that shall protect him with the Birds and the Snake People, and all that hunt on four feet, except his own pack. He can now claim protection, if he will only remember the Words, from all in the jungle. Is not that worth a little beating?”

“Well, look to it then that thou dost not kill the man-cub. He is no tree-trunk to sharpen thy blunt claws upon. But what are those Master Words? I am more likely to give help than to ask it”⁠—Bagheera stretched out one paw and admired the steel-blue ripping-chisel talons at the end of it⁠—“Still I should like to know.”

“I will call Mowgli and he shall say them⁠—if he will. Come, Little Brother!”

“My head is ringing like a bee-tree,” said a sullen voice over their heads, and Mowgli slid down a tree-trunk, very angry and indignant, adding, as he reached the ground: “I come for Bagheera and not for thee, fat old Baloo!”

“That is all one to me,” said Baloo, though he was hurt and grieved. “Tell Bagheera, then, the Master Words of the Jungle that I have taught thee this day.”

“Master Words for which people?” said Mowgli, delighted to show off. “The jungle has many tongues. I know them all.”

“A little thou knowest, but not much. See, O Bagheera, they never thank their teacher! Not one small wolfling has come back to thank old Baloo for his teachings. Say the Word for the Hunting People, then⁠—great scholar!”

“We be of one blood, ye and I,” said Mowgli, giving the words the Bear accent which all the Hunting People of the Jungle use.

“Good! Now for the Birds.”

Mowgli repeated, with the Kite’s whistle at the end of the sentence.

“Now for the Snake People,” said Bagheera.

The answer was a perfectly indescribable hiss, and Mowgli kicked up his feet behind, clapped his hands together to applaud himself, and jumped on Bagheera’s back, where he sat sideways, drumming with his heels on the glossy skin and making the worst faces that he could think of at Baloo.

“There⁠—there! That was worth a little bruise,” said the Brown Bear, tenderly. “Some day thou wilt remember me.” Then he turned aside to tell Bagheera how he had begged the Master Words from Hathi, the Wild Elephant, who knows all about these things, and how Hathi had taken Mowgli down to a pool to get the Snake Word from a water-snake, because Baloo could not pronounce it, and how Mowgli was now reasonably safe against all accidents in the jungle, because neither snake, bird, nor beast would hurt him.

“No one then is to be feared,” Baloo wound up, patting his big furry stomach with pride.

“Except his own tribe,” said Bagheera, under his breath; and then aloud to Mowgli: “Have a care for my ribs, Little Brother! What is all this dancing up and down?”

Mowgli had been trying to make himself heard by pulling at Bagheera’s shoulder-fur and kicking hard. When the two listened to him he was shouting at the top of his voice: “And so I shall have a tribe of my own, and lead them through the branches all day long.”

“What is this new folly, little dreamer of dreams?” said Bagheera.

“Yes, and throw branches and dirt at old Baloo,” Mowgli went on. “They have promised me this, ah!”

“Whoof!” Baloo’s big paw scooped Mowgli off Bagheera’s back, and as the boy lay between the big fore paws he could see the bear was angry.

“Mowgli,” said Baloo, “thou hast been talking with the Bandar-log⁠—the Monkey People.”

Mowgli looked at Bagheera to see if the panther was angry too, and Bagheera’s eyes were as hard as jade-stones.

“Thou hast been with the Monkey People⁠—the gray apes⁠—the people without a Law⁠—the eaters of everything. That is great shame.”

“When Baloo hurt my head,” said Mowgli (he was still down on his back), “I went away, and the gray apes came down from the trees and had pity on me. No one else cared.” He snuffled a little.

“The pity of the Monkey People!” Baloo snorted.

“The stillness of the mountain stream! The cool of the summer sun! And then, man-cub?”

“And then⁠—and then they gave me nuts and pleasant things to eat, and they⁠—they carried me in their arms up to the top of the trees and said I was their blood-brother, except that I had no tail, and should be their leader some day.”

“They have no leader,” said Bagheera. “They lie. They have always lied.”

“They were very kind, and bade me come again. Why have I never been taken among the Monkey People? They stand on their feet as I do. They do not hit me with hard paws. They play all day. Let me get up! Bad Baloo, let me up! I will go play with them again.”

“Listen, man-cub,” said the bear, and his voice rumbled like thunder on a hot night. “I have taught thee all the Law of the Jungle for all the Peoples of the Jungle⁠—except the Monkey Folk who live in the trees. They have no Law. They are outcastes. They have no speech of their own, but use the stolen words which they overhear when they listen and peep and wait up above in the branches. Their way is not our way. They are without leaders. They have no remembrance. They boast and chatter and pretend that they are a great people about to do great affairs in the jungle, but the falling of a nut turns their minds to laughter, and all is forgotten. We of the jungle have no dealings with them. We do not drink where the monkeys drink; we do not go where the monkeys go; we do not hunt where they hunt; we do not die where they die. Hast thou ever heard me speak of the Bandar-log till today?”

“No,” said Mowgli in a whisper, for the forest was very still now that Baloo had finished.

“The Jungle People put them out of their mouths and out of their minds. They are very many, evil, dirty, shameless, and they desire, if they have any fixed desire, to be noticed by the Jungle People. But we do not notice them even when they throw nuts and filth on our heads.”

He had hardly spoken when a shower of nuts and twigs spattered down through the branches; and they could hear coughings and howlings and angry jumpings high up in the air among the thin branches.

“The Monkey People are forbidden,” said Baloo, “forbidden to the Jungle People. Remember.”

“Forbidden,” said Bagheera; “but I still think Baloo should have warned thee against them.”

“I⁠—I? How was I to guess he would play with such dirt. The Monkey People! Faugh!”

A fresh shower came down on their heads, and the two trotted away, taking Mowgli with them. What Baloo had said about the monkeys was perfectly true. They belonged to the treetops, and as beasts very seldom look up, there was no occasion for the monkeys and the Jungle People to cross one another’s path. But whenever they found a sick wolf, or a wounded tiger or bear, the monkeys would torment him, and would throw sticks and nuts at any beast for fun and in the hope of being noticed. Then they would howl and shriek senseless songs, and invite the Jungle People to climb up their trees and fight them, or would start furious battles over nothing among themselves, and leave the dead monkeys where the Jungle People could see them.

They were always just going to have a leader and laws and customs of their own, but they never did, because their memories would not hold over from day to day, and so they settled things by making up a saying: “What the Bandar-log think now the Jungle will think later”; and that comforted them a great deal. None of the beasts could reach them, but on the other hand none of the beasts would notice them, and that was why they were so pleased when Mowgli came to play with them, and when they heard how angry Baloo was.

They never meant to do any more⁠—the Bandar-log never mean anything at all⁠—but one of them invented what seemed to him a brilliant idea, and he told all the others that Mowgli would be a useful person to keep in the tribe, because he could weave sticks together for protection from the wind; so, if they caught him, they could make him teach them. Of course Mowgli, as a woodcutter’s child, inherited all sorts of instincts, and used to make little play-huts of fallen branches without thinking how he came to do it. The Monkey People, watching in the trees, considered these huts most wonderful. This time, they said, they were really going to have a leader and become the wisest people in the jungle⁠—so wise that everyone else would notice and envy them. Therefore they followed Baloo and Bagheera and Mowgli through the jungle very quietly till it was time for the midday nap, and Mowgli, who was very much ashamed of himself, slept between the panther and the bear, resolving to have no more to do with the Monkey People.

The next thing he remembered was feeling hands on his legs and arms⁠—hard, strong little hands⁠—and then a swash of branches in his face; and then he was staring down through the swaying boughs as Baloo woke the jungle with his deep cries and Bagheera bounded up the trunk with every tooth bared. The Bandar-log howled with triumph, and scuffled away to the upper branches where Bagheera dared not follow, shouting: “He has noticed us! Bagheera has noticed us! All the Jungle People admire us for our skill and our cunning!” Then they began their flight; and the flight of the Monkey People through tree-land is one of the things nobody can describe. They have their regular roads and crossroads, uphills and downhills, all laid out from fifty to seventy or a hundred feet aboveground, and by these they can travel even at night if necessary.

Two of the strongest monkeys caught Mowgli under the arms and swung off with him through the treetops, twenty feet at a bound. Had they been alone they could have gone twice as fast, but the boy’s weight held them back. Sick and giddy as Mowgli was he could not help enjoying the wild rush, though the glimpses of earth far down below frightened him, and the terrible check and jerk at the end of the swing over nothing but empty air brought his heart between his teeth.

His escort would rush him up a tree till he felt the weak topmost branches crackle and bend under them, and, then, with a cough and a whoop, would fling themselves into the air outward and downward, and bring up hanging by their hands or their feet to the lower limbs of the next tree. Sometimes he could see for miles and miles over the still green jungle, as a man on the top of a mast can see for miles across the sea, and then the branches and leaves would lash him across the face, and he and his two guards would be almost down to earth again.

So bounding and crashing and whooping and yelling, the whole tribe of Bandar-log swept along the tree-roads with Mowgli their prisoner.

For a time he was afraid of being dropped; then he grew angry, but he knew better than to struggle; and then he began to think. The first thing was to send back word to Baloo and Bagheera, for, at the pace the monkeys were going, he knew his friends would be left far behind. It was useless to look down, for he could see only the top sides of the branches, so he stared upward and saw, far away in the blue, Rann, the Kite, balancing and wheeling as he kept watch over the jungle waiting for things to die. Rann noticed that the monkeys were carrying something, and dropped a few hundred yards to find out whether their load was good to eat. He whistled with surprise when he saw Mowgli being dragged up to a treetop, and heard him give the Kite call for “We be of one blood, thou and I.” The waves of the branches closed over the boy, but Rann balanced away to the next tree in time to see the little brown face come up again. “Mark my trail!” Mowgli shouted. “Tell Baloo of the Seeonee Pack, and Bagheera of the Council Rock.”

“In whose name, Brother?” Rann had never seen Mowgli before, though of course he had heard of him.

“Mowgli, the Frog. Man-cub they call me! Mark my tra⁠—il!”

The last words were shrieked as he was being swung through the air, but Rann nodded, and rose up till he looked no bigger than a speck of dust, and there he hung, watching with his telescope eyes the swaying of the treetops as Mowgli’s escort whirled along.

“They never go far,” he said, with a chuckle. “They never do what they set out to do. Always pecking at new things are the Bandar-log. This time, if I have any eyesight, they have pecked down trouble for themselves, for Baloo is no fledgling and Bagheera can, as I know, kill more than goats.”

Then he rocked on his wings, his feet gathered up under him, and waited.

Meanwhile, Baloo and Bagheera were furious with rage and grief. Bagheera climbed as he had never climbed before, but the branches broke beneath his weight, and he slipped down, his claws full of bark.

“Why didst thou not warn the man-cub!” he roared to poor Baloo, who had set off at a clumsy trot in the hope of overtaking the monkeys. “What was the use of half slaying him with blows if thou didst not warn him?”

“Haste! O haste! We⁠—we may catch them yet!” Baloo panted.

“At that speed! It would not tire a wounded cow. Teacher of the Law, cub-beater⁠—a mile of that rolling to and fro would burst thee open. Sit still and think! Make a plan. This is no time for chasing. They may drop him if we follow too close.”

“Arrula! Whoo! They may have dropped him already, being tired of carrying him. Who can trust the Bandar-log? Put dead bats on my head! Give me black bones to eat! Roll me into the hives of the wild bees that I may be stung to death, and bury me with the hyena; for I am the most miserable of bears! Arulala! Wahooa! O Mowgli, Mowgli! Why did I not warn thee against the Monkey Folk instead of breaking thy head? Now perhaps I may have knocked the day’s lesson out of his mind, and he will be alone in the jungle without the Master Words!”

Baloo clasped his paws over his ears and rolled to and fro, moaning.

“At least he gave me all the Words correctly a little time ago,” said Bagheera, impatiently. “Baloo, thou hast neither memory nor respect. What would the jungle think if I, the Black Panther, curled myself up like Ikki, the Porcupine, and howled?”

“What do I care what the jungle thinks? He may be dead by now.”

“Unless and until they drop him from the branches in sport, or kill him out of idleness, I have no fear for the man-cub. He is wise and well-taught, and, above all, he has the eyes that make the Jungle People afraid. But (and it is a great evil) he is in the power of the Bandar-log, and they, because they live in trees, have no fear of any of our people.” Bagheera licked his one fore paw thoughtfully.

“Fool that I am! Oh fat, brown, root-digging fool that I am!” said Baloo, uncoiling himself with a jerk. “It is true what Hathi, the Wild Elephant, says: ‘To each his own fear’; and they, the Bandar-log, fear Kaa, the Rock Snake. He can climb as well as they can. He steals the young monkeys in the night. The mere whisper of his name makes their wicked tails cold. Let us go to Kaa.”

“What will he do for us? He is not of our tribe, being footless and with most evil eyes,” said Bagheera.

“He is very old and very cunning. Above all, he is always hungry,” said Baloo, hopefully. “Promise him many goats.”

“He sleeps for a full month after he has once eaten. He may be asleep now, and even were he awake, what if he would rather kill his own goats?” Bagheera, who did not know much about Kaa, was naturally suspicious.

“Then in that case, thou and I together, old hunter, may make him see reason.” Here Baloo rubbed his faded brown shoulder against the panther, and they went off to look for Kaa, the Rock Python.

They found him stretched out on a warm ledge in the afternoon sun, admiring his beautiful new coat, for he had been in retirement for the last ten days changing his skin, and now he was very splendid⁠—darting his big blunt-nosed head along the ground, and twisting the thirty feet of his body into fantastic knots and curves, and licking his lips as he thought of his dinner to come.

“He has not eaten,” said Baloo, with a grunt of relief, as soon as he saw the beautifully mottled brown and yellow jacket. “Be careful, Bagheera! He is always a little blind after he has changed his skin, and very quick to strike.”

Kaa was not a poison snake⁠—in fact he rather despised the Poison Snakes for cowards; but his strength lay in his hug, and when he had once lapped his huge coils round anybody there was no more to be said. “Good hunting!” cried Baloo, sitting up on his haunches. Like all snakes of his breed Kaa was rather deaf, and did not hear the call at first. Then he curled up ready for any accident, his head lowered.

“Good hunting for us all,” he answered. “Oho, Baloo, what dost thou do here? Good hunting, Bagheera. One of us at least needs food. Is there any news of game afoot? A doe now, or even a young buck? I am as empty as a dried well.”

“We are hunting,” said Baloo, carelessly. He knew that you must not hurry Kaa. He is too big.

“Give me permission to come with you,” said Kaa. “A blow more or less is nothing to thee, Bagheera or Baloo, but I⁠—I have to wait and wait for days in a wood path and climb half a night on the mere chance of a young ape. Pss naw! The branches are not what they were when I was young. Rotten twigs and dry boughs are they all.”

“Maybe thy great weight has something to do with the matter,” said Baloo.

“I am a fair length⁠—a fair length,” said Kaa, with a little pride. “But for all that, it is the fault of this new-grown timber. I came very near to falling on my last hunt⁠—very near indeed⁠—and the noise of my slipping, for my tail was not tight wrapped round the tree, waked the Bandar-log, and they called me most evil names.”

“ ‘Footless, yellow earthworm,’ ” said Bagheera under his whiskers, as though he were trying to remember something.

“Sssss! Have they ever called me that?” said Kaa.

“Something of that kind it was that they shouted to us last moon, but we never noticed them. They will say anything⁠—even that thou hast lost all thy teeth, and dare not face anything bigger than a kid, because (they are indeed shameless, these Bandar-log)⁠—because thou art afraid of the he-goats’ horns,” Bagheera went on sweetly.

Now a snake, especially a wary old python like Kaa, very seldom shows that he is angry; but Baloo and Bagheera could see the big swallowing muscles on either side of Kaa’s throat ripple and bulge.

“The Bandar-log have shifted their grounds,” he said, quietly. “When I came up into the sun today I heard them whooping among the treetops.”

“It⁠—it is the Bandar-log that we follow now,” said Baloo; but the words stuck in his throat, for this was the first time in his memory that one of the Jungle People had owned to being interested in the doings of the monkeys.

“Beyond doubt, then, it is no small thing that takes two such hunters⁠—leaders in their own jungle, I am certain⁠—on the trail of the Bandar-log,” Kaa replied, courteously, as he swelled with curiosity.

“Indeed,” Baloo began, “I am no more than the old, and sometimes very foolish, Teacher of the Law to the Seeonee wolf-cubs, and Bagheera here⁠—”

“Is Bagheera,” said the Black Panther, and his jaws shut with a snap, for he did not believe in being humble. “The trouble is this, Kaa. Those nut-stealers and pickers of palm-leaves have stolen away our man-cub, of whom thou hast perhaps heard.”

“I heard some news from Ikki (his quills make him presumptuous) of a man-thing that was entered into a wolf-pack, but I did not believe. Ikki is full of stories half heard and very badly told.”

“But it is true. He is such a man-cub as never was,” said Baloo. “The best and wisest and boldest of man-cubs. My own pupil, who shall make the name of Baloo famous through all the jungles; and besides, I⁠—we⁠—love him, Kaa.”

“Ts! Ts!” said Kaa, shaking his head to and fro. “I also have known what love is. There are tales I could tell that⁠—”

“That need a clear night when we are all well fed to praise properly,” said Bagheera, quickly. “Our man-cub is in the hands of the Bandar-log now, and we know that of all the Jungle People they fear Kaa alone.”

“They fear me alone. They have good reason,” said Kaa. “Chattering, foolish, vain⁠—vain, foolish, and chattering⁠—are the monkeys. But a man-thing in their hands is in no good luck. They grow tired of the nuts they pick, and throw them down. They carry a branch half a day, meaning to do great things with it, and then they snap it in two. That manling is not to be envied. They called me also⁠—‘yellow fish,’ was it not?”

“Worm⁠—worm⁠—earthworm,” said Bagheera; “as well as other things which I cannot now say for shame.”

“We must remind them to speak well of their master. Aaa-sssh! We must help their wandering memories. Now, whither went they with thy cub?”

“The jungle alone knows. Toward the sunset, I believe,” said Baloo. “We had thought that thou wouldst know, Kaa.”

“I? How? I take them when they come in my way, but I do not hunt the Bandar-log⁠—or frogs⁠—or green scum on a water-hole, for that matter.”

“Up, up! Up, up! Hillo! Illo! Illo! Look up, Baloo of the Seeonee Wolf Pack!”

Baloo looked up to see where the voice came from, and there was Rann, the Kite, sweeping down with the sun shining on the upturned flanges of his wings. It was near Rann’s bedtime, but he had ranged all over the jungle looking for the bear, and missed him in the thick foliage.

“What is it?” said Baloo.

“I have seen Mowgli among the Bandar-log. He bade me tell you. I watched. The Bandar-log have taken him beyond the river to the Monkey City⁠—to the Cold Lairs. They may stay there for a night, or ten nights, or an hour. I have told the bats to watch through the dark time. That is my message. Good hunting, all you below!”

“Full gorge and a deep sleep to you, Rann!” cried Bagheera. “I will remember thee in my next kill, and put aside the head for thee alone, O best of kites!”

“It is nothing. It is nothing. The boy held the Master Word. I could have done no less,” and Rann circled up again to his roost.

“He has not forgotten to use his tongue,” said Baloo, with a chuckle of pride. “To think of one so young remembering the Master Word for the birds while he was being pulled across trees!”

“It was most firmly driven into him,” said Bagheera. “But I am proud of him, and now we must go to the Cold Lairs.”

They all knew where that place was, but few of the Jungle People ever went there, because what they called the Cold Lairs was an old deserted city, lost and buried in the jungle, and beasts seldom use a place that men have once used. The wild boar will, but the hunting-tribes do not. Besides, the monkeys lived there as much as they could be said to live anywhere, and no self-respecting animal would come within eyeshot of it except in times of drouth, when the half-ruined tanks and reservoirs held a little water.

“It is half a night’s journey⁠—at full speed,” said Bagheera. Baloo looked very serious. “I will go as fast as I can,” he said, anxiously.

“We dare not wait for thee. Follow, Baloo. We must go on the quick-foot⁠—Kaa and I.”

“Feet or no feet, I can keep abreast of all thy four,” said Kaa, shortly.

Baloo made one effort to hurry, but had to sit down panting, and so they left him to come on later, while Bagheera hurried forward, at the rocking panther-canter. Kaa said nothing, but, strive as Bagheera might, the huge Rock Python held level with him. When they came to a hill-stream, Bagheera gained, because he bounded across while Kaa swam, his head and two feet of his neck clearing the water, but on level ground Kaa made up the distance.

“By the Broken Lock that freed me,” said Bagheera, when twilight had fallen, “thou art no slow-goer.”

“I am hungry,” said Kaa. “Besides, they called me speckled frog.”

“Worm⁠—earthworm, and yellow to boot.”

“All one. Let us go on,” and Kaa seemed to pour himself along the ground, finding the shortest road with his steady eyes, and keeping to it.

In the Cold Lairs the Monkey People were not thinking of Mowgli’s friends at all. They had brought the boy to the Lost City, and were very pleased with themselves for the time. Mowgli had never seen an Indian city before, and though this was almost a heap of ruins it seemed very wonderful and splendid. Some king had built it long ago on a little hill. You could still trace the stone causeways that led up to the ruined gates where the last splinters of wood hung to the worn, rusted hinges. Trees had grown into and out of the walls; the battlements were tumbled down and decayed, and wild creepers hung out of the windows of the towers on the walls in bushy hanging clumps.

A great roofless palace crowned the hill, and the marble of the courtyards and the fountains was split and stained with red and green, and the very cobblestones in the courtyard where the king’s elephants used to live had been thrust up and apart by grasses and young trees. From the palace you could see the rows and rows of roofless houses that made up the city, looking like empty honeycombs filled with blackness; the shapeless block of stone that had been an idol in the square where four roads met; the pits and dimples at street corners where the public wells once stood, and the shattered domes of temples with wild figs sprouting on their sides.

The monkeys called the place their city, and pretended to despise the Jungle People because they lived in the forest. And yet they never knew what the buildings were made for nor how to use them. They would sit in circles on the hall of the king’s council-chamber, and scratch for fleas and pretend to be men; or they would run in and out of the roofless houses and collect pieces of plaster and old bricks in a corner, and forget where they had hidden them, and fight and cry in scuffling crowds, and then break off to play up and down the terraces of the king’s garden, where they would shake the rose-trees and the oranges in sport to see the fruit and flowers fall. They explored all the passages and dark tunnels in the palace and the hundreds of little dark rooms; but they never remembered what they had seen and what they had not, and so drifted about in ones and twos or crowds, telling one another that they were doing as men did. They drank at the tanks and made the water all muddy, and then they fought over it, and then they would all rush together in mobs and shout: “There are none in the jungle so wise and good and clever and strong and gentle as the Bandar-log.” Then all would begin again till they grew tired of the city and went back to the treetops, hoping the Jungle People would notice them.

Mowgli, who had been trained under the Law of the Jungle, did not like or understand this kind of life. The monkeys dragged him into the Cold Lairs late in the afternoon, and instead of going to sleep, as Mowgli would have done after a long journey, they joined hands and danced about and sang their foolish songs.

One of the monkeys made a speech, and told his companions that Mowgli’s capture marked a new thing in the history of the Bandar-log, for Mowgli was going to show them how to weave sticks and canes together as a protection against rain and cold. Mowgli picked up some creepers and began to work them in and out, and the monkeys tried to imitate; but in a very few minutes they lost interest and began to pull their friends’ tails or jump up and down on all fours, coughing.

“I want to eat,” said Mowgli. “I am a stranger in this part of the jungle. Bring me food, or give me leave to hunt here.”

Twenty or thirty monkeys bounded away to bring him nuts and wild pawpaws; but they fell to fighting on the road, and it was too much trouble to go back with what was left of the fruit. Mowgli was sore and angry as well as hungry, and he roamed through the empty city giving the Strangers’ Hunting Call from time to time, but no one answered him, and Mowgli felt that he had reached a very bad place indeed.

“All that Baloo has said about the Bandar-log is true,” he thought to himself. “They have no Law, no Hunting Call, and no leaders⁠—nothing but foolish words and little picking, thievish hands. So if I am starved or killed here, it will be all my own fault. But I must try to return to my own jungle. Baloo will surely beat me, but that is better than chasing silly rose-leaves with the Bandar-log.”

But no sooner had he walked to the city wall than the monkeys pulled him back, telling him that he did not know how happy he was, and pinching him to make him grateful. He set his teeth and said nothing, but went with the shouting monkeys to a terrace above the red sandstone reservoirs that were half full of rainwater. There was a ruined summerhouse of white marble in the center of the terrace, built for queens dead a hundred years ago. The domed roof had half fallen in and blocked up the underground passage from the palace by which the queens used to enter; but the walls were made of screens of marble tracery⁠—beautiful, milk-white fretwork, set with agates and cornelians and jasper and lapis lazuli, and as the moon came up behind the hill it shone through the openwork, casting shadows on the ground like black-velvet embroidery.

Sore, sleepy, and hungry as he was, Mowgli could not help laughing when the Bandar-log began, twenty at a time, to tell him how great and wise and strong and gentle they were, and how foolish he was to wish to leave them. “We are great. We are free. We are wonderful. We are the most wonderful people in all the jungle! We all say so, and so it must be true,” they shouted. “Now as you are a new listener and can carry our words back to the Jungle People so that they may notice us in future, we will tell you all about our most excellent selves.”

Mowgli made no objection, and the monkeys gathered by hundreds and hundreds on the terrace to listen to their own speakers singing the praises of the Bandar-log, and whenever a speaker stopped for want of breath they would all shout together: “This is true; we all say so.”

Mowgli nodded and blinked, and said “Yes” when they asked him a question, and his head spun with the noise. “Tabaqui, the Jackal, must have bitten all these people,” he said to himself, “and now they have the madness. Certainly this is dewanee⁠—the madness. Do they never go to sleep? Now there is a cloud coming to cover that moon. If it were only a big enough cloud I might try to run away in the darkness. But I am tired.”

That same cloud was being watched by two good friends in the ruined ditch below the city wall, for Bagheera and Kaa, knowing well how dangerous the Monkey People were in large numbers, did not wish to run any risks. The monkeys never fight unless they are a hundred to one, and few in the jungle care for those odds.

“I will go to the west wall,” Kaa whispered, “and come down swiftly with the slope of the ground in my favor. They will not throw themselves upon my back in their hundreds, but⁠—”

“I know it,” said Bagheera. “Would that Baloo were here; but we must do what we can. When that cloud covers the moon I shall go to the terrace. They hold some sort of council there over the boy.”

“Good hunting,” said Kaa, grimly, and glided away to the west wall. That happened to be the least ruined of any, and the big snake was delayed a while before he could find a way up the stones.

The cloud hid the moon, and as Mowgli wondered what would come next he heard Bagheera’s light feet on the terrace. The Black Panther had raced up the slope almost without a sound, and was striking⁠—he knew better than to waste time in biting⁠—right and left among the monkeys, who were seated round Mowgli in circles fifty and sixty deep. There was a howl of fright and rage, and then as Bagheera tripped on the rolling, kicking bodies beneath him, a monkey shouted: “There is only one here! Kill him! Kill!” A scuffling mass of monkeys, biting, scratching, tearing, and pulling, closed over Bagheera, while five or six laid hold of Mowgli, dragged him up the wall of the summerhouse, and pushed him through the hole of the broken dome. A man-trained boy would have been badly bruised, for the fall was a good ten feet, but Mowgli fell as Baloo had taught him to fall, and landed light.

“Stay there,” shouted the monkeys, “till we have killed thy friend. Later we will play with thee, if the Poison People leave thee alive.”

“We be of one blood, ye and I,” said Mowgli, quickly giving the Snake’s Call. He could hear rustling and hissing in the rubbish all round him, and gave the Call a second time to make sure.

“Down hoods all,” said half a dozen low voices. Every old ruin in India becomes sooner or later a dwelling-place of snakes, and the old summerhouse was alive with cobras. “Stand still, Little Brother, lest thy feet do us harm.”

Mowgli stood as quietly as he could, peering through the openwork and listening to the furious din of the fight round the Black Panther⁠—the yells and chatterings and scufflings, and Bagheera’s deep, hoarse cough as he backed and bucked and twisted and plunged under the heaps of his enemies. For the first time since he was born, Bagheera was fighting for his life.

“Baloo must be at hand; Bagheera would not have come alone,” Mowgli thought; and then he called aloud: “To the tank, Bagheera! Roll to the water-tanks! Roll and plunge! Get to the water!”

Bagheera heard, and the cry that told him Mowgli was safe gave him new courage. He worked his way desperately, inch by inch, straight for the reservoirs, hitting in silence.

Then from the ruined wall nearest the jungle rose up the rumbling war-shout of Baloo. The old bear had done his best, but he could not come before. “Bagheera,” he shouted, “I am here! I climb! I haste! Ahuwora! The stones slip under my feet! Wait my coming, O most infamous Bandar-log!”

He panted up the terrace only to disappear to the head in a wave of monkeys, but he threw himself squarely on his haunches, and spreading out his fore paws, hugged as many as he could hold, and then began to hit with a regular bat-bat-bat, like the flipping strokes of a paddle-wheel.

A crash and a splash told Mowgli that Bagheera had fought his way to the tank, where the monkeys could not follow. The panther lay gasping for breath, his head just out of water, while the monkeys stood three deep on the red stone steps, dancing up and down with rage, ready to spring upon him from all sides if he came out to help Baloo. It was then that Bagheera lifted up his dripping chin, and in despair gave the Snake’s Call for protection⁠—“We be of one blood, ye and I”⁠—for he believed that Kaa had turned tail at the last minute. Even Baloo, half smothered under the monkeys on the edge of the terrace, could not help chuckling as he heard the big Black Panther asking for help.

Kaa had only just worked his way over the west wall, landing with a wrench that dislodged a coping-stone into the ditch. He had no intention of losing any advantage of the ground, and coiled and uncoiled himself once or twice, to be sure that every foot of his long body was in working order.

All that while the fight with Baloo went on, and the monkeys yelled in the tank round Bagheera, and Mang, the Bat, flying to and fro, carried the news of the great battle over the jungle, till even Hathi, the Wild Elephant, trumpeted, and, far away, scattered bands of the Monkey Folk woke and came leaping along the tree-roads to help their comrades in the Cold Lairs, and the noise of the fight roused all the day-birds for miles round.

Then Kaa came straight, quickly, and anxious to kill. The fighting strength of a python is in the driving blow of his head, backed by all the strength and weight of his body. If you can imagine a lance, or a battering-ram, or a hammer, weighing nearly half a ton driven by a cool, quiet mind living in the handle of it, you can imagine roughly what Kaa was like when he fought. A python four or five feet long can knock a man down if he hits him fairly in the chest, and Kaa was thirty feet long, as you know. His first stroke was delivered into the heart of the crowd round Baloo⁠—was sent home with shut mouth in silence, and there was no need of a second. The monkeys scattered with cries of “Kaa! It is Kaa! Run! Run!”

Generations of monkeys had been scared into good behavior by the stories their elders told them of Kaa, the night-thief, who could slip along the branches as quietly as moss grows, and steal away the strongest monkey that ever lived; of old Kaa, who could make himself look so like a dead branch or a rotten stump that the wisest were deceived till the branch caught them, and then⁠—

Kaa was everything that the monkeys feared in the jungle, for none of them knew the limits of his power, none of them could look him in the face, and none had ever come alive out of his hug. And so they ran, stammering with terror, to the walls and the roofs of the houses, and Baloo drew a deep breath of relief. His fur was much thicker than Bagheera’s, but he had suffered sorely in the fight. Then Kaa opened his mouth for the first time and spoke one long hissing word, and the faraway monkeys, hurrying to the defense of the Cold Lairs, stayed where they were, cowering, till the loaded branches bent and crackled under them. The monkeys on the walls and the empty houses stopped their cries, and in the stillness that fell upon the city Mowgli heard Bagheera shaking his wet sides as he came up from the tank.

Then the clamor broke out again. The monkeys leaped higher up the walls; they clung round the necks of the big stone idols and shrieked as they skipped along the battlements; while Mowgli, dancing in the summerhouse, put his eye to the screenwork and hooted owl-fashion between his front teeth, to show his derision and contempt.

“Get the man-cub out of that trap; I can do no more,” Bagheera gasped. “Let us take the man-cub and go. They may attack again.”

“They will not move till I order them. Stay you sssso!” Kaa hissed, and the city was silent once more. “I could not come before, Brother, but I think I heard thee call”⁠—this was to Bagheera.

“I⁠—I may have cried out in the battle,” Bagheera answered. “Baloo, art thou hurt?”

“I am not sure that they have not pulled me into a hundred little bearlings,” said Baloo, gravely shaking one leg after the other. “Wow! I am sore. Kaa, we owe thee, I think, our lives⁠—Bagheera and I.”

“No matter. Where is the manling?”

“Here, in a trap. I cannot climb out,” cried Mowgli. The curve of the broken dome was above his head.

“Take him away. He dances like Mao, the Peacock. He will crush our young,” said the cobras inside.

“Hah!” said Kaa, with a chuckle, “he has friends everywhere, this manling. Stand back, Manling; and hide you, O Poison People. I break down the wall.”

Kaa looked carefully till he found a discolored crack in the marble tracery showing a weak spot, made two or three light taps with his head to get the distance, and then lifting up six feet of his body clear of the ground, sent home half a dozen full-power, smashing blows, nose-first. The screenwork broke and fell away in a cloud of dust and rubbish, and Mowgli leaped through the opening and flung himself between Baloo and Bagheera⁠—an arm round each big neck.

“Art thou hurt?” said Baloo, hugging him softly.

“I am sore, hungry, and not a little bruised; but, oh, they have handled ye grievously, my Brothers! Ye bleed.”

“Others also,” said Bagheera, licking his lips and looking at the monkey-dead on the terrace and round the tank.

“It is nothing, it is nothing if thou art safe, O my pride of all little frogs!” whimpered Baloo.

“Of that we shall judge later,” said Bagheera, in a dry voice that Mowgli did not at all like. “But here is Kaa, to whom we owe the battle and thou owest thy life. Thank him according to our customs, Mowgli.”

Mowgli turned and saw the great python’s head swaying a foot above his own.

“So this is the manling,” said Kaa. “Very soft is his skin, and he is not so unlike the Bandar-log. Have a care, Manling, that I do not mistake thee for a monkey some twilight when I have newly changed my coat.”

“We be of one blood, thou and I,” Mowgli answered. “I take my life from thee, tonight. My kill shall be thy kill if ever thou art hungry, O Kaa.”

“All thanks, Little Brother,” said Kaa, though his eyes twinkled. “And what may so bold a hunter kill? I ask that I may follow when next he goes abroad.”

“I kill nothing⁠—I am too little⁠—but I drive goats toward such as can use them. When thou art empty come to me and see if I speak the truth. I have some skill in these”⁠—he held out his hands⁠—“and if ever thou art in a trap, I may pay the debt which I owe to thee, to Bagheera, and to Baloo, here. Good hunting to ye all, my masters.”

“Well said,” growled Baloo, for Mowgli had returned thanks very prettily. The python dropped his head lightly for a minute on Mowgli’s shoulder. “A brave heart and a courteous tongue,” said he. “They shall carry thee far through the jungle, Manling. But now go hence quickly with thy friends. Go and sleep, for the moon sets, and what follows it is not well that thou shouldst see.”

The moon was sinking behind the hills and the lines of trembling monkeys huddled together on the walls and battlements looked like ragged, shaky fringes of things. Baloo went down to the tank for a drink, and Bagheera began to put his fur in order, as Kaa glided out into the center of the terrace and brought his jaws together with a ringing snap that drew all the monkeys’ eyes upon him.

“The moon sets,” he said. “Is there yet light to see?”

From the walls came a moan like the wind in the treetops: “We see, O Kaa!”

“Good! Begins now the Dance⁠—the Dance of the Hunger of Kaa. Sit still and watch.”

He turned twice or thrice in a big circle, weaving his head from right to left. Then he began making loops and figures of eight with his body, and soft, oozy triangles that melted into squares and five-sided figures, and coiled mounds, never resting, never hurrying, and never stopping his low, humming song. It grew darker and darker, till at last the dragging, shifting coils disappeared, but they could hear the rustle of the scales.

Baloo and Bagheera stood still as stone, growling in their throats, their neck-hair bristling, and Mowgli watched and wondered.

“Bandar-log,” said the voice of Kaa at last, “can ye stir foot or hand without my order? Speak!”

“Without thy order we cannot stir foot or hand, O Kaa!”

“Good! Come all one pace nearer to me.”

The lines of the monkeys swayed forward helplessly, and Baloo and Bagheera took one stiff step forward with them.

“Nearer!” hissed Kaa, and they all moved again.

Mowgli laid his hands on Baloo and Bagheera to get them away, and the two great beasts started as though they had been waked from a dream.

“Keep thy hand on my shoulder,” Bagheera whispered. “Keep it there, or I must go back⁠—must go back to Kaa. Aah!”

“It is only old Kaa making circles on the dust,” said Mowgli; “let us go”; and the three slipped off through a gap in the walls to the jungle.

“Whoof!” said Baloo, when he stood under the still trees again. “Never more will I make an ally of Kaa,” and he shook himself all over.

“He knows more than we,” said Bagheera, trembling. “In a little time, had I stayed, I should have walked down his throat.”

“Many will walk that road before the moon rises again,” said Baloo. “He will have good hunting⁠—after his own fashion.”

“But what was the meaning of it all?” said Mowgli, who did not know anything of a python’s powers of fascination. “I saw no more than a big snake making foolish circles till the dark came. And his nose was all sore. Ho! Ho!”

“Mowgli,” said Bagheera, angrily, “his nose was sore on thy account; as my ears and sides and paws, and Baloo’s neck and shoulders are bitten on thy account. Neither Baloo nor Bagheera will be able to hunt with pleasure for many days.”

“It is nothing,” said Baloo; “we have the man-cub again.”

“True; but he has cost us most heavily in time which might have been spent in good hunting, in wounds, in hair⁠—I am half plucked along my back⁠—and last of all, in honor. For, remember, Mowgli, I, who am the Black Panther, was forced to call upon Kaa for protection, and Baloo and I were both made stupid as little birds by the Hunger-Dance. All this, Man-cub, came of thy playing with the Bandar-log.”

“True; it is true,” said Mowgli, sorrowfully. “I am an evil man-cub, and my stomach is sad in me.”

“Mf! What says the Law of the Jungle, Baloo?”

Baloo did not wish to bring Mowgli into any more trouble, but he could not tamper with the Law, so he mumbled, “Sorrow never stays punishment. But remember, Bagheera, he is very little.”

“I will remember; but he has done mischief; and blows must be dealt now. Mowgli, hast thou anything to say?”

“Nothing. I did wrong. Baloo and thou art wounded. It is just.”

Bagheera gave him half a dozen love-taps; from a panther’s point of view they would hardly have waked one of his own cubs, but for a seven year-old boy they amounted to as severe a beating as you could wish to avoid. When it was all over Mowgli sneezed, and picked himself up without a word.

“Now,” said Bagheera, “jump on my back, Little Brother, and we will go home.”

One of the beauties of Jungle Law is that punishment settles all scores. There is no nagging afterward.

Mowgli laid his head down on Bagheera’s back and slept so deeply that he never waked when he was put down by Mother Wolf’s side in the home-cave.

Here we go in a flung festoon,
Halfway up to the jealous moon!
Don’t you envy our pranceful bands?
Don’t you wish you had extra hands?
Wouldn’t you like if your tails were⁠—so⁠—
Curved in the shape of a Cupid’s bow?
Now you’re angry, but⁠—never mind,
Brother, thy tail hangs down behind!

Here we sit in a branchy row,
Thinking of beautiful things we know;
Dreaming of deeds that we mean to do,
All complete, in a minute or two⁠—
Something noble and grand and good,
Won by merely wishing we could.
Now we’re going to⁠—never mind,
Brother, thy tail hangs down behind!

All the talk we ever have heard
Uttered by bat or beast or bird⁠—
Hide or fin or scale or feather⁠—
Jabber it quickly and all together!
Excellent! Wonderful! Once again!
Now we are talking just like men.
Let’s pretend we are⁠ ⁠… never mind,
Brother, thy tail hangs down behind!
This is the way of the Monkey-kind.

Then join our leaping lines that scumfish through the pines,
That rocket by where, light and high, the wild-grape swings.
By the rubbish in our wake, and the noble noise we make,
Be sure, be sure, we’re going to do some splendid things!$kitap$, 4273) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
