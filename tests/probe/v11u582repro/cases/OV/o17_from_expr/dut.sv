module ch #(parameter real R = 1.5) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [31:0] q);
  ch #(.R(1.5 + 2.5)) u(.q(q));
endmodule
