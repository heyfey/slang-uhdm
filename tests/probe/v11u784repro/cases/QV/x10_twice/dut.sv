// § ndaUnpackedQueryFold784 verifier grid QV: n01 with two nets declared by one statement over the same array (`$high`, `$low`)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w1 = $high(d), w2 = $low(d);
  assign o = w1 ^ w2;
endmodule
