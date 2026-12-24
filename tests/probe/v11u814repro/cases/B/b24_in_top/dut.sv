module snk (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule

module top(output logic [7:0] q);
  snk s0(.d({4'b0011 << 1, 4'b1}), .q(q));
endmodule
