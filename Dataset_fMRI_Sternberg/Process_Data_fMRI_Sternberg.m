% Process_Data_fMRI_Sternberg
clear; close all; clc



%% Make brain T1 image
%
% V = niftiread( [ 'single_subj_T1.nii' ] );
% V = double( V );
%
% dim_data = [ 67, 80, 65 ];
% dim_standard = size( V );
%
% coord1 = round( linspace( 1, dim_standard( 1 ), dim_data( 1 ) ) );
% coord2 = round( linspace( 1, dim_standard( 2 ), dim_data( 2 ) ) );
% coord3 = round( linspace( 1, dim_standard( 3 ), dim_data( 3 ) ) );
%
% V_new = NaN( dim_data );
% for c1 = [ 1 : dim_data( 1 ) ]
%     for c2 = [ 1 : dim_data( 2 ) ]
%         for c3 = [ 1 : dim_data( 3 ) ]
%             V_new( c1, c2, c3 ) = V( coord1( c1 ), coord2( c2 ), coord3( c3 ) );
%         end; clear c3
%     end; clear c2
% end; clear c1
% V_new = V_new / 255;
%
% save( 'single_subj_T1.mat', 'V_new' )
%

%% fit, schaefer 200 atlas
%
% atlas = niftiread( 'schaefer200MNI.nii.gz' );% schaefer 200
% atlas_name = importdata( 'schaefer200NodeNames.txt' );
%
% dim_data = [ 67, 80, 65 ];
% dim_atlas = size( atlas );
%
% atlas_fS = {};
% for k = 1 : 200
%
%     [ coord1, coord2, coord3 ] = ind2sub( dim_atlas, find( atlas == k ) );
%     coords = [ coord1, coord2, coord3 ];
%
%     re_coords = [];
%     for d = 1 : 3
%         idx = linspace( 1, dim_data( d ), dim_atlas( d ) );
%         re_coords( :, d ) = round( idx( coords( :, d ) ) );
%         clear idx
%     end; clear d
%
%     idx = sub2ind( dim_data, re_coords( :, 1 ), re_coords( :, 2 ), re_coords( :, 3 ) );
%     atlas_fS{ k, 1 } = unique( idx );
%     atlas_fS{ k, 2 } = atlas_name{ k, 1 };
%
%     clear coord1 coord2 coord3 coords re_coords
%
% end; clear k
%
% save( 'atlas_schaefer_200_fS.mat', 'atlas_fS' )
%

%% fit, schaefer 400 atlas
%
% atlas = niftiread( 'schaefer400MNI.nii.gz' );% schaefer 400
% atlas_name = importdata( 'schaefer400NodeNames.txt' );
%
% dim_data = [ 67, 80, 65 ];
% dim_atlas = size( atlas );
%
% atlas_fS = {};
% for k = 1 : 400
%
%     [ coord1, coord2, coord3 ] = ind2sub( dim_atlas, find( atlas == k ) );
%     coords = [ coord1, coord2, coord3 ];
%
%     re_coords = [];
%     for d = 1 : 3
%         idx = linspace( 1, dim_data( d ), dim_atlas( d ) );
%         re_coords( :, d ) = round( idx( coords( :, d ) ) );
%         clear idx
%     end; clear d
%
%     idx = sub2ind( dim_data, re_coords( :, 1 ), re_coords( :, 2 ), re_coords( :, 3 ) );
%     atlas_fS{ k, 1 } = unique( idx );
%     atlas_fS{ k, 2 } = atlas_name{ k, 1 };
%
%     clear coord1 coord2 coord3 coords re_coords
%
% end; clear k
%
% save( 'atlas_schaefer_400_fS.mat', 'atlas_fS' )
%

%% center, schaefer 200 atlas
%
% atlas = niftiread( 'schaefer200MNI.nii.gz' );% schaefer 200
% atlas_name = importdata( 'schaefer200NodeNames.txt' );
%
% dim_data = [ 67, 80, 65 ];
% dim_atlas = size( atlas );
%
% center_fS = [];
% for k = 1 : 200
%
%     [ coord1, coord2, coord3 ] = ind2sub( dim_atlas, find( atlas == k ) );
%     coords = [ coord1, coord2, coord3 ];
%
%     re_coords = [];
%     for d = 1 : 3
%         idx = linspace( 1, dim_data( d ), dim_atlas( d ) );
%         re_coords( :, d ) = round( idx( coords( :, d ) ) );
%         clear idx
%     end; clear d
%
%     idx = sub2ind( dim_data, re_coords( :, 1 ), re_coords( :, 2 ), re_coords( :, 3 ) );
%     idx = unique( idx );
%
%     [ coord1, coord2, coord3 ] = ind2sub( dim_data, idx );
%     center_fS( k, : ) = mean( [ coord1, coord2, coord3 ], 1, 'omitnan' );
%
%     clear coord1 coord2 coord3 coords re_coords
%
% end; clear k
%
% save( 'center_schaefer_200_fS.mat', 'center_fS' )
%

%% Calculate, parcel-wise signals
% 
% load( 'atlas_schaefer_200_fS.mat' )
% 
% cd( 'MatGW' )
% 
% flist = dir( 'preproc_GW_sub-*_bold.nii.gz' );
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     V = niftiread( fname );% BOLD data
% 
%     load( [ fname( 1 : end - 11 ), 'event.mat' ] )% event data
%     %     "NP": "Novel Positive (Probe was a member of this trial's List); correct response is button 1.",
%     %     "NN": "Novel Negative (Probe not a member of any List); correct response is button 2. Low cognitive control demands.",
%     %     "RN": "Recent Negative (Probe a member of previous trial's List); correct response is button 2. High cognitive control demands."
%     events = [];
%     events_end = [];
%     for tr = 1 : size( event, 1 ) - 1
%         events( 1, tr ) = str2num( event{ tr + 1, 1 } ) - 10 * 1.2;
%         if strcmpi( event{ tr + 1, 3 }, 'NP' )
%             events( 2, tr ) = 1;
%         elseif strcmpi( event{ tr + 1, 3 }, 'NN' )
%             events( 2, tr ) = 2;
%         elseif strcmpi( event{ tr + 1, 3 }, 'RN' )
%             events( 2, tr ) = 3;
%         end
%         events_end( 1, tr ) = str2num( event{ tr + 1, 7 } );
%     end; clear tr
%     
%     events( 1, : ) = round( events( 1, : ) / 1.2 );
%     events( 2, events_end == 0 ) = 4;
%     event = events; clear events events_end
% 
%     % =========================================================================
%     % Global Signal Regression (described in - Fox et al., 2009. doi:10.1152/jn.90777.2008)
%     % -------------------------------------------------------------------------
% 
%     sizeV = size( V );
%     B = reshape( V, [ prod( sizeV( 1 : 3 ) ), sizeV( 4 ) ] );
%     B = transpose( B );
% 
%     % B = B - mean( B, 1, 'omitnan' );% de-mean
%     % B = detrend( B );% de-trend
% 
%     g = mean( B, 2, 'omitnan' );
% 
%     g_plus = inv( transpose( g ) * g ) * transpose( g );
% 
%     beta_g = g_plus * B;
% 
%     B_p = B - ( g * beta_g );% regress-out of global signal
% 
%     V_p = transpose( B_p );
%     V_p = reshape( V_p, [ sizeV ] );% global-signal-free BOLD data
% 
%     clear B g g_plus beta_g B_p
% 
%     % =========================================================================
%     % Get, parcel-wise signals
%     % -------------------------------------------------------------------------
% 
%     data = nan(  size( atlas_fS, 1 ), sizeV( 4 ) );
%     for t = 1 : sizeV( 4 )
%         temp_V = V_p( :, :, :, t );
%         for k = 1 : size( atlas_fS, 1 )
%             data( k, t ) = mean( temp_V( atlas_fS{ k, 1 } ), 1, 'omitnan' );
%         end; clear k
%     end; clear t
%     clear temp_V
% 
%     % =========================================================================
% 
%     save( [ fname( 4 : end - 12 ), '.mat' ], 'event', 'data' )
%     clear fname V event sizeV V_p data
% 
% end; clear fn
% 
% clear flist
% 
% cd( '..' )
% 

%% Save, parcel-wise signals
% 
% cd( 'MatGW' )
% 
% flist1 = dir( 'proc_GW_sub-*_1.mat' );
% flist2 = dir( 'proc_GW_sub-*_2.mat' );
% 
% for fn = 1 : size( flist1, 1 )
% 
%     fname1 = flist1( fn, 1 ).name;
%     fname2 = flist2( fn, 1 ).name;
% 
%     data_all = {};
%     event_all = {};
% 
%     load( fname1 )
%     data_all{ 1, 1 } = data;
%     event_all{ 1, 1 } = event;
% 
%     load( fname2 )
%     data_all{ 1, 2 } = data;
%     event_all{ 1, 2 } = event;
% 
%     cd( '..' )
% 
%     save( [ 'parcel', fname1( 5 : end - 6 ), '.mat' ], 'data_all', 'event_all' )
%     clear fname1 fname2 data event data_all event_all
% 
%     cd( 'MatGW' )
% 
% end; clear fn
% 
% clear flist1 flist2
% 
% cd( '..' )
% 

%% Calculate, parcel-wise signals (without GSR)
% 
% load( 'atlas_schaefer_200_fS.mat' )
% 
% cd( 'MatGW' )
% 
% flist = dir( 'preproc_GW_sub-*_bold.nii.gz' );
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     V = niftiread( fname );% BOLD data
% 
%     load( [ fname( 1 : end - 11 ), 'event.mat' ] )% event data
%     %     "NP": "Novel Positive (Probe was a member of this trial's List); correct response is button 1.",
%     %     "NN": "Novel Negative (Probe not a member of any List); correct response is button 2. Low cognitive control demands.",
%     %     "RN": "Recent Negative (Probe a member of previous trial's List); correct response is button 2. High cognitive control demands."
%     events = [];
%     events_end = [];
%     for tr = 1 : size( event, 1 ) - 1
%         events( 1, tr ) = str2num( event{ tr + 1, 1 } ) - 10 * 1.2;
%         if strcmpi( event{ tr + 1, 3 }, 'NP' )
%             events( 2, tr ) = 1;
%         elseif strcmpi( event{ tr + 1, 3 }, 'NN' )
%             events( 2, tr ) = 2;
%         elseif strcmpi( event{ tr + 1, 3 }, 'RN' )
%             events( 2, tr ) = 3;
%         end
%         events_end( 1, tr ) = str2num( event{ tr + 1, 7 } );
%     end; clear tr
%     
%     events( 1, : ) = round( events( 1, : ) / 1.2 );
%     events( 2, events_end == 0 ) = 4;
%     event = events; clear events events_end
% 
%     % =========================================================================
%     % Global Signal Regression (described in - Fox et al., 2009. doi:10.1152/jn.90777.2008)
%     % -------------------------------------------------------------------------
%     %
%     %     sizeV = size( V );
%     %     B = reshape( V, [ prod( sizeV( 1 : 3 ) ), sizeV( 4 ) ] );
%     %     B = transpose( B );
%     %
%     %     % B = B - mean( B, 1, 'omitnan' );% de-mean
%     %     % B = detrend( B );% de-trend
%     %
%     %     g = mean( B, 2, 'omitnan' );
%     %
%     %     g_plus = inv( transpose( g ) * g ) * transpose( g );
%     %
%     %     beta_g = g_plus * B;
%     %
%     %     B_p = B - ( g * beta_g );% regress-out of global signal
%     %
%     %     V_p = transpose( B_p );
%     %     V_p = reshape( V_p, [ sizeV ] );% global-signal-free BOLD data
%     %
%     %     clear B g g_plus beta_g B_p
%     %
%     % =========================================================================
%     % Get, parcel-wise signals
%     % -------------------------------------------------------------------------
% 
%     sizeV = size( V );
%     B = reshape( V, [ prod( sizeV( 1 : 3 ) ), sizeV( 4 ) ] );
%     B = transpose( B );
%     B = B - mean( B, 1, 'omitnan' );% de-mean
%     B = detrend( B );% de-trend
%     V_p = transpose( B );
%     V_p = reshape( V_p, [ sizeV ] );
% 
%     data = nan(  size( atlas_fS, 1 ), sizeV( 4 ) );
%     for t = 1 : sizeV( 4 )
%         temp_V = V_p( :, :, :, t );
%         for k = 1 : size( atlas_fS, 1 )
%             data( k, t ) = mean( temp_V( atlas_fS{ k, 1 } ), 1, 'omitnan' );
%         end; clear k
%     end; clear t
%     clear temp_V
% 
%     % =========================================================================
% 
%     % save( [ fname( 4 : end - 12 ), '.mat' ], 'event', 'data' )
%     save( [ fname( 4 : 8 ), 'WO', fname( 11 : end - 12 ), '.mat' ], 'event', 'data' )
%     clear fname V event sizeV V_p data
% 
% end; clear fn
% 
% clear flist
% 
% cd( '..' )
% 

%% Save, parcel-wise signals (without GSR)
% 
% cd( 'MatGW' )
% 
% flist1 = dir( 'proc_WO_sub-*_1.mat' );
% flist2 = dir( 'proc_WO_sub-*_2.mat' );
% 
% for fn = 1 : size( flist1, 1 )
% 
%     fname1 = flist1( fn, 1 ).name;
%     fname2 = flist2( fn, 1 ).name;
% 
%     data_all = {};
%     event_all = {};
% 
%     load( fname1 )
%     data_all{ 1, 1 } = data;
%     event_all{ 1, 1 } = event;
% 
%     load( fname2 )
%     data_all{ 1, 2 } = data;
%     event_all{ 1, 2 } = event;
% 
%     cd( '..' )
% 
%     save( [ 'parcel', fname1( 5 : end - 6 ), '.mat' ], 'data_all', 'event_all' )
%     clear fname1 fname2 data event data_all event_all
% 
%     cd( 'MatGW' )
% 
% end; clear fn
% 
% clear flist1 flist2
% 
% cd( '..' )
% 
