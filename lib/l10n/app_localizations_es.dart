// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'NEXORA';

  @override
  String goodMorning(Object name) {
    return 'Buenos días, $name';
  }

  @override
  String goodAfternoon(Object name) {
    return 'Buenas tardes, $name';
  }

  @override
  String goodEvening(Object name) {
    return 'Buenas noches, $name';
  }

  @override
  String goodNight(Object name) {
    return 'Buenas noches, $name';
  }

  @override
  String get navHome => 'Inicio';

  @override
  String get navActivity => 'Actividad';

  @override
  String get navTransport => 'Transporte';

  @override
  String get navWeather => 'Clima';

  @override
  String get navMusic => 'Música';

  @override
  String get navProfile => 'Perfil';

  @override
  String get communicationTitle => 'Comunicación';

  @override
  String get transportationTitle => 'Transporte';

  @override
  String get weatherTitle => 'Clima';

  @override
  String get musicTitle => 'Música';

  @override
  String get profileTitle => 'Perfil y Ajustes';

  @override
  String get userDetails => 'Detalles del Usuario';

  @override
  String get editProfile => 'Editar';

  @override
  String get saveChanges => 'Guardar';

  @override
  String get favoriteSongs => 'Canciones Favoritas';

  @override
  String get noFavoriteSongs =>
      'Aún no hay canciones favoritas. Toca el corazón en Música.';

  @override
  String get appearanceTheme => 'Tema de la App';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get languageSection => 'Idioma';

  @override
  String get notificationsSection => 'Notificaciones';

  @override
  String get notifPriorityEmails => 'Correos Prioritarios';

  @override
  String get notifPriorityEmailsSub => 'Alertas para mensajes urgentes';

  @override
  String get notifRideUpdates => 'Actualizaciones de Viaje';

  @override
  String get notifRideUpdatesSub => 'Despacho del conductor y tiempo estimado';

  @override
  String get notifWeatherAlerts => 'Avisos Meteorológicos';

  @override
  String get notifWeatherAlertsSub => 'Alertas de viento fuerte y lluvia';

  @override
  String get notifMusicDigest => 'Música y Resumen';

  @override
  String get notifMusicDigestSub => 'Reproducción y resumen diario';

  @override
  String get replayOnboarding => 'Ver Introducción';

  @override
  String get recentNotifications => 'Notificaciones Recientes';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get firstSetup => 'Configuración Inicial';

  @override
  String get skip => 'Omitir';

  @override
  String get next => 'Siguiente';

  @override
  String get goDashboard => 'Ir al Panel';

  @override
  String get featureEmail => 'Correo';

  @override
  String get featureRides => 'Viajes';

  @override
  String get welcomeTitle => 'Bienvenido a NEXORA';

  @override
  String get welcomeSubtitle =>
      'Tu centro de control diario. Reúne correos, viajes en vivo, clima y música en una vista clara.';

  @override
  String get cardCommTitle => 'Comunicación y Alertas';

  @override
  String get cardCommSub => 'Correos no leídos y prioridad';

  @override
  String get cardRideTitle => 'Viajes y Transporte';

  @override
  String get cardRideSub => 'Tiempos en vivo y próximos viajes';

  @override
  String get cardWeatherTitle => 'Clima Local';

  @override
  String get cardWeatherSub => 'Pronósticos y avisos de viento';

  @override
  String get cardMusicTitle => 'Música y Reproducción';

  @override
  String get cardMusicSub => 'Mini reproductor y cola';

  @override
  String get pickCardsTitle => 'Elige tus Tarjetas Diarias';

  @override
  String get pickCardsSubtitle =>
      'Selecciona los servicios que deseas ver en tu panel principal. Puedes cambiarlos luego.';

  @override
  String get permLocationTitle => 'Acceso a Ubicación';

  @override
  String get permLocationSub =>
      'Mejora el pronóstico local y los puntos de recogida.';

  @override
  String get permNotifTitle => 'Notificaciones Prioritarias';

  @override
  String get permNotifSub =>
      'Muestra primero viajes próximos, correos urgentes y alertas climáticas.';

  @override
  String get readyTitle => 'Todo Listo';

  @override
  String get readySubtitle =>
      'Tu panel inteligente está configurado y listo para tu resumen matutino.';

  @override
  String get trackRide => 'Seguir Viaje';

  @override
  String get rideArriving => 'Viaje Llegando';

  @override
  String get onTime => 'A Tiempo';

  @override
  String get weatherLabel => 'Clima';

  @override
  String get tempCloudyShort => 'F • Nublado';

  @override
  String get windAdvisory => 'Aviso de Viento';

  @override
  String get inboxLabel => 'Bandeja';

  @override
  String priorityCountLabel(int count) {
    return '$count Prioritarios';
  }

  @override
  String get nowPlaying => 'Reproduciendo';

  @override
  String get paused => 'En Pausa';

  @override
  String unreadPrioritySummary(int unread, int priority) {
    return '$unread sin leer • $priority prioritarios';
  }

  @override
  String get unreadLabel => 'Sin leer';

  @override
  String get priorityLabel => 'Prioridad';

  @override
  String get alertsLabel => 'Alertas';

  @override
  String get filterAll => 'Todos';

  @override
  String filterUnreadCount(int count) {
    return 'Sin leer ($count)';
  }

  @override
  String get filterTimeline => 'Cronología';

  @override
  String get inboxMessages => 'Mensajes';

  @override
  String get updatedAgo => 'Actualizado hace 2m';

  @override
  String get allCaughtUp => '¡Todo al día! No hay mensajes sin leer.';

  @override
  String get activityTimeline => 'Cronología de Actividad';

  @override
  String get todayLabel => 'Hoy';

  @override
  String get closeLabel => 'Cerrar';

  @override
  String liveEta(String eta) {
    return 'En vivo • ETA $eta';
  }

  @override
  String arrivingIn(String eta) {
    return 'Llega en $eta';
  }

  @override
  String get pickupLabel => 'RECOGIDA';

  @override
  String get dropoffLabel => 'DESTINO';

  @override
  String get upcomingRides => 'Próximos Viajes';

  @override
  String scheduledCount(int count) {
    return '$count Programados';
  }

  @override
  String get recentTripHistory => 'Historial Reciente';

  @override
  String get last7Days => 'Últimos 7 días';

  @override
  String callingDriver(String name) {
    return 'Llamando a $name...';
  }

  @override
  String openingChatWith(String name) {
    return 'Abriendo chat con $name...';
  }

  @override
  String get humidityLabel => 'Humedad';

  @override
  String get windLabel => 'Viento';

  @override
  String get uvIndexLabel => 'Índice UV';

  @override
  String get hourlyForecast => 'Pronóstico por Hora';

  @override
  String get sevenDayForecast => 'Pronóstico de 7 Días';

  @override
  String get nowLabel => 'Ahora';

  @override
  String get upNextLabel => 'A CONTINUACIÓN';

  @override
  String nowPlayingTrack(String title) {
    return 'Reproduciendo $title';
  }

  @override
  String get fieldName => 'Nombre';

  @override
  String get fieldRoleCity => 'Rol y Ciudad';

  @override
  String get fieldEmail => 'Correo';

  @override
  String get fieldPhone => 'Teléfono';

  @override
  String get changesSaved => 'Cambios guardados';

  @override
  String get onlineLabel => 'En línea';

  @override
  String get typeMessageHint => 'Escribe un mensaje...';

  @override
  String get quickReplyPickup => 'Estoy en el punto de recogida';

  @override
  String get quickReplyWait => 'Llego en 2 minutos';

  @override
  String get quickReplyThanks => '¡Gracias, nos vemos pronto!';

  @override
  String get driverAutoReply =>
      '¡Entendido! Llegaré frente a 450 Mission St en breve.';

  @override
  String get replyLabel => 'Responder';

  @override
  String get moreSettings => 'Más Ajustes';

  @override
  String get emailReplyReceived => '¡Recibido, gracias!';

  @override
  String get emailReplyReview => 'Lo revisaré pronto';

  @override
  String get emailReplyDiscuss => 'Hablemos hoy';

  @override
  String get emailAutoReply =>
      '¡Gracias! Recibí tu mensaje y responderé pronto.';

  @override
  String get chatDriverGreeting =>
      'Hola Alex, estoy a 4 min en un Polestar 2 Midnight (8XLR402).';

  @override
  String get chatUserReply =>
      'Genial, estoy cerca de la entrada principal en 450 Mission St.';
}
