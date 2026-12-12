# Royal Cards — Flutter शुरुआती प्रोजेक्ट

यह Flutter ऐप का शुरुआती source project है। इसमें Royal Cards का dark purple/gold home UI, तीन गेम के entry screens और Admin Panel का संरचनात्मक preview है।

## अभी क्या काम करता है
- Home screen से तीनों गेम स्क्रीन खोलना
- Rules & Regulations के शुरुआती सूचना पेज खोलना
- Admin Panel preview खोलना

## अभी क्या नहीं बना है
- असली कार्ड बाँटना/गेम नियम इंजन
- ऑनलाइन multiplayer और room synchronization
- Login, Firebase database और server-side authorization
- असली Admin transactions/audit log
- APK (इस workspace में Flutter/Android SDK उपलब्ध न होने के कारण compile नहीं की गई)

## APK बनाने का तरीका
1. इस प्रोजेक्ट को GitHub repository में upload करें।
2. GitHub में Actions tab खोलें।
3. `Build Android APK` workflow चुनकर `Run workflow` दबाएँ।
4. सफल build के बाद workflow के Artifacts से `royal-cards-release-apk` डाउनलोड करें।

Workflow Flutter stable setup करके Android APK build करता है। Firebase जोड़ने से पहले Firebase project और Android app registration अलग से करनी होगी।

## महत्वपूर्ण
कॉइन केवल गैर-नकद मनोरंजन पॉइंट्स होंगे। नकद दाँव, जमा, निकासी या पैसे में बदलने की सुविधा इस प्रोजेक्ट में शामिल नहीं है।
