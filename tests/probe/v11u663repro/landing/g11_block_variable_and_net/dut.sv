module top #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    logic x;
    wire w;
    assign x = P[i];
    assign w = P[i];
    assign o[i] = x ^ w;
  end
endmodule
