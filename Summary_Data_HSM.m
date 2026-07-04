% Summary_Data_Hierarchy_of_Supported_Modules
clear; close all; clc



%% Summary, Toy_Dynamics
% 
% dname = 'Toy_Dynamics';
% 
% cd( [ pwd, '\', dname ] )
% 
% fname = [ 'Storage_', dname, '_HSM_Eval_regular_1.mat' ];
% 
% load( fname )
% 
% fname = [ 'Storage_', dname, '_HSM_Eval_random_1.mat' ];
% 
% load( fname )
% 
% CS_data = {};
% CS_act_regular = {};
% CS_act_random = {};
% CS_act_regular_0 = {};
% CS_act_random_0 = {};
% 
% for m1 = [ 1 : 6 ]
%     for h = [ 1 : 4 ]
%         mm = 1;% 1: mean, 2: median
% 
%         mAct_data = m_data;
%         mAct_act_regular = m_act_regular_3{ m1, 1 }{ h, 1 };
%         mAct_act_random = m_act_random_3{ m1, 1 }{ h, 1 };
% 
%         Ls = size( mAct_data, 2 );
%         for s1 = 1 : Ls
%             for s2 = 1 : Ls
% 
%                 a1 = mAct_data{ mm, s1 };
%                 a2 = mAct_data{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_data{ s1, s2 } = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_act_regular{ mm, s1 };
%                 a2 = mAct_act_regular{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_act_regular{ s1, s2 }( :, :, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_act_random{ mm, s1 };
%                 a2 = mAct_act_random{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_act_random{ s1, s2 }( :, :, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end
%         end
%         clear Ls s1 s2 a1 a2
% 
%         mAct_act_regular = m_act_regular_0{ m1, 1 }{ h, 1 };
%         mAct_act_random = m_act_random_0{ m1, 1 }{ h, 1 };
% 
%         Ls = size( mAct_data, 2 );
%         for s1 = 1 : Ls
%             for s2 = 1 : Ls
% 
%                 a1 = mAct_act_regular{ mm, s1 };
%                 a2 = mAct_act_regular{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_act_regular_0{ s1, s2 }( :, :, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 a1 = mAct_act_random{ mm, s1 };
%                 a2 = mAct_act_random{ mm, s2 };
%                 a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                 a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                 CS_act_random_0{ s1, s2 }( :, :, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%             end
%         end
%         clear Ls s1 s2 a1 a2
% 
%         clear mAct_data mAct_act_regular mAct_act_random
%     end; clear h
% end; clear m1
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'acc_data', 'acc_act_regular_0', 'acc_act_regular_1', 'acc_act_regular_2', 'acc_act_regular_3', 'acc_act_random_0', 'acc_act_random_1', 'acc_act_random_2', 'acc_act_random_3', ...
%     'CS_data', 'CS_act_regular', 'CS_act_random', 'CS_act_regular_0', 'CS_act_random_0' )
% 

%% Summary, EEG_Gameplay
% 
% dname = 'EEG_Gameplay';
% fnames = 'Storage_EEG_Gameplay_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acc_data1, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acc_act_31{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data1;
%             mAct_act = m_act_31{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, EEG_Gameplay_woM
% 
% dname = 'EEG_Gameplay_woM';
% fnames = 'Storage_EEG_Gameplay_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acc_data1, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acc_act_31{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data1;
%             mAct_act = m_act_31{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, TW_EEG_Gameplay
% 
% dname = 'TW_EEG_Gameplay';
% fnames = 'Storage_TW_EEG_Gameplay_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acc_data1, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acc_act_31{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data1;
%             mAct_act = m_act_31{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, fMRI_Sternberg
% 
% dname = 'fMRI_Sternberg';
% fnames = 'Storage_fMRI_Sternberg_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, fMRI_Sternberg_woM
% 
% dname = 'fMRI_Sternberg_woM';
% fnames = 'Storage_fMRI_Sternberg_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, CI_Licking
% 
% dname = 'CI_Licking';
% fnames = 'Storage_CI_Licking_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, CI_Licking_woM
% 
% dname = 'CI_Licking_woM';
% fnames = 'Storage_CI_Licking_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, EEG_Parkinson
% 
% dname = 'EEG_Parkinson';
% fnames = 'Storage_EEG_Parkinson_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% load( 'P_info.mat' )
% load( 'missingParticipants.mat' )
% P_info = P_info( missingParticipants == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data4, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_34{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data4;
%             mAct_act = m_act_34{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, EEG_Parkinson_woM
% 
% dname = 'EEG_Parkinson_woM';
% fnames = 'Storage_EEG_Parkinson_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% load( 'P_info.mat' )
% load( 'missingParticipants.mat' )
% P_info = P_info( missingParticipants == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data4, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_34{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data4;
%             mAct_act = m_act_34{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, TW_EEG_Parkinson
% 
% dname = 'TW_EEG_Parkinson';
% fnames = 'Storage_TW_EEG_Parkinson_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% load( 'P_info.mat' )
% load( 'missingParticipants.mat' )
% P_info = P_info( missingParticipants == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data4, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_34{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data4;
%             mAct_act = m_act_34{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, EEG_Alzheimer
% 
% dname = 'EEG_Alzheimer';
% fnames = 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% load( 'P_info.mat' )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acc_data3, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acc_act_33{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data3;
%             mAct_act = m_act_33{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, EEG_Alzheimer_woM
% 
% dname = 'EEG_Alzheimer_woM';
% fnames = 'Storage_EEG_Alzheimer_HSM_Eval_1*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'chanloc.mat' )
% 
% load( 'P_info.mat' )
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acc_data3, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acc_act_33{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data3;
%             mAct_act = m_act_33{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'ch_name', 'chanloc3D', 'chanloc2D', ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, fMRI_Depression
% 
% dname = 'fMRI_Depression';
% fnames = 'Storage_fMRI_Depression_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, fMRI_Depression_woM
% 
% dname = 'fMRI_Depression_woM';
% fnames = 'Storage_fMRI_Depression_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, fMRI_Schizophrenia
% 
% dname = 'fMRI_Schizophrenia';
% fnames = 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 

%% Summary, fMRI_Schizophrenia_woM
% 
% dname = 'fMRI_Schizophrenia_woM';
% fnames = 'Storage_fMRI_Schizophrenia_HSM_Eval_0*.mat';
% 
% cd( [ pwd, '\', dname ] )
% 
% load( 'P_info.mat' )
% load( 'missingParticipant.mat' )
% P_info = P_info( missingParticipant == 0, : );
% 
% flist = dir( fnames );
% 
% all_acc_data = [];
% all_acc_act = [];
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
% 
%             all_acc_data( :, fn ) = mean( acce_data, 2, 'omitnan' );
%             all_acc_act( :, fn, h, m1 ) = mean( acce_act_3{ m1, 1 }{ h, 1 }, 2, 'omitnan' );
% 
%         end; clear h
%     end; clear m1
% 
% end; clear fn
% 
% all_CS_data = {};
% all_CS_act = {};
% 
% for fn = 1 : size( flist, 1 )
% 
%     fname = flist( fn, 1 ).name;
% 
%     load( fname )
% 
%     for m1 = [ 1 : 2 ]
%         for h = [ 1 : 4 ]
%             mm = 1;% 1: mean, 2: median
% 
%             mAct_data = m_data;
%             mAct_act = m_act_3{ m1, 1 }{ h, 1 };
% 
%             Ls = size( mAct_data, 2 );
%             for s1 = 1 : Ls
%                 for s2 = 1 : Ls
% 
%                     a1 = mAct_data{ mm, s1 };
%                     a2 = mAct_data{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_data{ s1, s2 }( :, :, fn ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                     a1 = mAct_act{ mm, s1 };
%                     a2 = mAct_act{ mm, s2 };
%                     a1 = a1 ./ sqrt( sum( a1 .^ 2, 1, 'omitnan' ) );
%                     a2 = a2 ./ sqrt( sum( a2 .^ 2, 1, 'omitnan' ) );
%                     all_CS_act{ s1, s2 }( :, :, fn, h, m1 ) = squeeze( sum( permute( a1, [ 2, 1 ] ) .* permute( a2, [ 3, 1, 2 ] ), 2, 'omitnan' ) );
% 
%                 end
%             end
%             clear Ls s1 s2 a1 a2
% 
%             clear mAct_data mAct_act
%         end; clear h
%     end; clear m1
%     clear fname
% 
% end; clear fn
% 
% cd( '..' )
% 
% save( [ 'Summary_Data_', dname, '.mat' ], ...
%     'P_info', ...
%     'all_acc_data', 'all_acc_act', ...
%     'all_CS_data', 'all_CS_act' )
% 
