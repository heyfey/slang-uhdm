module dut(input logic [15:0] v, input logic [1:0] k, output logic [3:0] y);
  localparam int W [2] = '{4, 8};
  assign y = v[W[0] +: 4];
endmodule
