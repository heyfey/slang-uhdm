module ch #(parameter real R = 1.5) (output logic [31:0] q);
  logic [3:0] a, b;
  assign {a, b} = R;
  assign q = {a, b};
endmodule
module top (output logic [31:0] q);
  ch #(.R(4.0)) u(.q(q));
endmodule
