module dut(input logic [7:0] a, output logic [1:0] y);
  assign y = '{a[0], a[1]};
endmodule
