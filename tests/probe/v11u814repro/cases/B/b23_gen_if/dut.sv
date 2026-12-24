module snk (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q);
  if (SH > 3) begin : g
    snk s(.d({4'b0001 << SH, 4'b1}), .q(q));
  end
endmodule

module top(output logic [7:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
