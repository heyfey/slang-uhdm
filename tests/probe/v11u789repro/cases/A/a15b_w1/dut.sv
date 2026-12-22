// verifier 789 grid A (range query naming a dimension): the net 1 bit
module m(input logic [9:0] d [5], output logic o);
  wire n = $high(d, 2);
  assign o = n;
endmodule
