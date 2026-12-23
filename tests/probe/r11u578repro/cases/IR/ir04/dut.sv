module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  assign y = p[1 + x -: 2];
endmodule
