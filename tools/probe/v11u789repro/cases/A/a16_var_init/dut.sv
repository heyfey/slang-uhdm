// verifier 789 grid A (range query naming a dimension): a logic variable initializer
module m(input logic [9:0] d [5], output logic [7:0] o);
  logic [7:0] n = $high(d, 2);
  assign o = n;
endmodule
