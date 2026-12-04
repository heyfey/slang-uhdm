module dut(input logic [15:0] v, output logic [3:0] y);
  localparam logic [1:0][3:0] W = {4'd3, 4'd7};
  assign y = v[W[1][2:0]:0];
endmodule
