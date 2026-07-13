//#include <QCoreApplication>
#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{

	QGuiApplication app(argc, argv);

	// set core data
	QCoreApplication::setApplicationName(APP_APPLICATIONNAME);
	QCoreApplication::setOrganizationName(APP_ORGANIZATIONNAME);
	QCoreApplication::setOrganizationDomain(QString(APP_ORGANIZATIONDOMAIN).split(u'.')[0] + "." + QString(APP_ORGANIZATIONDOMAIN).split(u'.')[1]);
	QCoreApplication::setApplicationVersion(APP_VERSION);


	QQmlApplicationEngine engine;

	const QUrl url("qrc:/iTAC_scrap/Main.qml");
	QObject::connect(
		&engine,
		&QQmlApplicationEngine::objectCreationFailed,
		&app,
		[]() { QCoreApplication::exit(-1); },
		Qt::QueuedConnection);
	engine.load(url);

	return app.exec();
}
