module dut #(parameter int W = 8) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  always_comb begin
    automatic logic [W-1:0] t [2] = a;
    y = t[1][0+:W/2];
  end
endmodule
