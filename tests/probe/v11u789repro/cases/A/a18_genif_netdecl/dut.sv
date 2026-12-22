// verifier 789 grid A (range query naming a dimension): a net declaration in a generate-if
module m #(parameter bit P = 1) (input logic [9:0] d [5], output logic [7:0] o);
  if (P) begin : g
    wire [7:0] n = $high(d, 2);
    assign o = n;
  end
endmodule
