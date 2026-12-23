module ch #(parameter type T = real, parameter T R = 1.5) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [31:0] q);
  ch #(.R(4.0)) u(.q(q));
endmodule
