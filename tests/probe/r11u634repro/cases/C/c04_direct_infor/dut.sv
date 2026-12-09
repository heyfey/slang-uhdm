module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      for (int i = 0; i < 2; i++)
        x[i] = 1'(a);
    end
  end
endmodule
