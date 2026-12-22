\version "2.24.4"

today = #(strftime "%d.%m.%Y" (localtime (current-time)))

\header {
	title = "Adelita"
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
% 1
	e''8\( dis\) b2 |
	d8\( c\) fis,2\2 |
	c'8\( b\) dis,4\3 <a\4 dis\3 g\2> |
	\grace { fis'16\2\( g\2\) } fis8\2 e b e g b \glissando \grace { e } |
%5
	e8\( dis\) b2 |
	d8\( c\) fis,2\2 |
	c'8\( b\) dis,4\3 <g\2 dis\3 a\4> \glissando \grace { e8\2 } |
	<g, b e>2 s4 |
%9
}

variation_melodie = {
%9
	gis'4. b8 <cis,\3 e\2> fis\2 |
	gis4. b8 <cis,\3 e\2> fis\2 |
	<b, e gis>8 b' \glissando \grace { e } e dis 
		\grace { dis16\( e\) } dis8 cis |
	\grace { cis16\( dis\) } cis8 b a\2 fis\2 dis\3 b |
%13
	s4 <b e> <cis e> |
	gis8 b\3 \glissando \grace { gis'8\3 } gis\3 dis\3
		\grace { e16\3\( fis\3\) } e8.\3 ais,16\4 |
	b8.\4 <a\4 cis\3>16 <gis\4 b\3>4 <a dis> |
	<gis b e>2 s4 |
%17
}

thema_begleitung = {
% 1
	\key e \minor
	s2 <e'\3 g\2>4 | s2 <c\4 e\3>4 | s2. | s |
	s2 <e\3 g\2>4 | s2 <c\4 e\3>4 | s2. | s2 r4 |
%9
}

variation_begleitung = {
%9
	s4 <gis\4 b\3 e\2> s | s <gis\4 b\3 e\2> s | s2. | s |
%13
	gis4. b8 e,8 fis | s2. | s | s2 r4 |
%17
}

thema_bass = {
%1
	\key e \minor
	e,2. | a | b\6 | e, |
	e2. | a | b2\6 s4 | s e, s |
%9
}

variation_bass = {
%9
	\key e \major
	e2 a4 | e2 a4 | e2 <fis'\5 e'\3>4 | <b,\6 a'\4 dis\3>2 s4 |
%13
	e,2 a4 | e2 <c'\6 ais'\4>4 | b8\6 s s4 <b\5 fis'\4>4 | e e, s |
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

