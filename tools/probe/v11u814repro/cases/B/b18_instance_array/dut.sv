module snk (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule

module mid #(parameter int SH = 2) (output logic [15:0] q);
  snk s0 [1:0] (.d({8'h12, 8'h34}), .q(q));
endmodule

module top(output logic [15:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
