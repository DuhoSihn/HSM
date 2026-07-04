% Load_Data_Gameplay
addpath(genpath('D:\cDATA\Util\Programs_for_Data_Treate\eeglab2021.0'));
clear all; close; clc


eeglab;


dlist = dir( 'sub-???' );

for dn = 1 : size( dlist, 1 )
    
    dname = dlist( dn ).name;
    
    cd( dname )
    
    cd( 'eeg' )
    
    flist = dir( '*.set' );
    
    for fn = 1 : size( flist, 1 )
        
        fname = flist( fn ).name;
        
        raw = pop_loadset( fname );
        
        clear fname
        
        cd( '..' )
        cd( '..' )
        
        save( [ 'raw_', dname, '_', num2str( fn ), '.mat' ], 'raw' )
        
        clear raw
        
        cd( dname )
        
        cd( 'eeg' )
        
    end; clear fn
    
    cd( '..' )
    cd( '..' )
    
    clear dname
    
end; clear dn

clear dlist


close;

