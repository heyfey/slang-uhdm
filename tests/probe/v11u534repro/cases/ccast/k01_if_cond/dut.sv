module dut(input logic [7:0] a, output logic y);
  always_comb begin
    if (const'(a) == 8'h3) y = 1'b1; else y = 1'b0;
  end
endmodule
