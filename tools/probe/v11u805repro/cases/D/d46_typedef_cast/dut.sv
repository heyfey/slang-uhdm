module sub #(parameter real G = 3.25) (output longint o);
  typedef int my_t;
  localparam my_t K = my_t'(G * 4.0);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
