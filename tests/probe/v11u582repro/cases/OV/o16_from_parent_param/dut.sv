module ch #(parameter real R = 1.5) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [31:0] q);
  localparam real A = 4.0;
  ch #(.R(A)) u(.q(q));
endmodule
