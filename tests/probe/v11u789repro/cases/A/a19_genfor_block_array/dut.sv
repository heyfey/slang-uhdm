// verifier 789 grid A (range query naming a dimension): a block-local array operand, continuous assignment in a generate-for
module m(output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [5:1] v [3];
    wire [7:0] n;
    assign n = $low(v, 2);
    assign o[i] = n;
  end
endmodule
