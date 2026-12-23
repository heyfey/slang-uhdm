// verifier 789 grid A (range query naming a dimension): an ascending packed and a descending unpacked range, $left dimension 2
module m(input logic [0:7] d [4:1], output logic [7:0] o);
  wire [7:0] n = $left(d, 2);
  assign o = n;
endmodule
