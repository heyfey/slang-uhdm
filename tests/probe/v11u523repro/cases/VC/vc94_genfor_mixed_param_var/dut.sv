module top #(parameter int P = 3) (output logic [7:0] q [2]);
  logic [7:0] base = 8'd10;
  int ib = 4;
  for (genvar i = 0; i < 2; i++) begin : g
    assign q[i] = base + P + ib + i;
  end
endmodule
