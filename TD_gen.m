function varsT = TD_gen( varsT )
% generate, Toy Dynamics Data

linX = linspace( 0, 1, varsT.nBins );

[ surfX, surfY ] = meshgrid( linX );

pointSet = nan( varsT.nBins .^ 2, varsT.nBins .^ 2 );
ct_c = 0;
for c1 = linX
    for c2 = linX
        ct_c = ct_c + 1;
        pointSet( :, ct_c ) = mvnpdf( [ surfX( : ), surfY( : ) ], [ c1, c2 ], varsT.std * eye( 2 )  );
    end
end

seqSet = cell( 1, 2 * varsT.nBins );
ct_n = 0;
for n1 = 1 : varsT.nBins
    n2 = [ [ 1 : varsT.nBins ], [ varsT.nBins : -1 : 1 ] ];
    ct_n = ct_n + 1;
    seq = pointSet( :, sub2ind( [ varsT.nBins, varsT.nBins ], repmat( n1, [ 2 * varsT.nBins, 1 ] ), transpose( n2 ) ) );
    seqSet{ 1, ct_n } = seq;
end
for n2 = 1 : varsT.nBins
    n1 = [ [ 1 : varsT.nBins ], [ varsT.nBins : -1 : 1 ] ];
    ct_n = ct_n + 1;
    seq = pointSet( :, sub2ind( [ varsT.nBins, varsT.nBins ], transpose( n1 ), repmat( n2, [ 2 * varsT.nBins, 1 ] ) ) );
    seqSet{ 1, ct_n } = seq;
end

L_data = ( 2 * varsT.nBins ) * varsT.rep * ( 2 * varsT.nBins ) * varsT.iter;

varsT.data = nan( varsT.nBins .^ 2, L_data );
varsT.index = nan( 1, L_data );
ct_iter = 0;
for iter = 1 : varsT.iter
    if strcmpi( varsT.order, 'regular' )
        seqn = [ 1 : 2 * varsT.nBins ];
    elseif strcmpi( varsT.order, 'random' )
        seqn = randperm( 2 * varsT.nBins );
    end
    ct_seqs = 0;
    for seqs = 1 : 2 * varsT.nBins
        varsT.data( :, ct_iter * ( ( 2 * varsT.nBins ) * varsT.rep * ( 2 * varsT.nBins ) ) + ct_seqs * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( 2 * varsT.nBins ) * varsT.rep ] ) = ...
            repmat( seqSet{ 1, seqn( seqs ) }, [ 1, varsT.rep ] );
        varsT.index( 1, ct_iter * ( ( 2 * varsT.nBins ) * varsT.rep * ( 2 * varsT.nBins ) ) + ct_seqs * ( ( 2 * varsT.nBins ) * varsT.rep ) + [ 1 : ( 2 * varsT.nBins ) * varsT.rep ] ) = seqn( seqs );
        ct_seqs = ct_seqs + 1;
    end
    ct_iter = ct_iter + 1;
end
