// verifier 789 grid A (range query naming a dimension): the dimension argument an expression `1+1`
module m(input logic [7:0] d [5], output logic [7:0] o);
  wire [7:0] n = $high(d, 1+1);
  assign o = n;
endmodule
