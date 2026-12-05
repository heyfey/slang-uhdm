module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  assign y = p[3:2];
endmodule
