module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  wire [7:0] w;
  assign w = '{7: a[0], default: a[1]};
  assign y = w;
endmodule
