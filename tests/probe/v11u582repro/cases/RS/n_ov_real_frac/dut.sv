module ch #(parameter real R = 1.5) (output logic [31:0] q);
  wire [7:0] n = R;
  assign q = n;
endmodule
module top (output logic [31:0] q);
  ch #(.R(3.5)) u(.q(q));
endmodule
