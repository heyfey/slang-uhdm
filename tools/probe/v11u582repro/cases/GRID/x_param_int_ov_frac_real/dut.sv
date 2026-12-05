module ch #(parameter int R = 1) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [31:0] q);
  ch #(.R(4.5)) u(.q(q));
endmodule
