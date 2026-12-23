module sub #(parameter bit [2:0] m = 3'b001) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[i] + m[i];
    assign o[i] = p;
  end
endmodule
module mid #(parameter bit [2:0] m = 3'b010) (output int o [3]);
  sub #(.m(m)) s (o);
endmodule
module top(output int o [3]);
  mid #(.m(
     3'b100)) u (o);
endmodule
