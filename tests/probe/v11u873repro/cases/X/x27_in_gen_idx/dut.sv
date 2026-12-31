module m (input .p(w[3:0]));
wire [7:0] w;
endmodule
module top;
  logic [3:0] x [3];
  for (genvar i = 0; i < 3; i++) begin : g
    m u (.p(x[i]));
  end
endmodule
