// ÖRNEK İÇERİK
// Her kitap 5 dilde: Türkçe, English, Oʻzbekcha, العربية, Español.
// Kitaplar telif süresi dolmuş klasikler ve uygulama için yazılmış çocuk masallarıdır.
// Metinler kısa örnek bölümlerdir. Gerçek kitaplar sunucudan (Supabase) gelecek.

export type Lang = 'tr' | 'en' | 'uz' | 'ar' | 'es';

export const LANGS: { id: Lang; label: string; rtl?: boolean }[] = [
  { id: 'tr', label: 'Türkçe' },
  { id: 'en', label: 'English' },
  { id: 'uz', label: 'Oʻzbekcha' },
  { id: 'ar', label: 'العربية', rtl: true },
  { id: 'es', label: 'Español' },
];

export const isRtl = (l: Lang) => l === 'ar';

export type CategoryId =
  | 'roman'
  | 'klasik'
  | 'polisiye'
  | 'fantastik'
  | 'bilimkurgu'
  | 'tarih'
  | 'felsefe'
  | 'siir'
  | 'tiyatro'
  | 'oyku'
  | 'kisisel'
  | 'is'
  | 'cocuk';

// Etiketler arayüz diline göre src/i18n içinden gelir
export const CATEGORY_IDS: CategoryId[] = ['roman', 'klasik', 'polisiye', 'fantastik', 'bilimkurgu', 'tarih', 'felsefe', 'siir', 'tiyatro', 'oyku', 'kisisel', 'is', 'cocuk'];

export type Chapter = { title: string; text: string; durationSec: number };
export type Edition = { title: string; chapters: Chapter[] };

export type Book = {
  id: string;
  title: string; // Türkçe başlık (varsayılan)
  author: string;
  categories: CategoryId[];
  color: string; // kapak rengi — ekranlar bu rengi alır
  ink: string; // kapak üzerindeki yazı rengi
  description: Record<'tr' | 'en' | 'uz', string>;
  editions: Partial<Record<Lang, Edition>>;
  kids?: { ageGroup: '3-5' | '6-8' | '9-12' };
  coverUrl?: string; // admin panelinden yüklenen kapak resmi (yoksa renkli kapak çizilir)
};

// Her anlatıcı bir Azure sesine bağlı. Seslendirme betiği (scripts/generate-audio.ts) bunu kullanır.
export type Narrator = { id: string; name: string; style: string; tone: 'calm' | 'deep' | 'energetic' | 'warm'; gender: 'female' | 'male'; lang: Lang; voice: string; rate?: string; pitch?: string };

// voice: sesin üretildiği Azure sesi (asıl liste scripts/generate-audio.mjs içinde; orası esas alınır)
export const NARRATORS: Narrator[] = [
  { id: 'deniz', name: 'Deniz', style: 'Sakin · Kadın', tone: 'calm', gender: 'female', lang: 'tr', voice: 'tr-TR-EmelNeural', rate: '-5%' },
  { id: 'kerem', name: 'Kerem', style: 'Derin · Erkek', tone: 'deep', gender: 'male', lang: 'tr', voice: 'en-US-BrianMultilingualNeural', rate: '-5%' },
  { id: 'elif', name: 'Elif', style: 'Enerjik · Kadın', tone: 'energetic', gender: 'female', lang: 'tr', voice: 'de-DE-SeraphinaMultilingualNeural' },
  { id: 'emma', name: 'Emma', style: 'Calm · Female', tone: 'calm', gender: 'female', lang: 'en', voice: 'en-US-JennyNeural', rate: '-5%' },
  { id: 'james', name: 'James', style: 'Warm · Male', tone: 'warm', gender: 'male', lang: 'en', voice: 'en-GB-RyanNeural' },
  { id: 'malika', name: 'Malika', style: 'Sokin · Ayol', tone: 'calm', gender: 'female', lang: 'uz', voice: 'uz-UZ-MadinaNeural', rate: '-5%' },
  { id: 'jasur', name: 'Jasur', style: 'Chuqur · Erkak', tone: 'deep', gender: 'male', lang: 'uz', voice: 'uz-UZ-SardorNeural' },
  { id: 'layla', name: 'ليلى', style: 'هادئة · أنثى', tone: 'calm', gender: 'female', lang: 'ar', voice: 'ar-SA-ZariyahNeural', rate: '-5%' },
  { id: 'omar', name: 'عمر', style: 'عميق · ذكر', tone: 'deep', gender: 'male', lang: 'ar', voice: 'ar-SA-HamedNeural' },
  { id: 'lucia', name: 'Lucía', style: 'Serena · Mujer', tone: 'calm', gender: 'female', lang: 'es', voice: 'es-ES-ElviraNeural', rate: '-5%' },
  { id: 'mateo', name: 'Mateo', style: 'Cálido · Hombre', tone: 'warm', gender: 'male', lang: 'es', voice: 'es-ES-AlvaroNeural' },
];

/** Anlatıcının tarzı, uygulamanın dilinde ("Sakin · Kadın" / "Calm · Female" / "Sokin · Ayol") */
export function narratorStyle(n: Narrator, t: (k: `narr.${Narrator['tone'] | Narrator['gender']}`) => string) {
  return `${t(`narr.${n.tone}`)} · ${t(`narr.${n.gender}`)}`;
}

type L5 = Record<Lang, string>;
type RawBook = Omit<Book, 'editions'> & { titles: L5; chapters: { title: L5; text: L5 }[] };

// Okuma hızı yaklaşık saniyede 2.5 kelime (1x hızda)
const dur = (text: string) => Math.max(20, Math.round(text.split(/\s+/).length / 2.5));

function build(raw: RawBook): Book {
  const { titles, chapters, ...rest } = raw;
  const editions: Partial<Record<Lang, Edition>> = {};
  for (const l of LANGS) {
    editions[l.id] = {
      title: titles[l.id],
      chapters: chapters.map((c) => ({ title: c.title[l.id], text: c.text[l.id], durationSec: dur(c.text[l.id]) })),
    };
  }
  return { ...rest, editions };
}

const RAW: RawBook[] = [
  // ---------- ÇOCUK KİTAPLARI (uygulama için yazılmış özgün masallar) ----------
  {
    id: 'pofuduk',
    title: 'Uykucu Ayı Pofuduk',
    author: 'Baykuş Bilge',
    categories: ['cocuk'],
    color: '#FF8A5B',
    ink: '#FFFFFF',
    description: {
      tr: 'Pofuduk ayı uyumadan önce bütün yıldızlara iyi geceler demek ister.',
      en: 'Fluffy the bear wants to say good night to every star before he sleeps.',
      uz: 'Paxmoq ayiq uxlashdan oldin hamma yulduzlarga xayrli tun demoqchi.',
    },
    kids: { ageGroup: '3-5' },
    titles: { tr: 'Uykucu Ayı Pofuduk', en: 'Sleepy Bear Fluffy', uz: 'Uyquchi ayiq Paxmoq', ar: 'الدبّ النعسان بوفي', es: 'El oso dormilón Peluchín' },
    chapters: [
      {
        title: { tr: 'İyi Geceler Yıldızlar', en: 'Good Night Stars', uz: 'Xayrli tun, yulduzlar', ar: 'تصبحين على خير يا نجوم', es: 'Buenas noches, estrellas' },
        text: {
          tr: 'Pofuduk ayı çok uykuluydu. Ama önce yıldızlara iyi geceler demek istedi. Mağarasından çıktı ve gökyüzüne baktı. Bir, iki, üç yıldız göz kırptı. İyi geceler dedi Pofuduk ve kocaman esnedi.',
          en: 'Fluffy the bear was very sleepy. But first he wanted to say good night to the stars. He walked out of his cave and looked at the sky. One, two, three stars winked at him. Good night, said Fluffy, and gave a big yawn.',
          uz: 'Paxmoq ayiqning uyqusi juda kelgan edi. Lekin avval yulduzlarga xayrli tun demoqchi boʻldi. U gʻoridan chiqib, osmonga qaradi. Bir, ikki, uch yulduz unga koʻz qisdi. Xayrli tun, dedi Paxmoq va katta esnadi.',
          ar: 'كان الدبّ بوفي نعسانًا جدًّا. لكنّه أراد أولًا أن يقول للنجوم تصبحين على خير. خرج من كهفه ونظر إلى السماء. نجمة، نجمتان، ثلاث نجمات غمزت له. تصبحين على خير، قال بوفي وتثاءب تثاؤبًا كبيرًا.',
          es: 'El oso Peluchín tenía mucho sueño. Pero antes quería dar las buenas noches a las estrellas. Salió de su cueva y miró al cielo. Una, dos, tres estrellas le guiñaron un ojo. Buenas noches, dijo Peluchín, y bostezó muy fuerte.',
        },
      },
    ],
  },
  {
    id: 'kaplumbaga',
    title: "Ay'a Giden Kaplumbağa",
    author: 'Baykuş Bilge',
    categories: ['cocuk'],
    color: '#8B5CF6',
    ink: '#FFFFFF',
    description: {
      tr: 'Yavaş ama kararlı Tosbi, Ay’a gitmeye karar verir.',
      en: 'Slow but determined Tosbi decides to go to the Moon.',
      uz: 'Sekin, lekin qatʼiyatli Tosbi Oyga borishga qaror qiladi.',
    },
    kids: { ageGroup: '6-8' },
    titles: { tr: "Ay'a Giden Kaplumbağa", en: 'The Turtle Who Went to the Moon', uz: 'Oyga borgan toshbaqa', ar: 'السلحفاة التي ذهبت إلى القمر', es: 'La tortuga que fue a la Luna' },
    chapters: [
      {
        title: { tr: 'Tosbi Karar Veriyor', en: 'Tosbi Decides', uz: 'Tosbi qaror qiladi', ar: 'توسبي تقرّر', es: 'Tosbi decide' },
        text: {
          tr: 'Tosbi küçük bir kaplumbağaydı. Her gece göldeki Ay’a bakardı. Bir gün dedi ki: Ben Ay’a gideceğim! Arkadaşları güldü. Ama Tosbi adım adım yola çıktı. Çünkü yavaş gitmek, hiç gitmemekten iyiydi.',
          en: 'Tosbi was a little turtle. Every night he looked at the Moon on the lake. One day he said: I will go to the Moon! His friends laughed. But Tosbi set off, step by step. Because going slowly is better than not going at all.',
          uz: 'Tosbi kichkina toshbaqa edi. Har kecha koʻldagi Oyga qarardi. Bir kuni dedi: Men Oyga boraman! Doʻstlari kulishdi. Lekin Tosbi qadamma-qadam yoʻlga chiqdi. Chunki sekin borish umuman bormaslikdan yaxshiroq edi.',
          ar: 'كانت توسبي سلحفاةً صغيرة. كلّ ليلة كانت تنظر إلى القمر في البحيرة. وذات يوم قالت: سأذهب إلى القمر! ضحك أصدقاؤها. لكنّ توسبي انطلقت خطوةً خطوة. لأنّ السير ببطء خيرٌ من عدم السير أبدًا.',
          es: 'Tosbi era una tortuguita. Cada noche miraba la Luna en el lago. Un día dijo: ¡Iré a la Luna! Sus amigos se rieron. Pero Tosbi se puso en camino, paso a paso. Porque ir despacio es mejor que no ir nunca.',
        },
      },
    ],
  },
  {
    id: 'bulutlar',
    title: 'Renkli Bulutlar',
    author: 'Baykuş Bilge',
    categories: ['cocuk'],
    color: '#22A85A',
    ink: '#FFFFFF',
    description: {
      tr: 'Gökyüzündeki bulutlar bir sabah rengârenk uyanır.',
      en: 'One morning the clouds in the sky wake up in every colour.',
      uz: 'Bir kuni ertalab osmondagi bulutlar rang-barang uygʻonadi.',
    },
    kids: { ageGroup: '3-5' },
    titles: { tr: 'Renkli Bulutlar', en: 'Colourful Clouds', uz: 'Rangli bulutlar', ar: 'الغيوم الملوّنة', es: 'Nubes de colores' },
    chapters: [
      {
        title: { tr: 'Kırmızı Bulut', en: 'The Red Cloud', uz: 'Qizil bulut', ar: 'الغيمة الحمراء', es: 'La nube roja' },
        text: {
          tr: 'Bir sabah bulutlar uyandığında hepsi farklı renkteydi. Biri kırmızı, biri sarı, biri mavi. Kırmızı bulut güneşe sordu: Ben neden kırmızıyım? Güneş gülümsedi: Çünkü bugün çok mutlusun!',
          en: 'One morning, when the clouds woke up, each was a different colour. One red, one yellow, one blue. The red cloud asked the sun: Why am I red? The sun smiled: Because today you are very happy!',
          uz: 'Bir kuni ertalab bulutlar uygʻonganida, har biri boshqa rangda edi. Biri qizil, biri sariq, biri koʻk. Qizil bulut quyoshdan soʻradi: Men nega qizilman? Quyosh jilmaydi: Chunki bugun sen juda xursandsan!',
          ar: 'في صباحٍ ما، حين استيقظت الغيوم، كانت كلّ واحدةٍ بلونٍ مختلف. واحدة حمراء، وواحدة صفراء، وواحدة زرقاء. سألت الغيمة الحمراء الشمس: لماذا أنا حمراء؟ ابتسمت الشمس: لأنّكِ سعيدةٌ جدًّا اليوم!',
          es: 'Una mañana, cuando las nubes despertaron, cada una era de un color distinto. Una roja, una amarilla, una azul. La nube roja le preguntó al sol: ¿Por qué soy roja? El sol sonrió: ¡Porque hoy estás muy feliz!',
        },
      },
    ],
  },
];

/** Uygulamanın içinde gelen kitaplar: sadece çocuk masalları (yetişkin kitapları sunucudan gelir) */
export const BUILTIN_BOOKS: Book[] = RAW.map(build);

// Şu an gösterilen katalog. Uygulama açılırken sunucudaki kitaplarla değiştirilir (src/lib/catalog.ts).
// Diziler yerinde güncellenir ki onları kullanan her ekran aynı listeyi görsün.
export const BOOKS: Book[] = [...BUILTIN_BOOKS];

// Karşılama ekranında süzülen kapaklar (sadece kapak çizimi için; içerik sunucudan gelir)
const cover = (id: string, title: string, author: string, categories: CategoryId[], color: string, ink: string): Book => ({
  id, title, author, categories, color, ink, description: { tr: '', en: '', uz: '' }, editions: {},
});
export const WELCOME_BOOKS: Book[] = [
  cover('kurk-mantolu-madonna', 'Kürk Mantolu Madonna', 'Sabahattin Ali', ['roman', 'klasik'], '#3B4A5C', '#F1E6D8'),
  cover('otkan-kunlar', 'O‘tkan kunlar', 'Abdulla Qodiriy', ['roman', 'klasik'], '#1F4D3A', '#F3E9D2'),
  cover('gatsby', 'The Great Gatsby', 'F. Scott Fitzgerald', ['roman', 'klasik'], '#1E3A4A', '#F3E6C8'),
  cover('dracula', 'Dracula', 'Bram Stoker', ['fantastik', 'klasik'], '#4A1418', '#F6E0DC'),
];
export const adultBooks: Book[] = BOOKS.filter((b) => !b.kids);
export const kidsBooks: Book[] = BOOKS.filter((b) => !!b.kids);

export function setCatalog(list: Book[]) {
  if (!list.length) return; // sunucuda yayında kitap yoksa örnek kitaplar kalır
  BOOKS.splice(0, BOOKS.length, ...list);
  adultBooks.splice(0, adultBooks.length, ...list.filter((b) => !b.kids));
  kidsBooks.splice(0, kidsBooks.length, ...list.filter((b) => !!b.kids));
}

export const getBook = (id: string) => BOOKS.find((b) => b.id === id);

/** Okuma süresinden tahmini dinleme süresi (saniye) */
export const estimateDuration = dur;

/** Kitabın mevcut dillerinden tercih edilene en yakını */
export function pickLang(book: Book, preferred: Lang): Lang {
  if (book.editions[preferred]) return preferred;
  if (book.editions.tr) return 'tr';
  return Object.keys(book.editions)[0] as Lang;
}

/** Kullanıcının dilinde baskısı olan kitapları öne alır (sıra bozulmaz) */
export const ownLangFirst = (list: Book[], lang: Lang) => [...list].sort((a, b) => (b.editions[lang] ? 1 : 0) - (a.editions[lang] ? 1 : 0));

/** Kitabın verilen dildeki başlığı */
export const bookTitle = (book: Book, lang: Lang) => book.editions[lang]?.title ?? book.title;

export const bookLangs = (book: Book) => LANGS.filter((l) => !!book.editions[l.id]);

export const totalDuration = (book: Book, lang: Lang) =>
  (book.editions[lang]?.chapters ?? []).reduce((s, c) => s + c.durationSec, 0);

export function formatTime(sec: number) {
  const s = Math.max(0, Math.floor(sec));
  const m = Math.floor(s / 60);
  const r = s % 60;
  return `${m}:${r.toString().padStart(2, '0')}`;
}
