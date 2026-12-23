module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  logic [7:0] v;
  assign v = '{7: a[0], default: a[1]};
  assign y = v;
endmodule
