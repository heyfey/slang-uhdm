module c #(parameter signed B = 1);
  logic [7:0] o;
  assign o = B;
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    c #(.B('d3)) u();
  end
endmodule
