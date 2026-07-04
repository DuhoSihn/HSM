% Analysis_Hierarchy_of_Supported_Modules
% fMRI_Schizophrenia
clear; close all; clc



%% Count, Events...
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_Data*.mat' );
% 
% nEvents = [];
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for tEvent = 1 : 4
%         nEvents( fn, tEvent ) = length( find( event( 2, : ) == tEvent ) ); 
%     end; clear tEvent
% 
% end; clear fn
% 
% figure
% plot( sum( nEvents, 2 ), '-o' )
% 
% figure
% errorbar( [ 1 : 4 ], mean( nEvents, 1 ), std( nEvents, 0, 1 ) )
% set( gca, 'xlim', 0.5 + [ 0, 4 ] )
% 

%% Figure, Decoding (0)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% 
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
% 
%         flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% 
%         all_acc_data = [];
%         all_acc_act = [];
%         ct = zeros( 1, 3 );
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             g = P_info( fn, 1 );
%             ct( 1, g ) = ct( 1, g ) + 1;
% 
%             all_acc_data( :, fn, ct( 1, g ) ) = acc_data;
%             all_acc_act( :, fn, ct( 1, g ) ) = acc_act_3{ m1, 1 }{ h, 1 };
% 
%         end; clear fn
% 
%         timeDomain = 3.0 * [ 0 : 9 ];
% 
%         y_lim = [ 0.2, 1.0 ];
%         
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         subplot( 2, 1, 1 )
%         g = 1;
%         hold on
%         errorbar( timeDomain, mean( all_acc_data( :, :, g ), 2, 'omitnan' ), std( all_acc_data( :, :, g ), 0, 2, 'omitnan' ) / sqrt( size( all_acc_data, 2 ) ), '-r' )
%         errorbar( timeDomain, mean( all_acc_act( :, :, g ), 2, 'omitnan' ), std( all_acc_act( :, :, g ), 0, 2, 'omitnan' ) / sqrt( size( all_acc_act, 2 ) ), '-b' )
%         set( gca, 'ylim', y_lim )
%         subplot( 2, 1, 2 )
%         g = 2;
%         hold on
%         errorbar( timeDomain, mean( all_acc_data( :, :, g ), 2, 'omitnan' ), std( all_acc_data( :, :, g ), 0, 2, 'omitnan' ) / sqrt( size( all_acc_data, 2 ) ), '-r' )
%         errorbar( timeDomain, mean( all_acc_act( :, :, g ), 2, 'omitnan' ), std( all_acc_act( :, :, g ), 0, 2, 'omitnan' ) / sqrt( size( all_acc_act, 2 ) ), '-b' )
%         set( gca, 'ylim', y_lim )
%         clear g
% 
%     end; clear h
% end; clear m1
% 
% 
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
% 
%         flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% 
%         all_acc_data = {};
%         all_acc_act_3 = {};
%         ct = zeros( 1, 3 );
% 
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             g = P_info( fn, 1 );
%             ct( 1, g ) = ct( 1, g ) + 1;
% 
%             all_acc_data{ g, 1 }( :, ct( 1, g ) ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act_3{ g, 1 }( :, ct( 1, g ) ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear fn ct
% 
% 
%         xWidth = 0.025 * [ -1, 1 ];
%         markersize_pts = 5;
%         linewidth_line = 2;
%         color_pts = 0.5 * [ 1, 1, 1 ];
%         color_line1 = [ 1, 0, 0 ];
%         color_line2 = [ 0, 0, 1 ];
%         y_lim = [ 0.4, 1.0 ];
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 3
%             pts = transpose( all_acc_data{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 3 ], 'ylim', y_lim )
% 
%     end; clear h
% end; clear m1
% 

%% Figure, Decoding (1)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
% 
%         flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_1*.mat' );
% 
%         all_acc_data = {};
%         all_acc_act_3 = {};
%         ct = zeros( 1, 3 );
% 
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             g = P_info( fn, 1 );
%             ct( 1, g ) = ct( 1, g ) + 1;
% 
%             all_acc_data{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data, 2, 'omitnan' );
%             all_acc_act_3{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear fn ct
% 
% 
%         xWidth = 0.025 * [ -1, 1 ];
%         markersize_pts = 5;
%         linewidth_line = 2;
%         color_pts = 0.5 * [ 1, 1, 1 ];
%         color_line1 = [ 1, 0, 0 ];
%         color_line2 = [ 0, 0, 1 ];
%         y_lim = [ 0.4, 1.0 ];
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 2
%             pts = transpose( all_acc_data{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
% 
%     end; clear h
% end; clear m1
% 

%% Figure, Decoding (2)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
% 
%         flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_2*.mat' );
% 
%         all_acc_data = {};
%         all_acc_act_3 = {};
%         ct = zeros( 1, 3 );
% 
%         for fn = 1 : size( flist, 1 )
% 
%             fname = flist( fn, 1 ).name;
% 
%             load( fname )
% 
%             g = P_info( fn, 1 );
%             ct( 1, g ) = ct( 1, g ) + 1;
% 
%             all_acc_data{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data, 2, 'omitnan' );
%             all_acc_act_3{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear fn ct
% 
% 
%         xWidth = 0.025 * [ -1, 1 ];
%         markersize_pts = 5;
%         linewidth_line = 2;
%         color_pts = 0.5 * [ 1, 1, 1 ];
%         color_line1 = [ 1, 0, 0 ];
%         color_line2 = [ 0, 0, 1 ];
%         y_lim = [ 0.4, 1.0 ];
% 
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 5
%             pts = transpose( all_acc_data{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_3{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 5 ], 'ylim', y_lim )
% 
%     end; clear h
% end; clear m1
% 

%% Figure, Similarity (1, 2)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_2*.mat' );
% 
% CS_m_data = {};
% CS_m_act_3 = {};
% 
% ct = zeros( 1, 3 );
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     g = P_info( fn, 1 );
%     ct( 1, g ) = ct( 1, g ) + 1;
% 
%     m1 = 2;
%     h = 4;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data = m_data;
%     mAct_3 = m_act_3{ m1, 1 }{ h, 1 };
% 
%     Ls = size( mAct_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data{ mm, s1 };
%             a2 = mAct_data{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_3{ mm, s1 };
%             a2 = mAct_3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_3{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     clear mAct_data mAct_3
% 
%     clear acc_data m_data acc_act_3 m_act_3
%     clear g
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.9, 1 ];
% % c_lim = [ 0.95, 1 ];
% % c_lim = [ 0.7, 1 ];
% 
% 
% % CS_m = CS_m_data;
% CS_m = CS_m_act_3;
% 
% Ls = size( CS_m, 1 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         for g = 1 : 3
%             CS_m{ s1, s2 }{ g, 1 } = mean( CS_m{ s1, s2 }{ g, 1 }, 3, 'omitnan' );
%         end
%     end
% end
% 
% for g = 1 : 3
%     figure( 'position', [ 0, 0, 1000, 1000 ] )
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%             subplot( Ls, Ls, ( s1 - 1 ) * Ls + s2 )
%             imagesc( CS_m{ s1, s2 }{ g, 1 }, c_lim )
%             colormap( gca, turbo )
%             axis image
%             set( gca, 'xtick', [], 'ytick', [] )
%         end
%     end
% end
% 
% % -------------------------------------------------------------------------
% 
% c_lim = 4 * 10 ^ (-3) * [ -1, 1 ];
% 
% 
% % CS_m = CS_m_data1;
% % CS_m = CS_m_data2;
% CS_m = CS_m_act_31;
% % CS_m = CS_m_act_32;
% 
% Ls = size( CS_m, 1 );
% for s1 = 1 : Ls
%     for s2 = 1 : Ls
%         CS_m{ s1, s2 } = mean( CS_m{ s1, s2 }, 3, 'omitnan' );
%     end
% end
% Lt = size( CS_m{ 1, 1 }, 1 );
% 
% CSs = cell2mat( CS_m );
% 
% [ embedding, scaled_eigval ] = diffusion_mapping( CSs, 3, 0.5, 0 );
% 
% CSe = [];% [ time X condition ]
% for s1 = 1 : Ls
%     CSe = [ CSe, embedding( ( s1 - 1 ) * Lt + [ 1 : Lt ], 1 ) ];
% end
% if h == 3 || h == 2, CSe = -CSe; end
% 
% figure
% imagesc( CSe, c_lim )
% colormap( gca, turbo )
% colorbar
% ylabel( 'Time' )
% xlabel( 'Condition' )
% 

%% Classification (Distances from means)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_1*.mat' );
% flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_2*.mat' );
% 
% ALL_CS_m_data = [];
% ALL_CS_m_act_3 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     CS_m_data = {};
%     CS_m_act_3 = {};
% 
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data = m_data;
%     mAct_3 = {};
%     for h = 1 : 4
%         mAct_3{ h, 1 } = m_act_3{ m1, 1 }{ h, 1 };
%     end; clear h
% 
%     Ls = size( mAct_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data{ mm, s1 };
%             a2 = mAct_data{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             for h = 1 : 4
% 
%                 a1 = mAct_3{ h, 1 }{ mm, s1 };
%                 a2 = mAct_3{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_3{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end; clear h
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     ALL_CS_m_data( :, :, fn ) = cell2mat( CS_m_data );
%     for h = 1 : 4
%         ALL_CS_m_act_3{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_3{ h, 1 } );
%     end; clear h
%     clear CS_m_data CS_m_act_3
% 
%     clear mAct_data mAct_3
%     clear m1 mm
% 
%     clear acc_data m_data acc_act_3 m_act_3 event
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% size_CS = size( ALL_CS_m_data );
% 
% X = transpose( reshape( ALL_CS_m_data, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% Xh = {};
% for h = 1 : 4
%     Xh{ 1, h } = transpose( reshape( ALL_CS_m_act_3{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% end; clear h
% 
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. SCZ)
% 
% compClass = [ 1, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from the means
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_12 = inClass;
% outClass_12 = outClass;
% outClassH_12 = outClassH;
% outClassHW_12 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% % 1 vs. 3 (HC vs. SCZ-SIB)
% 
% compClass = [ 1, 3 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from the means
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_13 = inClass;
% outClass_13 = outClass;
% outClassH_13 = outClassH;
% outClassHW_13 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% % 3 vs. 2 (SCZ-SIB vs. SCZ)
% 
% compClass = [ 3, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from the means
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_23 = inClass;
% outClass_23 = outClass;
% outClassH_23 = outClassH;
% outClassHW_23 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% 
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasD_0.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasD_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% save( 'Storage_fMRI_Schizophrenia_HSM_ClasD_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% 

%% Classification (Naive Bayes Classifier)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_1*.mat' );
% flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_2*.mat' );
% 
% ALL_CS_m_data = [];
% ALL_CS_m_act_3 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     CS_m_data = {};
%     CS_m_act_3 = {};
% 
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data = m_data;
%     mAct_3 = {};
%     for h = 1 : 4
%         mAct_3{ h, 1 } = m_act_3{ m1, 1 }{ h, 1 };
%     end; clear h
% 
%     Ls = size( mAct_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data{ mm, s1 };
%             a2 = mAct_data{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             for h = 1 : 4
% 
%                 a1 = mAct_3{ h, 1 }{ mm, s1 };
%                 a2 = mAct_3{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_3{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end; clear h
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     ALL_CS_m_data( :, :, fn ) = cell2mat( CS_m_data );
%     for h = 1 : 4
%         ALL_CS_m_act_3{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_3{ h, 1 } );
%     end; clear h
%     clear CS_m_data CS_m_act_3
% 
%     clear mAct_data mAct_3
%     clear m1 mm
% 
%     clear acc_data m_data acc_act_3 m_act_3 event
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% size_CS = size( ALL_CS_m_data );
% 
% X = transpose( reshape( ALL_CS_m_data, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% Xh = {};
% for h = 1 : 4
%     Xh{ 1, h } = transpose( reshape( ALL_CS_m_act_3{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% end; clear h
% 
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. SCZ)
% 
% compClass = [ 1, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_12 = inClass;
% outClass_12 = outClass;
% outClassH_12 = outClassH;
% outClassHW_12 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% % 1 vs. 3 (HC vs. SCZ-SIB)
% 
% compClass = [ 1, 3 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_13 = inClass;
% outClass_13 = outClass;
% outClassH_13 = outClassH;
% outClassHW_13 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% % 3 vs. 2 (SCZ-SIB vs. SCZ)
% 
% compClass = [ 3, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_23 = inClass;
% outClass_23 = outClass;
% outClassH_23 = outClassH;
% outClassHW_23 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% 
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasN_0.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasN_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% save( 'Storage_fMRI_Schizophrenia_HSM_ClasN_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% 

%% Classification (Ensemble Classifier)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_1*.mat' );
% flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_2*.mat' );
% 
% ALL_CS_m_data = [];
% ALL_CS_m_act_3 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     CS_m_data = {};
%     CS_m_act_3 = {};
% 
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data = m_data;
%     mAct_3 = {};
%     for h = 1 : 4
%         mAct_3{ h, 1 } = m_act_3{ m1, 1 }{ h, 1 };
%     end; clear h
% 
%     Ls = size( mAct_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data{ mm, s1 };
%             a2 = mAct_data{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             for h = 1 : 4
% 
%                 a1 = mAct_3{ h, 1 }{ mm, s1 };
%                 a2 = mAct_3{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_3{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end; clear h
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     ALL_CS_m_data( :, :, fn ) = cell2mat( CS_m_data );
%     for h = 1 : 4
%         ALL_CS_m_act_3{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_3{ h, 1 } );
%     end; clear h
%     clear CS_m_data CS_m_act_3
% 
%     clear mAct_data mAct_3
%     clear m1 mm
% 
%     clear acc_data m_data acc_act_3 m_act_3 event
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% size_CS = size( ALL_CS_m_data );
% 
% X = transpose( reshape( ALL_CS_m_data, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% Xh = {};
% for h = 1 : 4
%     Xh{ 1, h } = transpose( reshape( ALL_CS_m_act_3{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% end; clear h
% 
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. SCZ)
% 
% compClass = [ 1, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_12 = inClass;
% outClass_12 = outClass;
% outClassH_12 = outClassH;
% outClassHW_12 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% % 1 vs. 3 (HC vs. SCZ-SIB)
% 
% compClass = [ 1, 3 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_13 = inClass;
% outClass_13 = outClass;
% outClassH_13 = outClassH;
% outClassHW_13 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% % 3 vs. 2 (SCZ-SIB vs. SCZ)
% 
% compClass = [ 3, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te Mdl idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_23 = inClass;
% outClass_23 = outClass;
% outClassH_23 = outClassH;
% outClassHW_23 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% 
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasE_0.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasE_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% save( 'Storage_fMRI_Schizophrenia_HSM_ClasE_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% 

%% Classification (CNN)
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat' );
% flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_fMRI_Schizophrenia_HSM_Eval_2*.mat' );
% 
% ALL_CS_m_data = [];
% ALL_CS_m_act_3 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     CS_m_data = {};
%     CS_m_act_3 = {};
% 
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data = m_data;
%     mAct_3 = {};
%     for h = 1 : 4
%         mAct_3{ h, 1 } = m_act_3{ m1, 1 }{ h, 1 };
%     end; clear h
% 
%     Ls = size( mAct_data, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data{ mm, s1 };
%             a2 = mAct_data{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             for h = 1 : 4
% 
%                 a1 = mAct_3{ h, 1 }{ mm, s1 };
%                 a2 = mAct_3{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_3{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end; clear h
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     ALL_CS_m_data( :, :, fn ) = cell2mat( CS_m_data );
%     for h = 1 : 4
%         ALL_CS_m_act_3{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_3{ h, 1 } );
%     end; clear h
%     clear CS_m_data CS_m_act_3
% 
%     clear mAct_data mAct_3
%     clear m1 mm
% 
%     clear acc_data m_data acc_act_3 m_act_3 event
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% size_CS = size( ALL_CS_m_data );
% 
% X = reshape( ALL_CS_m_data, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% Xh = {};
% for h = 1 : 4
%     Xh{ 1, h } = reshape( ALL_CS_m_act_3{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% end; clear h
% XhW = [];
% for h = 1 : 4
%     XhW( :, :, h, : ) = reshape( ALL_CS_m_act_3{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% end; clear h
% 
% % -------------------------------------------------------------------------
% 
% miniBatchSize = 16;
% maxEpochs = 64;
% filterSize1 = 4;
% filterSize2 = 4;
% numFilters = 16;
% numResponses = 2;
% 
% layers = [ ...
%     imageInputLayer( [ size_CS( 1 ), size_CS( 2 ), 1 ] )
%     convolution2dLayer( filterSize1, numFilters )
%     reluLayer
%     layerNormalizationLayer
%     convolution2dLayer( filterSize2, numFilters )
%     reluLayer
%     layerNormalizationLayer
%     globalMaxPooling2dLayer
%     fullyConnectedLayer( numResponses )
%     softmaxLayer
%     classificationLayer ];
% 
% layers4 = [ ...
%     imageInputLayer( [ size_CS( 1 ), size_CS( 2 ), 4 ] )
%     convolution2dLayer( filterSize1, numFilters )
%     reluLayer
%     layerNormalizationLayer
%     convolution2dLayer( filterSize2, numFilters )
%     reluLayer
%     layerNormalizationLayer
%     globalMaxPooling2dLayer
%     fullyConnectedLayer( numResponses )
%     softmaxLayer
%     classificationLayer ];
% 
% options = trainingOptions( 'adam', ...
%     'ExecutionEnvironment', 'auto', ...
%     'Shuffle', 'every-epoch',...
%     'MaxEpochs', maxEpochs, ...
%     'MiniBatchSize', miniBatchSize, ...
%     'GradientThreshold', 1, ...
%     'Verbose',false, ...
%     'LearnRateSchedule', 'piecewise', 'LearnRateDropFactor', 0.01, 'InitialLearnRate', 0.01 );
% 
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. PD)
% 
% compClass = [ 1, 2 ];
% 
% inClass = [];
% outClass = [];
% outClassH = {};
% outClassHW = [];
% ct_p = 0;
% for p = 1 : size_CS( 3 )
% 
%     if P_info( p, 1 ) == compClass( 1 ) || P_info( p, 1 ) == compClass( 2 )
% 
%         ct_p = ct_p + 1;
% 
%         idx_Tr_vec = false( size_CS( 3 ), 1 );
%         idx_Te_vec = false( size_CS( 3 ), 1 );
%         idx_Tr_vec( setdiff( [ 1 : size_CS( 3 ) ], p ) ) = true;
%         idx_Te_vec( p, 1 ) = true;
% 
%         idx_Tr_vec( P_info( :, 1 ) ~= compClass( 1 ) & P_info( :, 1 ) ~= compClass( 2 ), 1 ) = false;
% 
%         idx_Tr = P_info( idx_Tr_vec, 1 );
%         idx_Te = P_info( idx_Te_vec, 1 );
% 
%         inClass( ct_p, 1 ) = idx_Te;
% 
%         Y = X;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%         end; clear h
% 
%         Y = XhW;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te net idx_out
% 
%     end
% 
%     disp( [ num2str( p ), ' / ', num2str( size_CS( 3 ) ) ] )
% 
% end; clear p ct_p
% 
% inClass_12 = inClass;
% outClass_12 = outClass;
% outClassH_12 = outClassH;
% outClassHW_12 = outClassHW;
% 
% clear inClass outClass outClassH outClassHW
% 
% % -------------------------------------------------------------------------
% 
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasC_0.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', '-v7.3' )
% save( 'Storage_fMRI_Schizophrenia_HSM_ClasC_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', '-v7.3' )
% % save( 'Storage_fMRI_Schizophrenia_HSM_ClasC_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', '-v7.3' )
% 

%% Classification Results
% 
% load( 'Storage_fMRI_Schizophrenia_HSM_ClasD_0.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasD_1.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasD_2.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasN_0.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasN_1.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasN_2.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasE_0.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasE_1.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasE_2.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasC_0.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasC_1.mat' )
% % load( 'Storage_fMRI_Schizophrenia_HSM_ClasC_2.mat' )
% 
% 
% compClass = [ 1, 2 ];
% inClass = inClass_12;
% Perf_12_acc = [];
% Perf_12_sen = [];
% Perf_12_spe = [];
% Perf_12H_acc = [];
% Perf_12H_sen = [];
% Perf_12H_spe = [];
% Perf_12HW_acc = [];
% Perf_12HW_sen = [];
% Perf_12HW_spe = [];
% for b = 1
%     outClass = outClass_12( :, b );
%     Perf_12_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_12_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_12_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% for b = 1
%     for h = 1 : 4
%         outClass = outClassH_12{ 1, h }( :, b );
%         Perf_12H_acc( h, b ) = mean( inClass == outClass, 1 );
%         Perf_12H_sen( h, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%         Perf_12H_spe( h, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
%     end; clear h
% end; clear b
% for b = 1
%     outClass = outClassHW_12( :, b );
%     Perf_12HW_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_12HW_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_12HW_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% clear compClass inClass outClass
% 
% 
% compClass = [ 1, 3 ];
% inClass = inClass_13;
% Perf_13_acc = [];
% Perf_13_sen = [];
% Perf_13_spe = [];
% Perf_13H_acc = [];
% Perf_13H_sen = [];
% Perf_13H_spe = [];
% Perf_13HW_acc = [];
% Perf_13HW_sen = [];
% Perf_13HW_spe = [];
% for b = 1
%     outClass = outClass_13( :, b );
%     Perf_13_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_13_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_13_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% for b = 1
%     for h = 1 : 4
%         outClass = outClassH_13{ 1, h }( :, b );
%         Perf_13H_acc( h, b ) = mean( inClass == outClass, 1 );
%         Perf_13H_sen( h, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%         Perf_13H_spe( h, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
%     end; clear h
% end; clear b
% for b = 1
%     outClass = outClassHW_13( :, b );
%     Perf_13HW_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_13HW_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_13HW_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% clear compClass inClass outClass
% 
% 
% compClass = [ 3, 2 ];
% inClass = inClass_23;
% Perf_23_acc = [];
% Perf_23_sen = [];
% Perf_23_spe = [];
% Perf_23H_acc = [];
% Perf_23H_sen = [];
% Perf_23H_spe = [];
% Perf_23HW_acc = [];
% Perf_23HW_sen = [];
% Perf_23HW_spe = [];
% for b = 1
%     outClass = outClass_23( :, b );
%     Perf_23_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_23_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_23_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% for b = 1
%     for h = 1 : 4
%         outClass = outClassH_23{ 1, h }( :, b );
%         Perf_23H_acc( h, b ) = mean( inClass == outClass, 1 );
%         Perf_23H_sen( h, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%         Perf_23H_spe( h, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
%     end; clear h
% end; clear b
% for b = 1
%     outClass = outClassHW_23( :, b );
%     Perf_23HW_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_23HW_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_23HW_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% clear compClass inClass outClass
% 
