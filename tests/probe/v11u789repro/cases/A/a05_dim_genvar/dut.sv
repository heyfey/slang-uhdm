// verifier 789 grid A (range query naming a dimension): the dimension argument a genvar, net declaration in a generate-for
module m(input logic [7:0] d [5], output logic [7:0] o [2]);
  for (genvar i = 1; i < 3; i++) begin : g
    wire [7:0] n = $high(d, i);
    assign o[i-1] = n;
  end
endmodule
