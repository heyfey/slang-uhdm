module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  localparam int q = 3;
  assign y = p[q +: 2];
endmodule
