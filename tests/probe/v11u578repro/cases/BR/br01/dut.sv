module dut (input logic [2:0] x, output logic [1:0] y, output logic [7:0] z);
  localparam [7:0] p = 8'h5;
  assign z = p;
  assign y = p[x +: 2];
endmodule
