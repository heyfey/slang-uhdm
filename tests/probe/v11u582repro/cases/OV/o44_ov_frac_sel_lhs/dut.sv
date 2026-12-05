module ch #(parameter real R = 1.5) (output logic [31:0] q);
  assign q[7:0] = R;
  assign q[31:8] = 0;
endmodule
module top (output logic [31:0] q);
  ch #(.R(4.5)) u(.q(q));
endmodule
