// § ndaUnpackedQueryFold784 verifier grid QV: n01 with the size `[1]` (`$high` is 0)
module dut (input logic [3:0] d [1], output logic [7:0] o);
  wire [7:0] w = $high(d);
  assign o = w;
endmodule
