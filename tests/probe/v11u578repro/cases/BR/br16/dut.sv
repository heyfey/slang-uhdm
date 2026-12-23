module dut (input logic [2:0] x, output logic [3:0] y);
  localparam [7:0] p = 8'h5;
  assign y = {p[x +: 2], 2'b0};
endmodule
