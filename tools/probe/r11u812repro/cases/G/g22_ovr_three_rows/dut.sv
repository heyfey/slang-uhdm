module sub #(parameter bit [1:0][2:0] m = 6'b000000) (output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = m[1][i] + m[0][i];
    assign o[i] = p;
  end
endmodule
module top(output int o [3], output int q [3]);
  sub #(.m(6'b110011)) a (o);
  sub b (q);
endmodule
