module dut(input logic [15:0] v, output logic [7:0] y);
  localparam int W [2] = '{4, 3};
  assign y = v[W[0]+W[1]:0];
endmodule
