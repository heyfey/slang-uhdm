// verifier 789 grid A (range query naming a dimension): two element selects of a two-unpacked array
module m(input logic [7:0] d [3][4], output logic [7:0] o);
  wire [7:0] n = $high(d[0][1]);
  assign o = n;
endmodule
