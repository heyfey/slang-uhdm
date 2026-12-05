module ch #(parameter real R = 1.5) (output logic [31:0] q);
  realtime a;
  assign a = R;
  assign q = 0;
endmodule
module top (output logic [31:0] q);
  ch #(.R(-4.0)) u(.q(q));
endmodule
