// verifier 789 grid A (range query naming a dimension): two net declarations in a generate-for, by dimension and by element
module m(input logic [9:0] d [5], output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    wire [7:0] n = $high(d, 2);
    wire [7:0] k = $low(d[i]);
    assign o[i] = n + k;
  end
endmodule
