module dut #(parameter int W = 8) (input logic clk, input logic [W-1:0] d, output logic [W-1:0] y);
  typedef struct { logic [W-1:0] arr [2]; } s_t;
  s_t s;
  always_ff @(posedge clk) s.arr[1][0+:W/2] <= d[3:0];
  assign y = s.arr[1];
endmodule
