module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  localparam [7:0] r = p;
  assign y = p[x +: 2];
endmodule
