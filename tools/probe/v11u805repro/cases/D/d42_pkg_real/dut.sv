package pr;
  parameter real PR = 2.5;
endpackage
module sub #(parameter real G = 3.25) (output longint o);
  localparam int K = int'(pr::PR * G);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
