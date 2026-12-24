program prg (input logic [7:0] d);
endprogram

module mid #(parameter int SH = 2) (output logic [7:0] q);
  prg p0(.d({4'b0001 << SH, 4'b1}));
  assign q = 8'b0;
endmodule

module top(output logic [7:0] q);
  mid #(.SH(5)) m(.q(q));
endmodule
