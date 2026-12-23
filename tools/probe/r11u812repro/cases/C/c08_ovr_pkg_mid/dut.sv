package pk;
  localparam bit [1:0][2:0] C = {3'b111, 3'b011};
endpackage
module sub #(parameter bit [1:0][2:0] m = 6'b000000) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[1][i] + m[0][i];
    assign o[i] = p;
  end
endmodule
module mid #(parameter bit [1:0][2:0] m = 6'b000000) (output int o [3]);
  sub #(.m(m)) s (o);
endmodule
module top(output int o [3], output int q [3]);
  mid #(.m(pk::C)) a (o);
  mid b (q);
endmodule
