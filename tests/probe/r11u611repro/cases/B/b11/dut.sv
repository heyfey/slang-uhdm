module dut #(parameter int W = 8) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [W-1:0] t;
    assign t = a[i][0+:W/2];
  end
  assign y = g[0].t;
endmodule
