module m (input [2:0] a, input b, output [2:0] y);
    for (genvar i = 0; i < 3; i++) begin : g
        or o (y[i], ~a[i], b);
    end
endmodule
