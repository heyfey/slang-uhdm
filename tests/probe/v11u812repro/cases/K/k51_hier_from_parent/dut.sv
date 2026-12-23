module sub(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    assign o[i] = p;
  end
endmodule
module top(output int o [3], output int q);
  sub u(o);
  assign q = u.g[1].p;
endmodule
