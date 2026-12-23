module ch #(parameter shortreal R = 1.5) (output logic [31:0] q);
  assign q = 0;
endmodule
module top (output logic [31:0] q);
  ch #(.R(2.0)) u(.q(q));
endmodule
