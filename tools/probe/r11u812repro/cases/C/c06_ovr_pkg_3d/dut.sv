package pk;
  localparam bit [1:0][2:0][2:0] T = { {3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000} };
endpackage
module sub #(parameter bit [1:0][2:0][2:0] m = '0) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[1][i][0] + m[1][i][1] + m[1][i][2];
    assign o[i] = p;
  end
endmodule
module top(output int o [3], output int q [3]);
  sub #(.m(pk::T)) a (o);
  sub b (q);
endmodule
