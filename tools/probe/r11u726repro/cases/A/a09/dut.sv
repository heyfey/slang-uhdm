module m #(parameter bit [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C})
  (output logic [3:0][7:0] r);
  for (genvar i = 0; i < 4; i++) begin : g
    assign r[i] = P[i];
  end
endmodule
module top(output logic [3:0][7:0] r);
  m u (.r(r));
endmodule
