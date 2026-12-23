module dut(input logic [7:0] a, input logic [3:0] c, output logic [1:0][3:0] y);
  assign y = '{1: '{2: a[0], default: a[1]}, 0: c};
endmodule
