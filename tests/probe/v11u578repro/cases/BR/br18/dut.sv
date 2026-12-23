module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  localparam [7:0] r = p + 1;
  assign y = r[x +: 2];
endmodule
