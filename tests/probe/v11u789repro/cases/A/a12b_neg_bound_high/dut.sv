// verifier 789 grid A (range query naming a dimension): a negative packed bound, $high reads the other
module m(input logic [3:-4] d [2], output logic [7:0] o);
  wire signed [7:0] n = $high(d, 2);
  assign o = n;
endmodule
