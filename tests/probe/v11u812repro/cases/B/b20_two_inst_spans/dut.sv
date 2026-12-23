module sub #(parameter bit [2:0] m = 3'b001) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[i];
    assign o[i] = p;
  end
endmodule
module top(output int o [3], output int q [3], output int r [3]);
  sub #(.m(3'b100)) u (o);
  sub v (q);
  sub #(.m(3'b010)) w (r);
endmodule
