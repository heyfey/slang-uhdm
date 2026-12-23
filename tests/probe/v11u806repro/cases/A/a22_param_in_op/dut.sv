module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  localparam logic [7:0] P = 8'h5;
  assign y = '{7: a[0] ^ P[0], default: a[1]};
endmodule
