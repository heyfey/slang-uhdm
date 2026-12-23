// verifier 789 grid A (range query naming a dimension): an unpacked range with a sized bound `[2'd1:4]`, dimension 1
module m(input logic [9:0] d [2'd1:4], output logic [7:0] o);
  wire [7:0] n = $low(d, 1);
  assign o = n;
endmodule
