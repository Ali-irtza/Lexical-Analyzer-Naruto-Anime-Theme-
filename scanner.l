%{
#include <stdio.h>
#include <stdlib.h>

int line_no = 1; // Line tracking variable
%}

/* Define a state for Multi-line Comments */
%x COMMENT_STATE

/* Regex Definitions */
DIGIT       [0-9]
LETTER      [a-zA-Z]
ID          {LETTER}({LETTER}|{DIGIT}|_)* 
NUMBER      {DIGIT}+(\.{DIGIT}+)?([Ee][+-]?{DIGIT}+)?
WHITESPACE  [ \t\r]+

%%

"//"[^\n]* { /* Ignore single-line comments */ }

"/*"            { BEGIN(COMMENT_STATE); }
<COMMENT_STATE>"*/" { BEGIN(INITIAL); }
<COMMENT_STATE>\n   { line_no++; }
<COMMENT_STATE>.    { /* Ignore content inside comment */ }

    /* --- KEYWORDS (The Shinobi Theme) --- */
"chakra"    { printf("Line %d: KEYWORD_INT %s\n", line_no, yytext); }
"precise"   { printf("Line %d: KEYWORD_FLOAT %s\n", line_no, yytext); }
"scroll"    { printf("Line %d: KEYWORD_STRING %s\n", line_no, yytext); }
"mission"   { printf("Line %d: KEYWORD_VOID %s\n", line_no, yytext); }
"hokage"    { printf("Line %d: KEYWORD_MAIN %s\n", line_no, yytext); }
"path"      { printf("Line %d: KEYWORD_IF %s\n", line_no, yytext); }
"diverge"   { printf("Line %d: KEYWORD_ELSE %s\n", line_no, yytext); }
"training"  { printf("Line %d: KEYWORD_WHILE %s\n", line_no, yytext); }
"retreat"   { printf("Line %d: KEYWORD_BREAK %s\n", line_no, yytext); }
"report"    { printf("Line %d: KEYWORD_RETURN %s\n", line_no, yytext); }
"rasengan"  { printf("Line %d: KEYWORD_COUT %s\n", line_no, yytext); }
"absorb"    { printf("Line %d: KEYWORD_CIN %s\n", line_no, yytext); }
"real"      { printf("Line %d: KEYWORD_TRUE %s\n", line_no, yytext); }
"genjutsu"  { printf("Line %d: KEYWORD_FALSE %s\n", line_no, yytext); }
"clan"      { printf("Line %d: KEYWORD_CLASS %s\n", line_no, yytext); }

    /* --- OPERATORS --- */
"+"         { printf("Line %d: OPERATOR_PLUS %s\n", line_no, yytext); }
"-"         { printf("Line %d: OPERATOR_MINUS %s\n", line_no, yytext); }
"*"         { printf("Line %d: OPERATOR_MULT %s\n", line_no, yytext); }
"->"        { printf("Line %d: OPERATOR_ASSIGN %s\n", line_no, yytext); }
"><"        { printf("Line %d: OPERATOR_EQUALS %s\n", line_no, yytext); }
"<<"        { printf("Line %d: OPERATOR_OUT %s\n", line_no, yytext); }
">>"        { printf("Line %d: OPERATOR_IN %s\n", line_no, yytext); }

    /* --- PUNCTUATION --- */
"~"         { printf("Line %d: PUNCTUATION_TERM %s\n", line_no, yytext); }
"{"         { printf("Line %d: PUNCTUATION_LBRACE %s\n", line_no, yytext); }
"}"         { printf("Line %d: PUNCTUATION_RBRACE %s\n", line_no, yytext); }
"("         { printf("Line %d: PUNCTUATION_LPAREN %s\n", line_no, yytext); }
")"         { printf("Line %d: PUNCTUATION_RPAREN %s\n", line_no, yytext); }
":"         { printf("Line %d: PUNCTUATION_COLON %s\n", line_no, yytext); }

    /* --- IDENTIFIERS & NUMBERS --- */
{ID}        { printf("Line %d: IDENTIFIER %s\n", line_no, yytext); }
{NUMBER}    { printf("Line %d: NUMBER %s\n", line_no, yytext); }

    /* --- STRINGS --- */
\"[^\"\n]*\" { printf("Line %d: STRING_LITERAL %s\n", line_no, yytext); }

    /* --- NEWLINE & WHITESPACE --- */
\n          { line_no++; }
{WHITESPACE} { /* Ignore whitespace */ }

    /* --- ERROR HANDLING (Modified to print to stderr) --- */
.           { fprintf(stderr, "Line %d: ERROR Invalid token %s\n", line_no, yytext); }

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    }
    yylex();
    return 0;
}
