module top #(parameter logic [7:0] P = 'hA5)(output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = P[i];
  end
endmodule
