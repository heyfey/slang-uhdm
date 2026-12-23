// verifier 789 grid A (range query naming a dimension): an array of scalar logic (no packed dimension), dimension 1
module m(input logic d [3:7], output logic [7:0] o);
  wire [7:0] n = $high(d, 1);
  assign o = n;
endmodule
