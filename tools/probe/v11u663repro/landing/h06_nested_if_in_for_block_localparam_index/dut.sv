module top #(parameter bit [7:0] P = 8'hA5, parameter int M = 1)(output logic [7:0] o);
  for (genvar i = 0; i < 4; i++) begin : g
    localparam int J = i * 2;
    if (M) begin : y
      assign o[J] = P[J];
      assign o[J + 1] = P[i];
    end
  end
endmodule
