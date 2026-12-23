module ch #(parameter R = 4'b0101) (output logic [31:0] q);
  assign q = 0;
endmodule
module top (output logic [31:0] q);
  ch #(.R(4.0)) u(.q(q));
endmodule
