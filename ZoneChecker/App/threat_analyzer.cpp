// threatanalyzer.cpp
#include "threat_analyzer.h"

ThreatAnalyzer::ThreatAnalyzer(QObject *parent)
    : QObject(parent) {}

QString ThreatAnalyzer::getSafeDirection() {
    // Very simple logic for demonstration
    QStringList directions = { "North", "East", "South", "West" };
    int idx = rand() % directions.size();
    return directions[idx];
}
