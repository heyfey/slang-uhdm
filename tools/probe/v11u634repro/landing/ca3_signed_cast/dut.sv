module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      for (int i = 0; i < 2; i++)
        x[i] = (signed'(a) == i);
    end
  end
endmodule
