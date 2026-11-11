// To parse this JSON data, do
//
//     final footballModel = footballModelFromJson(jsonString);

import 'dart:convert';

FootballModel footballModelFromJson(String str) => FootballModel.fromJson(json.decode(str));

String footballModelToJson(FootballModel data) => json.encode(data.toJson());

class FootballModel {
    final List<Table> table;

    FootballModel({
        required this.table,
    });

    factory FootballModel.fromJson(Map<String, dynamic> json) => FootballModel(
        table: List<Table>.from(json["table"].map((x) => Table.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "table": List<dynamic>.from(table.map((x) => x.toJson())),
    };
} 

class Table {
    final String idStanding;
    final String intRank;
    final String idTeam;
    final String strTeam;
    final String strBadge;
    final String idLeague;
    final String strLeague;
    final String strSeason;
    final String strGroup;
    final String strForm;
    final String strDescription;
    final String intPlayed;
    final String intWin;
    final String intLoss;
    final String intDraw;
    final String intGoalsFor;
    final String intGoalsAgainst;
    final String intGoalDifference;
    final String intPoints;
    final String dateUpdated;

    Table({
        required this.idStanding,
        required this.intRank,
        required this.idTeam,
        required this.strTeam,
        required this.strBadge,
        required this.idLeague,
        required this.strLeague,
        required this.strSeason,
        required this.strGroup,
        required this.strForm,
        required this.strDescription,
        required this.intPlayed,
        required this.intWin,
        required this.intLoss,
        required this.intDraw,
        required this.intGoalsFor,
        required this.intGoalsAgainst,
        required this.intGoalDifference,
        required this.intPoints,
        required this.dateUpdated,
    });

    factory Table.fromJson(Map<String, dynamic> json) => Table(
        idStanding: json["idStanding"],
        intRank: json["intRank"],
        idTeam: json["idTeam"],
        strTeam: json["strTeam"],
        strBadge: json["strBadge"],
        idLeague: json["idLeague"],
        strLeague: json["strLeague"],
        strSeason: json["strSeason"],
        strGroup: json["strGroup"],
        strForm: json["strForm"],
        strDescription: json["strDescription"],
        intPlayed: json["intPlayed"],
        intWin: json["intWin"],
        intLoss: json["intLoss"],
        intDraw: json["intDraw"],
        intGoalsFor: json["intGoalsFor"],
        intGoalsAgainst: json["intGoalsAgainst"],
        intGoalDifference: json["intGoalDifference"],
        intPoints: json["intPoints"],
        dateUpdated: json["dateUpdated"],
    );

    Map<String, dynamic> toJson() => {
        "idStanding": idStanding,
        "intRank": intRank,
        "idTeam": idTeam,
        "strTeam": strTeam,
        "strBadge": strBadge,
        "idLeague": idLeague,
        "strLeague": strLeague,
        "strSeason": strSeason,
        "strGroup": strGroup,
        "strForm": strForm,
        "strDescription": strDescription,
        "intPlayed": intPlayed,
        "intWin": intWin,
        "intLoss": intLoss,
        "intDraw": intDraw,
        "intGoalsFor": intGoalsFor,
        "intGoalsAgainst": intGoalsAgainst,
        "intGoalDifference": intGoalDifference,
        "intPoints": intPoints,
        "dateUpdated": dateUpdated,
    };
}
