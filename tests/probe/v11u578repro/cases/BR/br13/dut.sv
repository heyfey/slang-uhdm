module dut (input logic [2:0] x, output logic [1:0] y, output logic [1:0] z);
  localparam [7:0] p = 8'h5;
  assign y = p[x +: 2];
  assign z = p[3:2];
endmodule
