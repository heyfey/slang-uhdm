module dut #(parameter int W = 8) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  always_comb begin
    y = '0;
    y[3:0] = a[1][0+:W/2];
  end
endmodule
