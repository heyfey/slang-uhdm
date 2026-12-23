// § ndaUnpackedQueryFold784 verifier grid QV: n01 with a signed net (`wire signed [7:0] w = $low(d)`)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire signed [7:0] w = $low(d);
  assign o = w;
endmodule
