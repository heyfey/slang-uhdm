module ch #(parameter int T [4] = '{1, 2, 3, 4}, parameter int M [2][2] = '{'{1, 2}, '{3, 4}}) (output int o);
  assign o = T[0] + M[1][1];
endmodule
module top(output int a, output int b, output int c, output int d);
  localparam int LT [4] = '{9, 8, 7, 6};
  ch u0(.o(a));
  ch #(.T('{5, 6, 7, 8})) u1(.o(b));
  ch #(.T(LT), .M('{'{0, 0}, '{0, 1}})) u2(.o(c));
  ch #(.T('{default: 0})) u3(.o(d));
endmodule
