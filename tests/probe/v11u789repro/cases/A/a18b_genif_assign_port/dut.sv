// verifier 789 grid A (range query naming a dimension): a continuous assignment onto the module's port in a generate-if
module m #(parameter bit P = 1) (input logic [9:0] d [5], output logic [7:0] o);
  if (P) begin : g
    assign o = $high(d, 2);
  end
endmodule
