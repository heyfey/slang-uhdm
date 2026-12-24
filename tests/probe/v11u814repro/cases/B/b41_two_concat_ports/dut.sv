module snk (input logic [7:0] d, input logic [3:0] e, output logic [7:0] q);
  assign q = d ^ {4'b0, e};
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q);
  snk s0(.d({4'b0001 << SH, 4'b1}), .e({2'b10, 2'b01}), .q(q));
endmodule

module top(output logic [7:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
