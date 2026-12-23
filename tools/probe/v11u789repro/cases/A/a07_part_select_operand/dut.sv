// verifier 789 grid A (range query naming a dimension): a part-select operand (a slice of the unpacked array)
module m(input logic [7:0] d [5], output logic [7:0] o);
  wire [7:0] n = $high(d[0:1], 2);
  assign o = n;
endmodule
