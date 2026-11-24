module sub #(parameter int P [2] = '{0, 3}) (output int a, output int b);
  assign a = P[0];
  assign b = P[1];
endmodule
module top(output int a [3], output int b [3]);
  generate for (genvar i = 0; i < 3; i++) begin : g
    sub #(.P('{i, i + 10})) o(a[i], b[i]);
  end endgenerate
endmodule
