package pk;
  localparam bit [2:0] C = {1'b1, 1'b0, 1'b1};
endpackage
module sub #(parameter bit [2:0] m = 3'b000) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[0];
    assign o[i] = p;
  end
endmodule
module top(output int o [3], output int q [3]);
  sub #(.m(pk::C)) a (o);
  sub b (q);
endmodule
