module dut (input logic [2:0] x, output logic y);
  localparam [7:0] p = 8'h5;
  assign y = p[x];
endmodule
