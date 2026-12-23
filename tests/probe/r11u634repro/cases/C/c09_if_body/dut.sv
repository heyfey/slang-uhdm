module dut(input logic [1:0] a, input logic c, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      x = '0;
      if (c) x[0] = 1'(a);
    end
  end
endmodule
