module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    logic t;
    always_comb begin
      t = a[i];
      x[i] = t;
    end
  end
endmodule
