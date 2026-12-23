module sub(input int a, output int b);
  assign b = a;
endmodule
module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    sub u(.a(p), .b(o[i]));
  end
endmodule
