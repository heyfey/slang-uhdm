module top;
localparam real R[2] = '{1.5, 3.5};
function static int unsigned M(real SRC[2]);
    if (SRC[1] > 2.0) M = 7; else M = 8;
endfunction
localparam int unsigned P = M(R);
endmodule
