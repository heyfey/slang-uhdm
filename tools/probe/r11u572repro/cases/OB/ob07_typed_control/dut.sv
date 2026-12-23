// control: a typed parameter is another arm
module dut (output int o);
  parameter logic [0:0] P = 1'b1;
  assign o = P;
endmodule
