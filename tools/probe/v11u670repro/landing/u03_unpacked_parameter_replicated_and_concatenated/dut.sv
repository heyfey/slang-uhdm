module ch #(parameter int T [4] = '{4{0}}) (output int o);
  assign o = T[3];
endmodule
module top(output int a, output int b);
  localparam int C [4] = {1, 2, 3, 4};
  ch #(.T('{2{1, 2}})) u0(.o(a));
  ch #(.T(C)) u1(.o(b));
endmodule
