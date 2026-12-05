module dut (input logic [1:0] x, output logic [4:0] y);
  localparam [5:15] p = 11'b10110011100;
  assign y = p[11 + x -: 5];
endmodule
