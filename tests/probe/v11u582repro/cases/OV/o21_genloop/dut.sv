module ch #(parameter real R = 1.5) (output logic [31:0] q);
  assign q = R;
endmodule
module top (output logic [63:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    ch #(.R(i + 3.0)) u(.q(q[32*i +: 32]));
  end
endmodule
