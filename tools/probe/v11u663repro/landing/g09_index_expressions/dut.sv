module top #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] o, output logic [7:0] p);
  localparam int W = 4;
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = P[7 - i];
    assign p[i] = P[W - 1];
  end
endmodule
