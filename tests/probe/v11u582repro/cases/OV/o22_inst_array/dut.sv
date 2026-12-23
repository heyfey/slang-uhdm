module ch #(parameter real R = 1.5) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [63:0] q);
  ch #(.R(5.0)) u[1:0] (.q(q));
endmodule
