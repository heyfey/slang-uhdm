module m #(parameter bit [2:0] P = 3'b101)
  (output logic [2:0][1:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam L = P[0] ? 3'd1 : 3'd2;
    assign o[i] = L;
  end
endmodule
module top(output logic [2:0][1:0] o);
  m u (.o(o));
endmodule
