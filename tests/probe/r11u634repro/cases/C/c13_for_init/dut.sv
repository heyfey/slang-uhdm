module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      x = '0;
      for (int i = 32'(a); i < 2; i++)
        x[0] = 1'b1;
    end
  end
endmodule
