// r11u506 B/b27: size cast by a default-less untyped parameter
// The grid and its README: tools/probe/r11u506repro/README.md.
module sub #(parameter W) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub #(.W(8)) u (.a(a), .o(o));
endmodule
