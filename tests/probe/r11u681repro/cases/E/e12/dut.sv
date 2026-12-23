module top;
function static int unsigned M(int unsigned S);
    M = 0;
    if (S > 2) M = S;
endfunction
localparam int unsigned P = M(4);
endmodule
