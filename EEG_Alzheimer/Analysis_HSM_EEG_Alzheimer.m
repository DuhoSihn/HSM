% Analysis_Hierarchy_of_Supported_Modules
% EEG_Alzheimer
clear; close all; clc



%% Figure, Decoding (1)
%
% load( 'P_info.mat' )
%
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
%
%         flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat' );
%
%         all_acc_data1 = {};
%         all_acc_data2 = {};
%         all_acc_data3 = {};
%         all_acc_data4 = {};
%         all_acc_act_31 = {};
%         all_acc_act_32 = {};
%         all_acc_act_33 = {};
%         all_acc_act_34 = {};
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
%             all_acc_data1{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data1, 2, 'omitnan' );
%             all_acc_data2{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data2, 2, 'omitnan' );
%             all_acc_data3{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data3, 2, 'omitnan' );
%             all_acc_data4{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data4, 2, 'omitnan' );
%             all_acc_act_31{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_31{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_32{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_32{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_33{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_33{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_34{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_34{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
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
%             pts = transpose( all_acc_data1{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data1{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data1{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 2
%             pts = transpose( all_acc_data2{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data2{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data2{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 2
%             pts = transpose( all_acc_data3{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data3{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data3{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_33{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_33{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_33{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 2 ], 'ylim', y_lim )
%
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 2
%             pts = transpose( all_acc_data4{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data4{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data4{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_34{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_34{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_34{ 3, 1 }( tEvent, : ) );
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
%
% for m1 = [ 1 : 2 ]
%     for h = [ 1 : 4 ]
%
%         flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_2*.mat' );
%
%         all_acc_data1 = {};
%         all_acc_data2 = {};
%         all_acc_data3 = {};
%         all_acc_data4 = {};
%         all_acc_act_31 = {};
%         all_acc_act_32 = {};
%         all_acc_act_33 = {};
%         all_acc_act_34 = {};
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
%             all_acc_data1{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data1, 2, 'omitnan' );
%             all_acc_data2{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data2, 2, 'omitnan' );
%             all_acc_data3{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data3, 2, 'omitnan' );
%             all_acc_data4{ g, 1 }( :, ct( 1, g ) ) = mean( acc_data4, 2, 'omitnan' );
%             all_acc_act_31{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_31{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_32{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_32{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_33{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_33{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
%             all_acc_act_34{ g, 1 }( :, ct( 1, g ) ) = mean( acc_act_34{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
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
%             pts = transpose( all_acc_data1{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data1{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data1{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_31{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 5 ], 'ylim', y_lim )
%
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 5
%             pts = transpose( all_acc_data2{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data2{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data2{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_32{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 5 ], 'ylim', y_lim )
%
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 5
%             pts = transpose( all_acc_data3{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data3{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data3{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_33{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_33{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_33{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.2;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%         end; clear tEvent
%         set( gca, 'xlim', 0.5 + [ 0, 5 ], 'ylim', y_lim )
%
%         figure( 'position', [ 100, 100, 400, 400 ] )
%         hold on
%         for tEvent = 1 : 5
%             pts = transpose( all_acc_data4{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.2;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data4{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.15;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_data4{ 3, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth - 0.1;
%             color_line = color_line1;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_34{ 1, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.1;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_34{ 2, 1 }( tEvent, : ) );
%             xRange = tEvent + xWidth + 0.15;
%             color_line = color_line2;
%             fct_boxplot( pts, xRange, markersize_pts, linewidth_line, color_pts, color_line )
%             pts = transpose( all_acc_act_34{ 3, 1 }( tEvent, : ) );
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
% 
% flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_2*.mat' );
% 
% CS_m_data1 = {};
% CS_m_data2 = {};
% CS_m_data3 = {};
% CS_m_data4 = {};
% CS_m_act_31 = {};
% CS_m_act_32 = {};
% CS_m_act_33 = {};
% CS_m_act_34 = {};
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
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_data3 = m_data3;
%     mAct_data4 = m_data4;
%     mAct_31 = m_act_31{ m1, 1 }{ h, 1 };
%     mAct_32 = m_act_32{ m1, 1 }{ h, 1 };
%     mAct_33 = m_act_33{ m1, 1 }{ h, 1 };
%     mAct_34 = m_act_34{ m1, 1 }{ h, 1 };
% 
%     Ls = size( mAct_data1, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data1{ mm, s1 };
%             a2 = mAct_data1{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data1{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data2{ mm, s1 };
%             a2 = mAct_data2{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data2{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data3{ mm, s1 };
%             a2 = mAct_data3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data3{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data4{ mm, s1 };
%             a2 = mAct_data4{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data4{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_31{ mm, s1 };
%             a2 = mAct_31{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_31{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_32{ mm, s1 };
%             a2 = mAct_32{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_32{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_33{ mm, s1 };
%             a2 = mAct_33{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_33{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_34{ mm, s1 };
%             a2 = mAct_34{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_act_34{ s1, s2 }{ g, 1 }( :, :, ct( 1, g ) ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     clear mAct_data1 mAct_data2 mAct_data3 mAct_data4 mAct_31 mAct_32 mAct_33 mAct_34
% 
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34
%     clear g
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% c_lim = [ 0.99, 1 ];
% % c_lim = [ 0.97, 1 ];
% % c_lim = [ 0.98, 1 ];
% % c_lim = [ 0.95, 1 ];
% 
% 
% % CS_m = CS_m_data1;
% % CS_m = CS_m_data2;
% % CS_m = CS_m_data3;
% % CS_m = CS_m_data4;
% CS_m = CS_m_act_31;
% % CS_m = CS_m_act_32;
% % CS_m = CS_m_act_33;
% % CS_m = CS_m_act_34;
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
% 
% flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_2*.mat' );
% 
% ALL_CS_m_data1 = [];
% ALL_CS_m_data2 = [];
% ALL_CS_m_data3 = [];
% ALL_CS_m_data4 = [];
% ALL_CS_m_act_31 = {};
% ALL_CS_m_act_32 = {};
% ALL_CS_m_act_33 = {};
% ALL_CS_m_act_34 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     CS_m_data1 = {};
%     CS_m_data2 = {};
%     CS_m_data3 = {};
%     CS_m_data4 = {};
%     CS_m_act_31 = {};
%     CS_m_act_32 = {};
%     CS_m_act_33 = {};
%     CS_m_act_34 = {};
% 
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_data3 = m_data3;
%     mAct_data4 = m_data4;
%     mAct_31 = {};
%     mAct_32 = {};
%     mAct_33 = {};
%     mAct_34 = {};
%     for h = 1 : 4
%         mAct_31{ h, 1 } = m_act_31{ m1, 1 }{ h, 1 };
%         mAct_32{ h, 1 } = m_act_32{ m1, 1 }{ h, 1 };
%         mAct_33{ h, 1 } = m_act_33{ m1, 1 }{ h, 1 };
%         mAct_34{ h, 1 } = m_act_34{ m1, 1 }{ h, 1 };
%     end; clear h
% 
%     Ls = size( mAct_data1, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data1{ mm, s1 };
%             a2 = mAct_data1{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data1{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data2{ mm, s1 };
%             a2 = mAct_data2{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data2{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data3{ mm, s1 };
%             a2 = mAct_data3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data3{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data4{ mm, s1 };
%             a2 = mAct_data4{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data4{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             for h = 1 : 4
% 
%                 a1 = mAct_31{ h, 1 }{ mm, s1 };
%                 a2 = mAct_31{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_31{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_32{ h, 1 }{ mm, s1 };
%                 a2 = mAct_32{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_32{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_33{ h, 1 }{ mm, s1 };
%                 a2 = mAct_33{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_33{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_34{ h, 1 }{ mm, s1 };
%                 a2 = mAct_34{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_34{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end; clear h
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     ALL_CS_m_data1( :, :, fn ) = cell2mat( CS_m_data1 );
%     ALL_CS_m_data2( :, :, fn ) = cell2mat( CS_m_data2 );
%     ALL_CS_m_data3( :, :, fn ) = cell2mat( CS_m_data3 );
%     ALL_CS_m_data4( :, :, fn ) = cell2mat( CS_m_data4 );
%     for h = 1 : 4
%         ALL_CS_m_act_31{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_31{ h, 1 } );
%         ALL_CS_m_act_32{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_32{ h, 1 } );
%         ALL_CS_m_act_33{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_33{ h, 1 } );
%         ALL_CS_m_act_34{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_34{ h, 1 } );
%     end; clear h
%     clear CS_m_data1 CS_m_data2 CS_m_data3 CS_m_data4 CS_m_act_31 CS_m_act_32 CS_m_act_33 CS_m_act_34
% 
%     clear mAct_data1 mAct_data2 mAct_data3 mAct_data4 mAct_31 mAct_32 mAct_33 mAct_34
%     clear m1 mm
% 
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34 event_1 event_2 event_3 event_4
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% size_CS = size( ALL_CS_m_data1 );
% 
% X1 = transpose( reshape( ALL_CS_m_data1, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X2 = transpose( reshape( ALL_CS_m_data2, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X3 = transpose( reshape( ALL_CS_m_data3, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X4 = transpose( reshape( ALL_CS_m_data4, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% Xh1 = {};
% Xh2 = {};
% Xh3 = {};
% Xh4 = {};
% for h = 1 : 4
%     Xh1{ 1, h } = transpose( reshape( ALL_CS_m_act_31{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh2{ 1, h } = transpose( reshape( ALL_CS_m_act_32{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh3{ 1, h } = transpose( reshape( ALL_CS_m_act_33{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh4{ 1, h } = transpose( reshape( ALL_CS_m_act_34{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% end; clear h
% 
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. AD)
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 1 ) = idx_out;
% 
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 2 ) = idx_out;
% 
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 3 ) = idx_out;
% 
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 4 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
% 
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
% 
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 2 ) = idx_out;
% 
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 3 ) = idx_out;
% 
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 1 vs. 3 (HC vs. FTD)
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 1 ) = idx_out;
% 
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 2 ) = idx_out;
% 
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 3 ) = idx_out;
% 
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 4 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
% 
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
% 
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 2 ) = idx_out;
% 
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 3 ) = idx_out;
% 
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 2 vs. 3 (AD vs. FTD)
% 
% compClass = [ 2, 3 ];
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 1 ) = idx_out;
% 
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 2 ) = idx_out;
% 
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 3 ) = idx_out;
% 
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClass( ct_p, 4 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
% 
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
% 
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
% 
%         end; clear h
% 
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 2 ) = idx_out;
% 
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 3 ) = idx_out;
% 
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         idx_out = classifyDfM( data_Te, data_Tr, idx_Tr );% Distances from means
%         outClassHW( ct_p, 4 ) = idx_out;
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
% save( 'Storage_EEG_Alzheimer_HSM_ClasD_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_EEG_Alzheimer_HSM_ClasD_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% 

%% Classification (Naive Bayes Classifier)
%
% load( 'P_info.mat' )
%
% flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_2*.mat' );
%
% ALL_CS_m_data1 = [];
% ALL_CS_m_data2 = [];
% ALL_CS_m_data3 = [];
% ALL_CS_m_data4 = [];
% ALL_CS_m_act_31 = {};
% ALL_CS_m_act_32 = {};
% ALL_CS_m_act_33 = {};
% ALL_CS_m_act_34 = {};
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn, 1 ).name;
%
%     load( fname )
%
%     CS_m_data1 = {};
%     CS_m_data2 = {};
%     CS_m_data3 = {};
%     CS_m_data4 = {};
%     CS_m_act_31 = {};
%     CS_m_act_32 = {};
%     CS_m_act_33 = {};
%     CS_m_act_34 = {};
%
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
%
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_data3 = m_data3;
%     mAct_data4 = m_data4;
%     mAct_31 = {};
%     mAct_32 = {};
%     mAct_33 = {};
%     mAct_34 = {};
%     for h = 1 : 4
%         mAct_31{ h, 1 } = m_act_31{ m1, 1 }{ h, 1 };
%         mAct_32{ h, 1 } = m_act_32{ m1, 1 }{ h, 1 };
%         mAct_33{ h, 1 } = m_act_33{ m1, 1 }{ h, 1 };
%         mAct_34{ h, 1 } = m_act_34{ m1, 1 }{ h, 1 };
%     end; clear h
%
%     Ls = size( mAct_data1, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%
%             a1 = mAct_data1{ mm, s1 };
%             a2 = mAct_data1{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data1{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             a1 = mAct_data2{ mm, s1 };
%             a2 = mAct_data2{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data2{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             a1 = mAct_data3{ mm, s1 };
%             a2 = mAct_data3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data3{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             a1 = mAct_data4{ mm, s1 };
%             a2 = mAct_data4{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data4{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             for h = 1 : 4
%
%                 a1 = mAct_31{ h, 1 }{ mm, s1 };
%                 a2 = mAct_31{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_31{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%                 a1 = mAct_32{ h, 1 }{ mm, s1 };
%                 a2 = mAct_32{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_32{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%                 a1 = mAct_33{ h, 1 }{ mm, s1 };
%                 a2 = mAct_33{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_33{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%                 a1 = mAct_34{ h, 1 }{ mm, s1 };
%                 a2 = mAct_34{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_34{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             end; clear h
%
%         end
%     end
%     clear Ls s1 s2 a1 a2
%
%     ALL_CS_m_data1( :, :, fn ) = cell2mat( CS_m_data1 );
%     ALL_CS_m_data2( :, :, fn ) = cell2mat( CS_m_data2 );
%     ALL_CS_m_data3( :, :, fn ) = cell2mat( CS_m_data3 );
%     ALL_CS_m_data4( :, :, fn ) = cell2mat( CS_m_data4 );
%     for h = 1 : 4
%         ALL_CS_m_act_31{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_31{ h, 1 } );
%         ALL_CS_m_act_32{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_32{ h, 1 } );
%         ALL_CS_m_act_33{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_33{ h, 1 } );
%         ALL_CS_m_act_34{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_34{ h, 1 } );
%     end; clear h
%     clear CS_m_data1 CS_m_data2 CS_m_data3 CS_m_data4 CS_m_act_31 CS_m_act_32 CS_m_act_33 CS_m_act_34
%
%     clear mAct_data1 mAct_data2 mAct_data3 mAct_data4 mAct_31 mAct_32 mAct_33 mAct_34
%     clear m1 mm
%
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34 event_1 event_2 event_3 event_4
%     clear fname
%
% end; clear fn ct
%
% clear flist
%
% size_CS = size( ALL_CS_m_data1 );
%
% X1 = transpose( reshape( ALL_CS_m_data1, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X2 = transpose( reshape( ALL_CS_m_data2, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X3 = transpose( reshape( ALL_CS_m_data3, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X4 = transpose( reshape( ALL_CS_m_data4, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% Xh1 = {};
% Xh2 = {};
% Xh3 = {};
% Xh4 = {};
% for h = 1 : 4
%     Xh1{ 1, h } = transpose( reshape( ALL_CS_m_act_31{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh2{ 1, h } = transpose( reshape( ALL_CS_m_act_32{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh3{ 1, h } = transpose( reshape( ALL_CS_m_act_33{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh4{ 1, h } = transpose( reshape( ALL_CS_m_act_34{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% end; clear h
%
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. AD)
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
%
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 2 ) = idx_out;
%
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 3 ) = idx_out;
%
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 4 ) = idx_out;
%
%         for h = 1 : 4
%
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
%
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
%
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
%
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
%
%         end; clear h
%
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
%
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 2 ) = idx_out;
%
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 3 ) = idx_out;
%
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 1 vs. 3 (HC vs. FTD)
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
%
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 2 ) = idx_out;
%
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 3 ) = idx_out;
%
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 4 ) = idx_out;
%
%         for h = 1 : 4
%
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
%
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
%
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
%
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
%
%         end; clear h
%
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
%
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 2 ) = idx_out;
%
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 3 ) = idx_out;
%
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 2 vs. 3 (AD vs. FTD)
%
% compClass = [ 2, 3 ];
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
%
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 2 ) = idx_out;
%
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 3 ) = idx_out;
%
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 4 ) = idx_out;
%
%         for h = 1 : 4
%
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
%
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
%
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
%
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
%
%         end; clear h
%
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
%
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 2 ) = idx_out;
%
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 3 ) = idx_out;
%
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcnb( data_Tr, idx_Tr );% Naive Bayes Classifier
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% save( 'Storage_EEG_Alzheimer_HSM_ClasN_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_EEG_Alzheimer_HSM_ClasN_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
%

%% Classification (Ensemble Classifier)
%
% load( 'P_info.mat' )
%
% flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_2*.mat' );
%
% ALL_CS_m_data1 = [];
% ALL_CS_m_data2 = [];
% ALL_CS_m_data3 = [];
% ALL_CS_m_data4 = [];
% ALL_CS_m_act_31 = {};
% ALL_CS_m_act_32 = {};
% ALL_CS_m_act_33 = {};
% ALL_CS_m_act_34 = {};
%
% for fn = 1 : size( flist, 1 )
%
%     fname = flist( fn, 1 ).name;
%
%     load( fname )
%
%     CS_m_data1 = {};
%     CS_m_data2 = {};
%     CS_m_data3 = {};
%     CS_m_data4 = {};
%     CS_m_act_31 = {};
%     CS_m_act_32 = {};
%     CS_m_act_33 = {};
%     CS_m_act_34 = {};
%
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
%
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_data3 = m_data3;
%     mAct_data4 = m_data4;
%     mAct_31 = {};
%     mAct_32 = {};
%     mAct_33 = {};
%     mAct_34 = {};
%     for h = 1 : 4
%         mAct_31{ h, 1 } = m_act_31{ m1, 1 }{ h, 1 };
%         mAct_32{ h, 1 } = m_act_32{ m1, 1 }{ h, 1 };
%         mAct_33{ h, 1 } = m_act_33{ m1, 1 }{ h, 1 };
%         mAct_34{ h, 1 } = m_act_34{ m1, 1 }{ h, 1 };
%     end; clear h
%
%     Ls = size( mAct_data1, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
%
%             a1 = mAct_data1{ mm, s1 };
%             a2 = mAct_data1{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data1{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             a1 = mAct_data2{ mm, s1 };
%             a2 = mAct_data2{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data2{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             a1 = mAct_data3{ mm, s1 };
%             a2 = mAct_data3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data3{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             a1 = mAct_data4{ mm, s1 };
%             a2 = mAct_data4{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data4{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             for h = 1 : 4
%
%                 a1 = mAct_31{ h, 1 }{ mm, s1 };
%                 a2 = mAct_31{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_31{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%                 a1 = mAct_32{ h, 1 }{ mm, s1 };
%                 a2 = mAct_32{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_32{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%                 a1 = mAct_33{ h, 1 }{ mm, s1 };
%                 a2 = mAct_33{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_33{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%                 a1 = mAct_34{ h, 1 }{ mm, s1 };
%                 a2 = mAct_34{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_34{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
%
%             end; clear h
%
%         end
%     end
%     clear Ls s1 s2 a1 a2
%
%     ALL_CS_m_data1( :, :, fn ) = cell2mat( CS_m_data1 );
%     ALL_CS_m_data2( :, :, fn ) = cell2mat( CS_m_data2 );
%     ALL_CS_m_data3( :, :, fn ) = cell2mat( CS_m_data3 );
%     ALL_CS_m_data4( :, :, fn ) = cell2mat( CS_m_data4 );
%     for h = 1 : 4
%         ALL_CS_m_act_31{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_31{ h, 1 } );
%         ALL_CS_m_act_32{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_32{ h, 1 } );
%         ALL_CS_m_act_33{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_33{ h, 1 } );
%         ALL_CS_m_act_34{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_34{ h, 1 } );
%     end; clear h
%     clear CS_m_data1 CS_m_data2 CS_m_data3 CS_m_data4 CS_m_act_31 CS_m_act_32 CS_m_act_33 CS_m_act_34
%
%     clear mAct_data1 mAct_data2 mAct_data3 mAct_data4 mAct_31 mAct_32 mAct_33 mAct_34
%     clear m1 mm
%
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34 event_1 event_2 event_3 event_4
%     clear fname
%
% end; clear fn ct
%
% clear flist
%
% size_CS = size( ALL_CS_m_data1 );
%
% X1 = transpose( reshape( ALL_CS_m_data1, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X2 = transpose( reshape( ALL_CS_m_data2, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X3 = transpose( reshape( ALL_CS_m_data3, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% X4 = transpose( reshape( ALL_CS_m_data4, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% Xh1 = {};
% Xh2 = {};
% Xh3 = {};
% Xh4 = {};
% for h = 1 : 4
%     Xh1{ 1, h } = transpose( reshape( ALL_CS_m_act_31{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh2{ 1, h } = transpose( reshape( ALL_CS_m_act_32{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh3{ 1, h } = transpose( reshape( ALL_CS_m_act_33{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
%     Xh4{ 1, h } = transpose( reshape( ALL_CS_m_act_34{ h, 1 }, [ prod( size_CS( 1 : 2 ) ), size_CS( 3 ) ] ) );
% end; clear h
%
% % -------------------------------------------------------------------------
% % 1 vs. 2 (HC vs. AD)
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
%
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 2 ) = idx_out;
%
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 3 ) = idx_out;
%
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 4 ) = idx_out;
%
%         for h = 1 : 4
%
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
%
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
%
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
%
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
%
%         end; clear h
%
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
%
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 2 ) = idx_out;
%
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 3 ) = idx_out;
%
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 1 vs. 3 (HC vs. FTD)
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
%
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 2 ) = idx_out;
%
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 3 ) = idx_out;
%
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 4 ) = idx_out;
%
%         for h = 1 : 4
%
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
%
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
%
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
%
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
%
%         end; clear h
%
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
%
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 2 ) = idx_out;
%
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 3 ) = idx_out;
%
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 2 vs. 3 (AD vs. FTD)
%
% compClass = [ 2, 3 ];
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
%         Y = X1;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 1 ) = idx_out;
%
%         Y = X2;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 2 ) = idx_out;
%
%         Y = X3;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 3 ) = idx_out;
%
%         Y = X4;
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClass( ct_p, 4 ) = idx_out;
%
%         for h = 1 : 4
%
%             Y = Xh1{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
%
%             Y = Xh2{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
%
%             Y = Xh3{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
%
%             Y = Xh4{ 1, h };
%             data_Tr = Y( idx_Tr_vec, : );
%             data_Te = Y( idx_Te_vec, : );
%             Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%             idx_out = predict( Mdl, data_Te );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
%
%         end; clear h
%
%         Y = cell2mat( Xh1 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 1 ) = idx_out;
%
%         Y = cell2mat( Xh2 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 2 ) = idx_out;
%
%         Y = cell2mat( Xh3 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 3 ) = idx_out;
%
%         Y = cell2mat( Xh4 );
%         data_Tr = Y( idx_Tr_vec, : );
%         data_Te = Y( idx_Te_vec, : );
%         Mdl = fitcensemble( data_Tr, idx_Tr );% EC
%         idx_out = predict( Mdl, data_Te );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% save( 'Storage_EEG_Alzheimer_HSM_ClasE_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_EEG_Alzheimer_HSM_ClasE_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
%

%% Classification (CNN)
%
% load( 'P_info.mat' )
% 
% flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat' );
% % flist = dir( 'Storage_EEG_Alzheimer_HSM_Eval_2*.mat' );
% 
% ALL_CS_m_data1 = [];
% ALL_CS_m_data2 = [];
% ALL_CS_m_data3 = [];
% ALL_CS_m_data4 = [];
% ALL_CS_m_act_31 = {};
% ALL_CS_m_act_32 = {};
% ALL_CS_m_act_33 = {};
% ALL_CS_m_act_34 = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     CS_m_data1 = {};
%     CS_m_data2 = {};
%     CS_m_data3 = {};
%     CS_m_data4 = {};
%     CS_m_act_31 = {};
%     CS_m_act_32 = {};
%     CS_m_act_33 = {};
%     CS_m_act_34 = {};
% 
%     m1 = 2;
%     mm = 1;% 1: mean, 2: median
% 
%     mAct_data1 = m_data1;
%     mAct_data2 = m_data2;
%     mAct_data3 = m_data3;
%     mAct_data4 = m_data4;
%     mAct_31 = {};
%     mAct_32 = {};
%     mAct_33 = {};
%     mAct_34 = {};
%     for h = 1 : 4
%         mAct_31{ h, 1 } = m_act_31{ m1, 1 }{ h, 1 };
%         mAct_32{ h, 1 } = m_act_32{ m1, 1 }{ h, 1 };
%         mAct_33{ h, 1 } = m_act_33{ m1, 1 }{ h, 1 };
%         mAct_34{ h, 1 } = m_act_34{ m1, 1 }{ h, 1 };
%     end; clear h
% 
%     Ls = size( mAct_data1, 2 );
%     for s1 = 1 : Ls
%         for s2 = 1 : Ls
% 
%             a1 = mAct_data1{ mm, s1 };
%             a2 = mAct_data1{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data1{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data2{ mm, s1 };
%             a2 = mAct_data2{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data2{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data3{ mm, s1 };
%             a2 = mAct_data3{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data3{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             a1 = mAct_data4{ mm, s1 };
%             a2 = mAct_data4{ mm, s2 };
%             a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%             a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%             CS_m_data4{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             for h = 1 : 4
% 
%                 a1 = mAct_31{ h, 1 }{ mm, s1 };
%                 a2 = mAct_31{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_31{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_32{ h, 1 }{ mm, s1 };
%                 a2 = mAct_32{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_32{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_33{ h, 1 }{ mm, s1 };
%                 a2 = mAct_33{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_33{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_34{ h, 1 }{ mm, s1 };
%                 a2 = mAct_34{ h, 1 }{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_m_act_34{ h, 1 }{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end; clear h
% 
%         end
%     end
%     clear Ls s1 s2 a1 a2
% 
%     ALL_CS_m_data1( :, :, fn ) = cell2mat( CS_m_data1 );
%     ALL_CS_m_data2( :, :, fn ) = cell2mat( CS_m_data2 );
%     ALL_CS_m_data3( :, :, fn ) = cell2mat( CS_m_data3 );
%     ALL_CS_m_data4( :, :, fn ) = cell2mat( CS_m_data4 );
%     for h = 1 : 4
%         ALL_CS_m_act_31{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_31{ h, 1 } );
%         ALL_CS_m_act_32{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_32{ h, 1 } );
%         ALL_CS_m_act_33{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_33{ h, 1 } );
%         ALL_CS_m_act_34{ h, 1 }( :, :, fn ) = cell2mat( CS_m_act_34{ h, 1 } );
%     end; clear h
%     clear CS_m_data1 CS_m_data2 CS_m_data3 CS_m_data4 CS_m_act_31 CS_m_act_32 CS_m_act_33 CS_m_act_34
% 
%     clear mAct_data1 mAct_data2 mAct_data3 mAct_data4 mAct_31 mAct_32 mAct_33 mAct_34
%     clear m1 mm
% 
%     clear acc_data1 m_data1 acc_data2 m_data2 acc_data3 m_data3 acc_data4 m_data4 acc_act_31 m_act_31 acc_act_32 m_act_32 acc_act_33 m_act_33 acc_act_34 m_act_34 event_1 event_2 event_3 event_4
%     clear fname
% 
% end; clear fn ct
% 
% clear flist
% 
% % -------------------------------------------------------------------------
% 
% size_CS = size( ALL_CS_m_data1 );
% 
% X1 = reshape( ALL_CS_m_data1, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% X2 = reshape( ALL_CS_m_data2, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% X3 = reshape( ALL_CS_m_data3, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% X4 = reshape( ALL_CS_m_data4, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% Xh1 = {};
% Xh2 = {};
% Xh3 = {};
% Xh4 = {};
% for h = 1 : 4
%     Xh1{ 1, h } = reshape( ALL_CS_m_act_31{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
%     Xh2{ 1, h } = reshape( ALL_CS_m_act_32{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
%     Xh3{ 1, h } = reshape( ALL_CS_m_act_33{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
%     Xh4{ 1, h } = reshape( ALL_CS_m_act_34{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
% end; clear h
% XhW1 = [];
% XhW2 = [];
% XhW3 = [];
% XhW4 = [];
% for h = 1 : 4
%     XhW1( :, :, h, : ) = reshape( ALL_CS_m_act_31{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
%     XhW2( :, :, h, : ) = reshape( ALL_CS_m_act_32{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
%     XhW3( :, :, h, : ) = reshape( ALL_CS_m_act_33{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
%     XhW4( :, :, h, : ) = reshape( ALL_CS_m_act_34{ h, 1 }, [ size_CS( 1 ), size_CS( 2 ), 1, size_CS( 3 ) ] );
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
% % 1 vs. 2 (HC vs. AD)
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
%         Y = X1;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         Y = X2;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 2 ) = idx_out;
% 
%         Y = X3;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 3 ) = idx_out;
% 
%         Y = X4;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 4 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh1{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%             Y = Xh2{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
% 
%             Y = Xh3{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
% 
%             Y = Xh4{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
% 
%         end; clear h
% 
%         Y = XhW1;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         Y = XhW2;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 2 ) = idx_out;
% 
%         Y = XhW3;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 3 ) = idx_out;
% 
%         Y = XhW4;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 4 ) = idx_out;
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
% % 1 vs. 3 (HC vs. FTD)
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
%         Y = X1;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         Y = X2;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 2 ) = idx_out;
% 
%         Y = X3;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 3 ) = idx_out;
% 
%         Y = X4;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 4 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh1{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%             Y = Xh2{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
% 
%             Y = Xh3{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
% 
%             Y = Xh4{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
% 
%         end; clear h
% 
%         Y = XhW1;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         Y = XhW2;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 2 ) = idx_out;
% 
%         Y = XhW3;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 3 ) = idx_out;
% 
%         Y = XhW4;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 4 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te net idx_out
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
% % 2 vs. 3 (AD vs. FTD)
% 
% compClass = [ 2, 3 ];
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
%         Y = X1;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 1 ) = idx_out;
% 
%         Y = X2;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 2 ) = idx_out;
% 
%         Y = X3;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 3 ) = idx_out;
% 
%         Y = X4;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClass( ct_p, 4 ) = idx_out;
% 
%         for h = 1 : 4
% 
%             Y = Xh1{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 1 ) = idx_out;
% 
%             Y = Xh2{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 2 ) = idx_out;
% 
%             Y = Xh3{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 3 ) = idx_out;
% 
%             Y = Xh4{ 1, h };
%             data_Tr = Y( :, :, :, idx_Tr_vec );
%             data_Te = Y( :, :, :, idx_Te_vec );
%             net = trainNetwork( data_Tr, categorical( idx_Tr ), layers, options );
%             idx_out = classify( net, data_Te );
%             idx_out = double( idx_out );
%             outClassH{ 1, h }( ct_p, 4 ) = idx_out;
% 
%         end; clear h
% 
%         Y = XhW1;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 1 ) = idx_out;
% 
%         Y = XhW2;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 2 ) = idx_out;
% 
%         Y = XhW3;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 3 ) = idx_out;
% 
%         Y = XhW4;
%         data_Tr = Y( :, :, :, idx_Tr_vec );
%         data_Te = Y( :, :, :, idx_Te_vec );
%         net = trainNetwork( data_Tr, categorical( idx_Tr ), layers4, options );
%         idx_out = classify( net, data_Te );
%         idx_out = double( idx_out );
%         outClassHW( ct_p, 4 ) = idx_out;
% 
%         clear idx_Tr idx_Te Y data_Tr data_Te net idx_out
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
% save( 'Storage_EEG_Alzheimer_HSM_ClasC_1.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% % save( 'Storage_EEG_Alzheimer_HSM_ClasC_2.mat', 'inClass_12', 'outClass_12', 'outClassH_12', 'outClassHW_12', 'inClass_13', 'outClass_13', 'outClassH_13', 'outClassHW_13', 'inClass_23', 'outClass_23', 'outClassH_23', 'outClassHW_23', '-v7.3' )
% 

%% Classification Results
% 
% load( 'Storage_EEG_Alzheimer_HSM_ClasD_1.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasD_2.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasN_1.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasN_2.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasE_1.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasE_2.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasC_1.mat' )
% % load( 'Storage_EEG_Alzheimer_HSM_ClasC_2.mat' )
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
% for b = 1 : 4
%     outClass = outClass_12( :, b );
%     Perf_12_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_12_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_12_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% for b = 1 : 4
%     for h = 1 : 4
%         outClass = outClassH_12{ 1, h }( :, b );
%         Perf_12H_acc( h, b ) = mean( inClass == outClass, 1 );
%         Perf_12H_sen( h, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%         Perf_12H_spe( h, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
%     end; clear h
% end; clear b
% for b = 1 : 4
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
% for b = 1 : 4
%     outClass = outClass_13( :, b );
%     Perf_13_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_13_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_13_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% for b = 1 : 4
%     for h = 1 : 4
%         outClass = outClassH_13{ 1, h }( :, b );
%         Perf_13H_acc( h, b ) = mean( inClass == outClass, 1 );
%         Perf_13H_sen( h, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%         Perf_13H_spe( h, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
%     end; clear h
% end; clear b
% for b = 1 : 4
%     outClass = outClassHW_13( :, b );
%     Perf_13HW_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_13HW_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_13HW_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% clear compClass inClass outClass
% 
% 
% compClass = [ 2, 3 ];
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
% for b = 1 : 4
%     outClass = outClass_23( :, b );
%     Perf_23_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_23_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_23_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% for b = 1 : 4
%     for h = 1 : 4
%         outClass = outClassH_23{ 1, h }( :, b );
%         Perf_23H_acc( h, b ) = mean( inClass == outClass, 1 );
%         Perf_23H_sen( h, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%         Perf_23H_spe( h, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
%     end; clear h
% end; clear b
% for b = 1 : 4
%     outClass = outClassHW_23( :, b );
%     Perf_23HW_acc( 1, b ) = mean( inClass == outClass, 1 );
%     Perf_23HW_sen( 1, b ) = mean( outClass( inClass == compClass( 2 ) ) == compClass( 2 ), 1 );
%     Perf_23HW_spe( 1, b ) = mean( outClass( inClass == compClass( 1 ) ) == compClass( 1 ), 1 );
% end; clear b
% clear compClass inClass outClass
% 
