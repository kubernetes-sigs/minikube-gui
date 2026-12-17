/*
Copyright 2022 The Kubernetes Authors All rights reserved.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

#include <QApplication>

#ifndef QT_NO_SYSTEMTRAYICON

#include "window.h"

#include <QMessageBox>
#include <QTimer>

int main(int argc, char *argv[])
{
    Q_INIT_RESOURCE(minikube);

    QCoreApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);

    QApplication app(argc, argv);

    if (QSystemTrayIcon::isSystemTrayAvailable()) {
	QApplication::setQuitOnLastWindowClosed(false);
    }

    Window window;
    window.show();

    QString screenshotDirectory;
    for (int i = 1; i < argc; ++i) {
        const QString argument = QString::fromLocal8Bit(argv[i]);
        if (argument == "--screenshot" && i + 1 < argc) {
            screenshotDirectory = QString::fromLocal8Bit(argv[++i]);
        } else if (argument.startsWith("--screenshot=")) {
            screenshotDirectory = argument.section('=', 1);
        }
    }

    if (!screenshotDirectory.isEmpty()) {
        QTimer::singleShot(1500, [&window, &app, screenshotDirectory]() {
            app.exit(window.saveScreenshots(screenshotDirectory) ? 0 : 1);
        });
    }

    return app.exec();
}

#else

#include <QLabel>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);

    QLabel *label = new QLabel("System tray is not supported on this machine.");
    label->setWordWrap(true);
    label->show();

    app.exec();
}

#endif
