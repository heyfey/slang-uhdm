module dut_top (output [1:0] ad, output [1:0] bd, input [3:0] d, input [3:0] e);
  and sw [3:0] ({ad, bd}, d, e);
endmodule
