// § ndaUnpackedQueryFold784 verifier grid QV: the queried array an output port (`output logic [3:0] d [5]`) and `$left`
module dut (output logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $left(d);
  assign o = w;
endmodule
