module ch #(parameter real A = 1.5, parameter real B = 2.5) (output logic [31:0] q);
  assign q = A + B;
endmodule
module top (output logic [31:0] q);
  ch #(.B(7.0)) u(.q(q));
endmodule
