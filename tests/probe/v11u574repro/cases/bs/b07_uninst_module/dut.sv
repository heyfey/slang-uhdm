module other(input logic [15:0] v, output logic [3:0] y);
  localparam int W [2] = '{4, 8};
  assign y = v[W[0]-1:0];
endmodule
module dut(input logic a);
endmodule
