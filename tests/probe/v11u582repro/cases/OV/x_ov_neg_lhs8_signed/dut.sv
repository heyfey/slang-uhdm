module ch #(parameter real R = 1.5) (output logic signed [7:0] q);
  assign q = R;
endmodule
module top (output logic signed [7:0] q);
  ch #(.R(-200.0)) u(.q(q));
endmodule
