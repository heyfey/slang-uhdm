// § ndaUnpackedQueryFold784 verifier grid QV: n01 with an `int` element type (`input int d [5]`) and `$right`
module dut (input int d [5], output logic [7:0] o);
  wire [7:0] w = $right(d);
  assign o = w;
endmodule
