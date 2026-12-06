module m (input a, output y);
localparam \W_w = 3;
wire [\W_w
:0] v;
assign v = a;
assign y = v[0];
endmodule
