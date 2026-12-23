// r11u506 B/b28: parenthesized size cast by an untyped computed localparam (control)
module dut #(parameter int N = 4) (input logic [15:0] a, output logic [15:0] o);
  localparam W = N * 2;
  assign o = (W)'(a);
endmodule
