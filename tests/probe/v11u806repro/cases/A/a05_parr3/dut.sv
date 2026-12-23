module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  logic [1:0][1:0][1:0] q;
  assign q = '{1: c[1:0] , default: c[3:2]};
  assign y = q;
endmodule
