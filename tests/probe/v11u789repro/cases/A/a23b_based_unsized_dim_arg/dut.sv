// verifier 789 grid A (range query naming a dimension): an unsized based dimension argument `'d2`
module m(input logic [9:0] d [5], output logic [7:0] o);
  wire [7:0] n = $high(d, 'd2);
  assign o = n;
endmodule
