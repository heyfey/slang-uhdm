module dut(input logic [1:0] a, output logic [3:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      for (int k = 0; k < 2; k++)
        x[2*i+k] = 1'(a);
    end
  end
endmodule
