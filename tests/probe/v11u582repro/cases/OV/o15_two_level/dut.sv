module ch #(parameter real R = 1.5) (output logic [31:0] q);
  assign q = R;
endmodule
module mid #(parameter real M = 2.5) (output logic [31:0] q);
  ch #(.R(M)) u(.q(q));
endmodule
module top (output logic [31:0] q);
  mid #(.M(6.0)) m(.q(q));
endmodule
