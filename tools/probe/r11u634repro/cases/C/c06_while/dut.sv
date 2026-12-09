module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      automatic int i = 0;
      x = '0;
      while (i < 2) begin
        x[0] = 1'(a);
        i++;
      end
    end
  end
endmodule
