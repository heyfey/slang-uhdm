// verifier 789 grid A (range query naming a dimension): $right dimension 1 of a size `[5]`
module m(input logic [9:0] d [5], output logic [7:0] o);
  wire [7:0] n = $right(d, 1);
  assign o = n;
endmodule
