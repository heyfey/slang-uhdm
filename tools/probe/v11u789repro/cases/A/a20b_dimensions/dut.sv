// verifier 789 grid A (range query naming a dimension): $dimensions
module m(input logic [9:0] d [5], output logic [7:0] o);
  wire [7:0] n = $dimensions(d);
  assign o = n;
endmodule
