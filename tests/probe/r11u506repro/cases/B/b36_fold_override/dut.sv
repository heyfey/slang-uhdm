// r11u506 B/b36: size cast of a literal by an overridden parameter
// The grid and its README: tools/probe/r11u506repro/README.md.
module sub #(parameter int W = 8) (output logic [15:0] o);
  assign o = W'(16'h1ff);
endmodule
module dut (output logic [15:0] o1, o2);
  sub u1 (.o(o1));
  sub #(.W(4)) u2 (.o(o2));
endmodule
