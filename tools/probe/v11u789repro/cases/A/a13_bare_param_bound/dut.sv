// verifier 789 grid A (range query naming a dimension): a packed bound that is a bare parameter `[W:0]`
module m #(parameter int W = 6) (input logic [W:0] d [2], output logic [7:0] o);
  wire [7:0] n = $high(d, 2);
  assign o = n;
endmodule
