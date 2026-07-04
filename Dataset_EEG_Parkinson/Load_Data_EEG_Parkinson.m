% Load_Data_EEG_Parkinson
addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\eeglab2023.0' ) );
clear; close; clc


cdname = pwd;
addpath( genpath( cdname ) );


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

        cd( 'beh' )

        fname = dir( [ dname, '_task-Simon_beh.tsv' ] );
        [ ~, ~, event_raw ] = tsvread( fname( 1, 1 ).name );

        clear fname

        cd( '..' )

        cd( '..' )
        
        save( [ 'raw_', dname, '_', num2str( fn ), '.mat' ], 'raw', 'event_raw' )
        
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

