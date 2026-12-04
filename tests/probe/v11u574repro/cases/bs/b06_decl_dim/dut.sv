module dut(input logic [15:0] v, output logic [3:0] y);
  localparam int W [2] = '{4, 8};
  logic [W[0]-1:0] t;
  assign t = v[3:0];
  assign y = t;
endmodule
