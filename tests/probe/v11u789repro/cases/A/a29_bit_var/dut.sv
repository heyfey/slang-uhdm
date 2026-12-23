// verifier 789 grid A (range query naming a dimension): a bit variable array, two packed dimensions, element select then dimension 2
module m(output logic [7:0] o);
  bit [3:0][5:1] d [2];
  wire [7:0] n = $low(d[1], 2);
  assign o = n;
endmodule
