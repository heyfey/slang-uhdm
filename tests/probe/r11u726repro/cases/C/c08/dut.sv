module m #(parameter bit [2:0] P = 3'b101)
  (output logic [2:0][1:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam bit [1:0] L = P[0] + P[1] + P[2];
    assign o[i] = L;
  end
endmodule
module top(output logic [2:0][1:0] o);
  m u (.o(o));
endmodule
