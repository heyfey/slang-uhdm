module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    logic t [2];
    always_comb begin
      t[0] = a[i];
      t[1] = t[0];
    end
    assign x[i] = t[1];
  end
endmodule
