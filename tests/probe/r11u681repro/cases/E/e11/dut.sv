module top;
function static int unsigned M(int unsigned S);
    M = 0;
    if (S > M) M = S;
endfunction
localparam int unsigned P = M(4);
endmodule
