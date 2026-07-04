% Process_Data_Gameplay
clear; close all; clc



%% Channel locations
%
% % Kayser, J., Tenke, C.E. 2006a. Principal components analysis of Laplacian waveforms as a generic method for identifying ERP generator patterns: I. Evaluation with auditory oddball tasks. Clinical Neurophysiology, 117(2):348-368. doi: 10.1016/j.clinph.2005.08.034
% % Kayser, J., Tenke, C.E. 2006b. Principal components analysis of Laplacian waveforms as a generic method for identifying ERP generator patterns: II. Adequacy of low-density estimates. Clinical Neurophysiology, 117(2):369-380. doi: 10.1016/j.clinph.2005.08.033
% % Kayser, J. 2009. Current source density (CSD) interpolation using spherical splines - CSD Toolbox (Version 1.1) [http://psychophysiology.cpmc.columbia.edu/Software/CSDtoolbox]. New York State Psychiatric Institute: Division of Cognitive Neuroscience.
% % constant m = 4 which indicates a rigid spline interpolation; smoothing constant \lambda = 10e-5
% % Tenke, C.E., Kayser J., Manna C.G., Fekri, S., Kroppmann, C.J., Schaller, J.D., Alschuler, D.M., Stewart, J.W., McGrath, P.J., Bruder, G.E. 2011. Current source density measures of electroencephalographic alpha predict antidepressant treatment response. Biological Psychiatry 70(4):388-394. doi: 10.1016/j.biopsych.2011.02.016
%
% addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\CSDtoolbox' ) )
%
% load( 'raw_sub-001_2.mat' )
%
% ch_name = raw.chanlocs;
% clear raw
%
% t_ch_name = cell( 63, 1 );
% for ch = 1 : 63
%     tch_name = ch_name( 1, ch ).labels;
%     t_ch_name{ ch, 1 } = tch_name;
%     clear tch_name
% end; clear ch
% ch_name = t_ch_name;
% clear t_ch_name
%
% ch_use = [];
% E = {};
% ct_ch = 0;
% for ch = 1 : 63
%     ct_ch = ct_ch + 1;
%     E{ ct_ch, 1 } = ch_name{ ch, 1 };
%     ch_use = [ ch_use; ch ];
% end; clear ch ct_ch
%
% ch_locs = importdata( '10-5-System_Mastoids_EGI129.csd' );
% ch_loc = [];
% for ch = 1 : size( E, 1 )
%     idx0 = [];
%     for ch0 = 1 : size( ch_locs.textdata, 1 )
%         idx0( ch0, 1 ) = strcmpi( ch_locs.textdata{ ch0, 1 }, E{ ch, 1 } );
%     end; clear ch0
%     idx0 = find( idx0 == 1 );
%     if isempty( idx0 )
%         error( 'There is no appropriate channel name!' )
%     else
%         ch_loc( ch, : ) = ch_locs.data( idx0 - 2, 4 :6 );
%     end
%     clear idx0
% end; clear ch
% clear ch_locs
%
% chanloc3D = ch_loc;
%
% [ ThetaRad, PhiRad ] = cart2sph( 10 * chanloc3D( :, 1 ), 10 * chanloc3D( :, 2 ), 10 * chanloc3D( :, 3 ) );
% PhiRad = ( pi / 2 ) - PhiRad;
%
% chanloc2D = [ cos( ThetaRad ) .* PhiRad, sin( ThetaRad ) .* PhiRad ];
% chanloc2D = chanloc2D ./ max( abs( chanloc2D ), [], 1 );
%
% save( 'chanloc.mat', 'ch_name', 'chanloc2D', 'chanloc3D' )
%

%% BandPass Filtering
%
% flist = dir( 'raw_*_2.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % ---------------------------------------------------------------------
%     % Load data
%
%     fs = raw.srate;
%
%     data = double( raw.data( 1 : 64, : ) );% Channel 1-63: EEG, Channel 64: EOG
%
%     % ---------------------------------------------------------------------
%     % Bandpass filtering
%
%     data = fct_bandpass_parfor( data, fs, [ 0.5, 50 ], 'fir1', 7 * fix( fs / 0.5 ) );
%
%     raw.data = single( data );
%
%     % -------------------------------------------------------------------
%
%     save( [ 'BPF', fname( 4 : end ) ], 'raw' )
%     clear fs data
%     clear raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%

%% ICA
%
% addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\eeglab2023.0' ) );
%
% flist = dir( 'BPF_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % ---------------------------------------------------------------------
%     % ICA
%
%     data = double( raw.data( 1 : 64, : ) );% Channel 1-63: EEG, Channel 64: EOG
%     data = data( 1 : 63, : );% Channel 1-63: EEG
%
%     [ weights, ~ ] = runica( data );
%
%     clear data
%
%     % -------------------------------------------------------------------
%
%     save( [ 'ICA', fname( 4 : end ) ], 'raw', 'weights' )
%     clear weights
%     clear raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%

%% remove IC
%
% flist = dir( 'ICA_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % ---------------------------------------------------------------------
%     % remove IC
%
%     data = double( raw.data( 1 : 64, : ) );% Channel 1-63: EEG, Channel 64: EOG
%     data_E = data( 64, : );% Channel 64: EOG
%     data = data( 1 : 63, : );% Channel 1-63: EEG
%
%     data_ICA = weights * data;
%
%     comp_corr = [];
%     for ch = 1 : size( data_ICA, 1 )
%         comp_corr( ch, 1 ) = corr( transpose( data_ICA( ch, : ) ), transpose( data_E( 1, : ) ), 'Type', 'Spearman' );
%     end; clear ch
%     [ ~, ch_loc1 ] = max( abs( comp_corr ), [], 1 );% choosing eye blink component
%     ch_loc2 = find( abs( comp_corr ) > 0.5 );% choosing eye blink component
%     if isempty( ch_loc2 )
%         ch_loc = ch_loc1;
%     else
%         ch_loc = ch_loc2;
%     end
%     clear ch_loc1 ch_loc2
%
%     data_ICA( ch_loc, : ) = 0;% removing eye blink noise
%
%     data_rec = inv( weights ) * data_ICA;
%
%     data = single( data_rec );
%     clear weights data_ICA comp_corr ch_loc data_rec
%     clear data_E
%
%     raw.data = single( data );
%     clear data
%
%     % -------------------------------------------------------------------
%
%     save( [ 'rIC', fname( 4 : end ) ], 'raw' )
%     clear weights
%     clear raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%

%% ASR
%
% addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\eeglab2023.0' ) );
%
% flist = dir( 'rIC_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % ---------------------------------------------------------------------
%     % Load data
%
%     fs = raw.srate;
%
%     event = raw.event;
%     t_event = [];
%     for t = 1 : length( event )
%         temp = event( t ).type;
%         if ~strcmp(temp,'boundary')
%             t_event( 1, t ) = event( t ).latency;
%             t_event( 2, t ) = str2num( temp( 2 : end ) );
%         end
%         clear temp
%     end; clear t
%     event = t_event;
%     clear t_event
%
%     % -------------------------------------------------------------------
%     % ASR
%
%     raw = clean_asr( raw, 20 );
%     data = single( raw.data );
%
%     % -------------------------------------------------------------------
%
%     save( [ 'ASR', fname( 4 : end ) ], 'fs', 'event', 'data' )
%     clear fs event data
%     clear raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%

%% CSD & Filtering
%
% addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\CSDtoolbox' ) )
%
% load( 'chanloc.mat' )
%
% flist = dir( 'ASR_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % ---------------------------------------------------------------------
%
%     data = double( data );
%
%     E = {};
%     ct_ch = 0;
%     for ch = 1 : 63
%         ct_ch = ct_ch + 1;
%         E{ ct_ch, 1 } = ch_name{ ch, 1 };
%     end; clear ch ct_ch
%
%     M = ExtractMontage( '10-5-System_Mastoids_EGI129.csd', E );
%
%     [ G, H ] = GetGH( M );% = GetGH( M, 4 )
%     % [ G, H ] = GetGH( M, 3 );
%     % [ G, H ] = GetGH( M, 2 );
%
%     data = CSD( data, G, H );% current source density
%
%     clear E M G H
%
%     % ---------------------------------------------------------------------
%
%     data_D = data;
%     data_T = data;
%     data_A = data;
%     data_B = data;
%
%     data_D = fct_bandpass_parfor( data_D, fs, [ 1, 3 ], 'fir1', 7 * fix( fs / 1 ) );
%     data_T = fct_bandpass_parfor( data_T, fs, [ 4, 7 ], 'fir1', 7 * fix( fs / 4 ) );
%     data_A = fct_bandpass_parfor( data_A, fs, [ 8, 12 ], 'fir1', 7 * fix( fs / 8 ) );
%     data_B = fct_bandpass_parfor( data_B, fs, [ 15, 25 ], 'fir1', 7 * fix( fs / 15 ) );
%
%     data_DH = [];
%     data_TH = [];
%     data_AH = [];
%     data_BH = [];
%     for ch = 1 : size( data, 1 )
%         data_DH( ch, : ) = hilbert( data_D( ch, : ) );
%         data_TH( ch, : ) = hilbert( data_T( ch, : ) );
%         data_AH( ch, : ) = hilbert( data_A( ch, : ) );
%         data_BH( ch, : ) = hilbert( data_B( ch, : ) );
%     end; clear ch
%
%     % ---------------------------------------------------------------------
%
%     fss = 100;% Hz
%
%     idx_realign = round( linspace( 1, size( data, 2 ), round( ( fss / fs ) * size( data, 2 ) ) ) );
%
%     data_D = single( data_DH( :, idx_realign ) );
%     data_T = single( data_TH( :, idx_realign ) );
%     data_A = single( data_AH( :, idx_realign ) );
%     data_B = single( data_BH( :, idx_realign ) );
%
%     [ ~, loc ] = min( abs( bsxfun( @minus, event( 1, : ), transpose( idx_realign ) ) ), [], 1 );
%     event( 1, : ) = loc;
%
%     clear idx_realign loc data_DH data_TH data_AH data_BH
%
%     % -------------------------------------------------------------------------
%
%     save( [ 'CSD', fname( 4 : end ) ], 'fs', 'fss', 'event', 'data_D', 'data_T', 'data_A', 'data_B' )
%     clear fs fss event data data_D data_T data_A data_B
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% clear flist
%
