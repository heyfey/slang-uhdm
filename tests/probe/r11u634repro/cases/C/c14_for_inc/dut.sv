module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      x = '0;
      for (int i = 0; i < 2; i = i + 1 + 32'(a))
        x[0] = 1'b1;
    end
  end
endmodule
