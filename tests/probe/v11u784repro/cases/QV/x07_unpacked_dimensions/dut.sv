// § ndaUnpackedQueryFold784 verifier grid QV: n01 with `$unpacked_dimensions(d)` (not a query of the law: the base's bytes)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $unpacked_dimensions(d);
  assign o = w;
endmodule
