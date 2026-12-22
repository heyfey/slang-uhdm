// verifier 789 grid A (range query naming a dimension): an element select by a module variable
module m(input logic [9:0] d [5], output logic [7:0] o);
  logic [2:0] k;
  wire [7:0] n = $high(d[k]);
  assign o = n;
endmodule
