module sub #(parameter bit [2:0] m = 3'b000) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[0];
    assign o[i] = p;
  end
endmodule
module top(output int o [3], output int q [3]);
  sub #(.m(3'b101)) a (o);
  sub #(.m(3'b010)) b (q);
endmodule
