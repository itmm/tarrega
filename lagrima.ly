\version "2.24.4"

today = #(strftime "%d.%m.%Y" (localtime (current-time)))

\header {
	title = "Lagrima"
	composer = "Francisco Tarrega"
	tagline = ##f
	arranger = \markup { "Arrangement: timm@knp.de" \today }
}

\paper {
	#(set-paper-size "a4")
	%page-count = #2
	ragged-last-bottom = #f
}

thema_melodie = {
	\key e \major
% 1
	gis'4 a b | fis2. | gis4 a b | fis2. |
% 5
	e'8 e, dis' e, cis' fis,\2 | b gis cis, e fis a |
	gis8 e cis fis b,, <a' dis> | <gis e'>2 s4 |
% 9
}

variation_melodie = {
	\key e \minor
% 9
	g'8 \glissando \grace { c } c\( b\) e, fis g | e2 s4 |
	<g, b>8 e'' a,,\4 c' fis,,\5 a' | <dis, fis>2 b8 fis' |
% 13
	g4 a b | d8\( c\) b a\2 g\2 fis\2 | e4 fis b,8 a | <g e'>2 s4 |
% 17
}

thema_begleitung = {
% 1
	e8 b' a' b, b' b, | fis' b, a b b, b' |
	gis'8 b, a' b, b' b, | fis' b, a b b, b' |
% 5
	s2. | s | s | s |
%9
}

variation_begleitung = {
% 9
	b2 s4 | e8 <a, c> <g b> <fis a> <e g> <fis a> |
	s2. | dis'8 b\3\( c\3\) b\3 s4 |
% 13
	g'8 b, a' b, b' b, | s2. | e8 <g, b> fis' <a, c> s4 | g2 s4 |
% 17
}

thema_bass = {
%1
	s4 fis gis\4 | dis2. | e4 fis gis\4 | dis2. |
	cis'4\4 b\4 a\4 | b cis2 | b4 ais s | e4 e, s |
% 9
}

variation_bass = {
%9
	e2 b'4 | e,2 s4 | e4 a'\4 fis\5 | b,2. |
	e4 fis g\4 | a,2. | s2 b8 dis | e4 e, s |
%17
}

melodie = {
	\tempo 4 = 70
	\voiceOne
	\set fingeringOrientations = #'(left)
	\repeat volta 5 {
		\alternative {
			\volta 1,2,5 { \thema_melodie }
			\volta 3,4 { \variation_melodie }
		}
	}
}

begleitung = {
	\tempo 4 = 70
	\voiceTwo
	\set fingeringOrientations = #'(left)
	\repeat volta 5 {
		\alternative {
			\volta 1,2,5 { \thema_begleitung }
			\volta 3,4 { \variation_begleitung }
		}
	}
}

bass = {
	\tempo 4 = 70
	\voiceFour
	\set fingeringOrientations = #'(left)
	\repeat volta 5 {
		\alternative {
			\volta 1,2,5 { \thema_bass }
			\volta 3,4 { \variation_bass }
		}
	}
}

guitar = <<
	\time 3/4
	\clef "treble_8"
	\new Voice \relative { \melodie }
	\new Voice \relative { \begleitung }
	\new Voice \relative { \bass }
	\repeat unfold 4 {s2.*4 \break}
>>

guitar_tab = <<
	\time 3/4
	\clef "tab"
	\new TabVoice \relative { \melodie }
	\new TabVoice \relative { \begleitung }
	\new TabVoice \relative { \bass }
>>

\book {
	\score {
		<< 
			\override Score.VoltaBracket.musical-length = \musicLength 2.
			\new Staff { \guitar }
			\new TabStaff { \guitar_tab }
		>>
		\layout {
			indent = 0\in
			\omit Voice.StringNumber
		}
	}
	\score {
		\unfoldRepeats
		\new Staff \with { midiInstrument = "acoustic guitar (nylon)" } { \guitar }
		\midi { }
	}
}

