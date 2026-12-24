module snk (input logic [71:0] d, output logic [7:0] q);
  assign q = 8'(d);
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q);
  snk s0(.d({64'd1 << 2, 8'h0}), .q(q));
endmodule

module top(output logic [7:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
