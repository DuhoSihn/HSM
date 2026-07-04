% Process_Data_EEG_Parkinson
clear; close all; clc



%% Participants info.
%
% info_P = importdata( 'participants.tsv' );
%
% P_info = [];
% for pn = 1 : size( info_P.data, 1 )
%
%     % 1) Group, 1:= Healthy Controls, 2:= Parkinson's Disease.
%     if strcmpi( info_P.textdata{ pn + 1, 2 }, 'Control' )
%         P_info( pn, 1 ) = 1;
%     elseif strcmpi( info_P.textdata{ pn + 1, 2 }, 'PD' )
%         P_info( pn, 1 ) = 2;
%     end
%
%     % 2) Gender, 1:= Male, 2:= Female
%     if strcmpi( info_P.textdata{ pn + 1, 7 }, 'M' )
%         P_info( pn, 2 ) = 1;
%     elseif strcmpi( info_P.textdata{ pn + 1, 7 }, 'F' )
%         P_info( pn, 2 ) = 2;
%     end
%
%     % 3) Age
%     P_info( pn, 3 ) = str2num( info_P.textdata{ pn + 1, 6 } );
%
%     % 4) MOCA
%     P_info( pn, 4 ) = info_P.data( pn, 1 );
%
%     % 5) UPDRS
%     P_info( pn, 5 ) = info_P.data( pn, 2 );
%
% end; clear pn
%
% save( 'P_info.mat', 'P_info' )
%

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
% load( 'raw_sub-009_1.mat' )
%
% ch_name = raw.chanlocs;
% % clear raw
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
% % ch_use = [];
% % E = {};
% % ct_ch = 0;
% % for ch = 1 : 19
% %     ct_ch = ct_ch + 1;
% %     E{ ct_ch, 1 } = ch_name{ ch, 1 };
% %     ch_use = [ ch_use; ch ];
% % end; clear ch ct_ch
% %
% % ch_locs = importdata( '10-5-System_Mastoids_EGI129.csd' );
% % ch_loc = [];
% % for ch = 1 : size( E, 1 )
% %     idx0 = [];
% %     for ch0 = 1 : size( ch_locs.textdata, 1 )
% %         idx0( ch0, 1 ) = strcmpi( ch_locs.textdata{ ch0, 1 }, E{ ch, 1 } );
% %     end; clear ch0
% %     idx0 = find( idx0 == 1 );
% %     if isempty( idx0 )
% %         error( 'There is no appropriate channel name!' )
% %     else
% %         ch_loc( ch, : ) = ch_locs.data( idx0 - 2, 4 :6 );
% %     end
% %     clear idx0
% % end; clear ch
% % clear ch_locs
%
% ch_loc = [];
% for ch = 1 : length( ch_name )
%     ch_loc( ch, 1 ) = -raw.chanlocs( ch ).Y;
%     ch_loc( ch, 2 ) = raw.chanlocs( ch ).X;
%     ch_loc( ch, 3 ) = raw.chanlocs( ch ).Z;
% end; clear ch
% ch_loc( :, [ 1 : 2 ] ) = ch_loc( :, [ 1 : 2 ] ) - ch_loc( 23, [ 1 : 2 ] );% Cz channel centered
% ch_loc( :, 3 ) = ch_loc( :, 3 ) - min( ch_loc( :, 3 ) );
% ch_loc = ch_loc ./ max( abs( ch_loc ), [], 1 );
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
% flist = dir( 'raw_sub-*.mat' );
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
%     data = double( raw.data( 1 : 63, : ) );% Channel 1-63: EEG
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
%     save( [ 'BPF', fname( 4 : end ) ], 'raw', 'event_raw' )
%     clear fs data
%     clear raw event_raw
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
% eeglab;
%
% flist = dir( 'BPF_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % -------------------------------------------------------------------
%
%     % raw = pop_runica( raw );
%
%     [ raw.icaweights, raw.icasphere ] = runica( raw.data );
%     raw.icawinv = pinv( raw.icaweights * raw.icasphere );
%     raw.icachansind = [ 1 : 63 ];
%
%     % -------------------------------------------------------------------
%
%     save( [ 'ICA', fname( 4 : end ) ], 'raw', 'event_raw' )
%     clear raw event_raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% close;
%

%% ICLabel
%
% addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\eeglab2023.0' ) );
%
% eeglab;
%
% flist = dir( 'ICA_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % -------------------------------------------------------------------
%
%     try
%
%         % raw = pop_iclabel( raw );
%
%         raw = iclabel( raw );
%
%         ch_loc = find( raw.etc.ic_classification.ICLabel.classifications( :, 3 ) > 0.9 );
%
%         data_ICA = raw.icaweights * raw.data;
%         data_ICA( ch_loc, : ) = 0;% removing eye blink noise
%         data_rec = inv( raw.icaweights ) * data_ICA;
%         raw.data = single( data_rec );
%
%     catch
%
%         warning( [ 'Fail to ICL (', num2str( fn ), ' / ', num2str( size( flist, 1 ) ), ')' ] )
%
%     end
%
%     % -------------------------------------------------------------------
%
%     save( [ 'ICL', fname( 4 : end ) ], 'raw', 'event_raw' )
%     clear ch_loc data_ICA data_rec
%     clear raw event_raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% close;
%

%% ASR
%
% addpath( genpath( 'F:\DATA\Util\Programs_for_Data_Treate\eeglab2023.0' ) );
%
% eeglab;
%
% flist = dir( 'ICL_*.mat' );
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn ).name;
%
%     load( fname )
%
%     % -------------------------------------------------------------------
%
%     try
%
%         raw = clean_asr( raw, 20 );
%
%     catch
%
%         warning( [ 'Fail to ASR (', num2str( fn ), ' / ', num2str( size( flist, 1 ) ), ')' ] )
%
%     end
%
%     % -------------------------------------------------------------------
%
%     save( [ 'ASR', fname( 4 : end ) ], 'raw', 'event_raw' )
%     clear raw event_raw
%     clear fname
%
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%
% end; clear fn
%
% close;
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
%     try
% 
%         % ---------------------------------------------------------------------
%         % Load data
% 
%         fs = raw.srate;
% 
%         event = [];
%         ct_tr0 = 0;
%         ct_tr1 = 0;
%         for tr = 1 : size( raw.event, 2 )
%             if strcmpi( raw.event( 1, tr ).type, 'S  1' )
%                 ct_tr0 = ct_tr0 + 1;
%                 if str2num( event_raw{ ct_tr0 + 1, 7 } ) == 1
%                     ct_tr1 = ct_tr1 + 1;
%                     event( 1, ct_tr1 ) = raw.event( 1, tr ).latency;
%                     event( 2, ct_tr1 ) = str2num( event_raw{ ct_tr0 + 1, 4 } );
%                     event( 3, ct_tr1 ) = str2num( event_raw{ ct_tr0 + 1, 8 } );
%                 elseif str2num( event_raw{ ct_tr0 + 1, 7 } ) ~= 1
%                     ct_tr1 = ct_tr1 + 1;
%                     event( 1, ct_tr1 ) = raw.event( 1, tr ).latency;
%                     event( 2, ct_tr1 ) = 3;
%                     event( 3, ct_tr1 ) = str2num( event_raw{ ct_tr0 + 1, 8 } );
%                 end
%             end
%         end; clear tr ct_tr0 ct_tr1
% 
%         data = nan( size( raw.data ) );
%         for ch = 1 : 63
%             idx0 = [];
%             for ch0 = 1 : size( raw.chanlocs, 2 )
%                 idx0( ch0, 1 ) = strcmpi( raw.chanlocs( ch0 ).labels, ch_name{ ch, 1 } );
%             end; clear ch0
%             idx0 = find( idx0 == 1 );
%             if isempty( idx0 )
%                 error( 'There is no appropriate channel name!' )
%             else
%                 data( ch, : ) = raw.data( idx0, : );
%             end
%             clear idx0
%         end; clear ch
%         data = double( data );
% 
%         % ---------------------------------------------------------------------
% 
%         [ ThetaRad, PhiRad ] = cart2sph( chanloc3D( :, 1 ), chanloc3D( :, 2 ), chanloc3D( :, 3 ) );
%         theta = ThetaRad * 180 / pi;
%         phi = PhiRad * 180 / pi;
% 
%         clear M
%         M.theta = theta;
%         M.phi = phi;
%         M.lab = cell( 63 , 1 );
%         for ch = 1 : 63
%             M.lab{ ch, 1 } = [ 'Ch', num2str( ch ) ];
%         end; clear ch
% 
%         %     E = {};
%         %     ct_ch = 0;
%         %     for ch = 1 : 63
%         %         ct_ch = ct_ch + 1;
%         %         E{ ct_ch, 1 } = ch_name{ ch, 1 };
%         %     end; clear ch ct_ch
%         %
%         %     M = ExtractMontage( '10-5-System_Mastoids_EGI129.csd', E );
% 
%         [ G, H ] = GetGH( M );% = GetGH( M, 4 )
%         % [ G, H ] = GetGH( M, 3 );
%         % [ G, H ] = GetGH( M, 2 );
% 
%         data = CSD( data, G, H );% current source density
% 
%         clear ThetaRad PhiRad theta phi M G H
%         % clear E M G H
% 
%         % ---------------------------------------------------------------------
% 
%         data_D = data;
%         data_T = data;
%         data_A = data;
%         data_B = data;
% 
%         data_D = fct_bandpass_parfor( data_D, fs, [ 1, 3 ], 'fir1', 7 * fix( fs / 1 ) );
%         data_T = fct_bandpass_parfor( data_T, fs, [ 4, 7 ], 'fir1', 7 * fix( fs / 4 ) );
%         data_A = fct_bandpass_parfor( data_A, fs, [ 8, 12 ], 'fir1', 7 * fix( fs / 8 ) );
%         data_B = fct_bandpass_parfor( data_B, fs, [ 13, 30 ], 'fir1', 7 * fix( fs / 13 ) );
% 
%         data_DH = [];
%         data_TH = [];
%         data_AH = [];
%         data_BH = [];
%         for ch = 1 : size( data, 1 )
%             data_DH( ch, : ) = hilbert( data_D( ch, : ) );
%             data_TH( ch, : ) = hilbert( data_T( ch, : ) );
%             data_AH( ch, : ) = hilbert( data_A( ch, : ) );
%             data_BH( ch, : ) = hilbert( data_B( ch, : ) );
%         end; clear ch
% 
%         % ---------------------------------------------------------------------
% 
%         fss = 100;% Hz
% 
%         idx_realign = round( linspace( 1, size( data, 2 ), round( ( fss / fs ) * size( data, 2 ) ) ) );
% 
%         data_D = single( data_DH( :, idx_realign ) );
%         data_T = single( data_TH( :, idx_realign ) );
%         data_A = single( data_AH( :, idx_realign ) );
%         data_B = single( data_BH( :, idx_realign ) );
% 
%         [ ~, loc ] = min( abs( bsxfun( @minus, event( 1, : ), transpose( idx_realign ) ) ), [], 1 );
%         event( 1, : ) = loc;
%         event( 3, : ) = round( ( fss / fs ) * event( 3, : ) );
% 
%         clear idx_realign loc data_DH data_TH data_AH data_BH
% 
%         % -------------------------------------------------------------------------
% 
%         save( [ 'CSD', fname( 4 : end ) ], 'fs', 'fss', 'event', 'data_D', 'data_T', 'data_A', 'data_B' )
%         clear fs fss event data data_D data_T data_A data_B
%         clear raw event_raw
%         clear fname
% 
%     catch
% 
%         warning( [ 'Fail to CSD (', num2str( fn ), ' / ', num2str( size( flist, 1 ) ), ')' ] )
% 
%     end
% 
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
% 
% end; clear fn
% 
% clear flist
% 

%% Missing participants
% 
% flist = dir( 'raw_sub-*.mat' );
% 
% missingParticipants = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn ).name;
% 
%     fflist = dir( [ 'CSD', fname( 4 : end ) ] );
% 
%     if size( fflist, 1 ) == 1
%         missingParticipants( fn, 1 ) = 0;
%     elseif size( fflist, 1 ) == 0
%         missingParticipants( fn, 1 ) = 1;
%     end
%     
%     clear fflist fname
%     disp( [ num2str( fn ), ' / ', num2str( size( flist, 1 ) ) ] )
%     
% end; clear fn
% 
% save( 'missingParticipants.mat', 'missingParticipants' )
% 
