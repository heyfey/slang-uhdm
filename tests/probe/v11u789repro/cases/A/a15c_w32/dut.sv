// verifier 789 grid A (range query naming a dimension): the net 32 bits
module m(input logic [9:0] d [5], output logic [31:0] o);
  wire [31:0] n = $high(d, 2);
  assign o = n;
endmodule
