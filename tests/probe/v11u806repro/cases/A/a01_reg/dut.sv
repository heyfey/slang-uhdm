module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  reg [7:0] r;
  assign r = '{7: a[0], default: a[1]};
  assign y = r;
endmodule
