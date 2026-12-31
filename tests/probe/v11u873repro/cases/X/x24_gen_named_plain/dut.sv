module m (output .p(r[3:0]));
logic [7:0] r;
endmodule
module top;
  wire [3:0] x0, x1, x2;
  for (genvar i = 0; i < 3; i++) begin : g
    m u (.p(x0));
  end
endmodule
