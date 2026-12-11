module top;
function static int unsigned M(int unsigned SRC[3]);
    M = SRC[1];
endfunction
localparam int unsigned P = M('{3,4,5});
endmodule
