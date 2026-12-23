module top #(parameter bit signed [7:0] P = 8'shA5, parameter logic [0:7] Q = 8'h0F)(output logic [7:0] o, output logic [7:0] p);
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = P[i];
    assign p[i] = Q[i];
  end
endmodule
