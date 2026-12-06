function de_say --description 'Speak German text and translate it to English'
    say -de "$argv"
    type -q trans; and trans de:en "$argv"
end
