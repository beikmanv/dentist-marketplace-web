// lib/i18n.dart
/// Super-light bilingual labels for demo: Turkish (English)
library i18n;

String t(String key) => _labels[key] ?? key;

const Map<String, String> _labels = {
  // App & common
  'app.title': 'Diş Pazaryeri (Dental Marketplace)',
  'action.logout': 'Çıkış (Sign out)',
  'action.close': 'Kapat (Close)',
  'action.map': 'Harita (Map)',
  'action.chat': 'Sohbet (Chat)',
  'action.send': 'Gönder (Send)',
  'action.accept': 'Kabul Et (Accept)',
  'action.completed': 'Tamamlandı (Completed)',
  'action.markCompleted': 'Tamamlandı İşaretle (Mark Completed)',
  'status.requested': 'Talep Edildi (Requested)',
  'status.accepted': 'Kabul Edildi (Accepted)',
  'status.completed': 'Tamamlandı (Completed)',

  // Login
  'login.title': 'Giriş (Demo)',
  'login.choose': 'Giriş yapmak için bir demo kullanıcı seçin: (Choose a demo user to sign in:)',
  'login.rolesInfo': 'Bu demoda parola yok. Rol arayüzü belirler. (No passwords; role drives the UI.)',

  // Home (hero + actions)
  'dentist.headline': 'Diş hekimi, tedarikçi ve laboratuvarı bağlayın (Connect dentists, suppliers, and labs)',
  'dentist.subhead': 'Tek yerden talep gönderin, teklifler alın, sohbet edin, konum takibi yapın ve siparişi tamamlayın. (Post requests, receive bids, chat, track locations, and complete orders — all in one place.)',
  'dentist.getStarted': 'Başla (Get Started)',
  'dentist.viewRequests': 'Talepleri Görüntüle (View Requests)',

  'dentist.action.materialOrder.title': 'Malzeme Siparişi (Material Order)',
  'dentist.action.materialOrder.sub': 'Malzeme seç, mesafe belirle, talep oluştur (Select materials, set distance, post request)',
  'dentist.action.labRequest.title': 'Laboratuvar Talebi (Laboratory Request)',
  'dentist.action.labRequest.sub': 'İzlenim gönder / laboratuvar işi (Send impression / lab work)',
  'dentist.action.myRequests.title': 'Taleplerim (My Requests)',
  'dentist.action.myRequests.sub': 'Durum takibi, sohbet, harita (Track status, chat, map)',
  'dentist.action.browse.title': 'Taleplere Göz At (Browse Requests)',
  'dentist.action.browse.sub': 'Teklif ver (Respond with a bid)',

  // New Request
  'newRequest.title': 'Yeni Talep (New Request)',
  'newRequest.selectMaterials': 'Malzemeleri Seç (Select materials)',
  'newRequest.maxDistance': 'Azami mesafe (km) (Max distance (km))',
  'newRequest.post': 'Talep Gönder (Post Request)',
  'snack.requestPosted': 'Talep oluşturuldu. (Request posted.)',

  // Requests list
  'requests.title': 'Talepler (Requests)',
  'requests.new': 'Yeni Talep (New Request)',

  // Request detail
  'detail.title.prefix': 'Talep #',
  'detail.materials': 'Malzemeler (Materials)',
  'detail.bids': 'Teklifler (Bids)',
  'detail.accepted': 'Kabul Edilen (Accepted)',
  'detail.radius': 'Yarıçap (Radius)',
  'detail.dentist': 'Diş Hekimi (Dentist)',

  // Bids / chat
  'bid.price': 'Fiyat (Price)',
  'bid.eta': 'Tahmini Süre (ETA)',
  'snack.bidSent': 'Teklif gönderildi. (Bid sent.)',
  'chat.title': 'Talep Sohbeti (Request Chat)',
  'chat.placeholder': 'Mesaj... (Message...)',

  // Map
  'map.title': 'Canlı Harita (Demo) (Live Map (Demo))',
};
