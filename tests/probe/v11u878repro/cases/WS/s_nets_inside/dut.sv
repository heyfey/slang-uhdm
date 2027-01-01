module dut_top (input [3:0] d, input en);
  wire [3:0] loc;
  nmos sw [3:0] (loc, d, en);
endmodule
