module top #(parameter bit [1:0][3:0] P = 8'hA5)(output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 4; j++) begin : h
      assign o[i][j] = P[i][j];
    end
  end
endmodule
