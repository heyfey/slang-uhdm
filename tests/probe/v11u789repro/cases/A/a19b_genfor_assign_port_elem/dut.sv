// verifier 789 grid A (range query naming a dimension): an element select left side in a generate-for, element-select operand
module m(input logic [9:0] d [5], output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = $high(d[i]);
  end
endmodule
