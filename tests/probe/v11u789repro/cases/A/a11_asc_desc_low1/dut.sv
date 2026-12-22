// verifier 789 grid A (range query naming a dimension): an ascending packed and a descending unpacked range, $low dimension 1
module m(input logic [0:7] d [4:1], output logic [7:0] o);
  wire [7:0] n = $low(d, 1);
  assign o = n;
endmodule
