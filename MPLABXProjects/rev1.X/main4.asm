START:    
    cbi GPIOR0, 2
    sbic GPIOR0, 3
    sbi GPIOR0, 2
    
    RJMP start