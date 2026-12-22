// verifier 789 grid A (range query naming a dimension): the dimension argument a localparam
module m(input logic [7:0] d [5], output logic [7:0] o);
  localparam int K = 2;
  wire [7:0] n = $high(d, K);
  assign o = n;
endmodule
