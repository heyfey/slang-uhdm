module ch #(parameter real R = 1.5) (output logic [7:0] q);
  assign q = R;
endmodule
module top (output logic [7:0] q);
  ch #(.R(-2.0)) u(.q(q));
endmodule
