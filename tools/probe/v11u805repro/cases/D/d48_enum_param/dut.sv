module sub #(parameter real G = 3.25) (output longint o);
  typedef enum int { E0, E1, E13 = 13, E14 = 14 } e_t;
  localparam e_t K = e_t'(int'(G * 4.0));
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
