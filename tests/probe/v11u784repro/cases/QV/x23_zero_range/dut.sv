// § ndaUnpackedQueryFold784 verifier grid QV: n01 with the range `[0:0]` and `$high`
module dut (input logic [3:0] d [0:0], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
