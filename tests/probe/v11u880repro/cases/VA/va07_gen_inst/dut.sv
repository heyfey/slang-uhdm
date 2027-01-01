module s (input wire [3:0] a [2], output [3:0] o);
  assign o = a[0];
endmodule
module m (input [3:0] x [2], output [3:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    s u (.a(x), .o(o[i]));
  end
endmodule
