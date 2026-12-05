module ch #(parameter real R = 2.0) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [63:0] q);
  ch u0(.q(q[31:0]));
  ch #(.R(5.5)) u1(.q(q[63:32]));
endmodule
