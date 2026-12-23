// § ndaUnpackedQueryFold784 verifier grid QV: n01 with a non-ANSI port declaration (`input [3:0] d [5];` in the body)
module dut (d, o);
  input [3:0] d [5];
  output [7:0] o;
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
