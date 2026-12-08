module c #(parameter B = 1+1);
  logic [7:0] o, p, q;
  assign o = B + 1;
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    c #(.B('d3)) u();
  end
endmodule
