module top #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    always_comb o[i] = P[i];
  end
endmodule
