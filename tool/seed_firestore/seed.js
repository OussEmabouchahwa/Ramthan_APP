// Uploads the prophets stories to Firestore (collection "stories").
//
// 1. Firebase console → Project settings → Service accounts →
//    "Generate new private key" → save it here as service-account.json
//    (NEVER commit this file: it is a secret key).
// 2. In this folder:
//      npm install
//      npm run seed
//
// To add or change a story: edit assets/data/stories.json, run again.

const admin = require('firebase-admin');
const path = require('path');
const fs = require('fs');

const keyFile = path.join(__dirname, 'service-account.json');
if (!fs.existsSync(keyFile)) {
  console.error('Missing service-account.json (see the comment at the top).');
  process.exit(1);
}

admin.initializeApp({ credential: admin.credential.cert(require(keyFile)) });
const db = admin.firestore();

const storiesFile = path.join(__dirname, '..', '..', 'assets', 'data', 'stories.json');
const { stories } = JSON.parse(fs.readFileSync(storiesFile, 'utf8'));

(async () => {
  const batch = db.batch();
  for (const story of stories) {
    const { id, ...data } = story;
    batch.set(db.collection('stories').doc(id), data);
  }
  await batch.commit();
  console.log(`Uploaded ${stories.length} stories.`);
})();
