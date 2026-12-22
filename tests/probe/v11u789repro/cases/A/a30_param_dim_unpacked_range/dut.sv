// verifier 789 grid A (range query naming a dimension): a parameter dimension argument onto an unpacked range
module m #(parameter int D = 1) (input logic [9:0] d [2:6], output logic [7:0] o);
  wire [7:0] n = $left(d, D);
  assign o = n;
endmodule
