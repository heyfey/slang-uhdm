module dut (input logic [2:0] x, output logic [1:0] y);
  localparam logic [7:0] p = 8'h5;
  wire [1:0] t = p[x +: 2];
  assign y = t;
endmodule
