// verifier 789 grid A (range query naming a dimension): $increment with a dimension argument
module m(input logic [9:0] d [5], output logic [7:0] o);
  wire [7:0] n = $increment(d, 2);
  assign o = n;
endmodule
