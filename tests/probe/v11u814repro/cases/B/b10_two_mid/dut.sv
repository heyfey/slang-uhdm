module snk (input logic [7:0] d, output logic [7:0] q);
  assign q = 8'(d);
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q);
  snk s0(.d({4'b0001 << SH, 4'b0}), .q(q));
endmodule

module top(output logic [7:0] q);
  mid #(.SH(1)) m(.q(q));
  mid #(.SH(3)) n(.q());
endmodule
