module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  assign y = '{7: a[c[1:0]], default: a[1]};
endmodule
