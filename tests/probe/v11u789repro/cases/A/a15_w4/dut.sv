// verifier 789 grid A (range query naming a dimension): the net 4 bits
module m(input logic [9:0] d [5], output logic [3:0] o);
  wire [3:0] n = $high(d, 2);
  assign o = n;
endmodule
