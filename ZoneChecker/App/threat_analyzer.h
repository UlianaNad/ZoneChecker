

// threatanalyzer.h
#ifndef THREATANALYZER_H
#define THREATANALYZER_H

#include <QObject>
#include <qqmlintegration.h>

class ThreatAnalyzer : public QObject {
    Q_OBJECT
    QML_ELEMENT
public:
    explicit ThreatAnalyzer(QObject *parent = nullptr);

    Q_INVOKABLE QString getSafeDirection();  // Exposed to QML
};

#endif // THREATANALYZER_H
