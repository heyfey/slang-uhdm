module dut(input logic a, b, c, en, output wire y);
  nmos m(y, a, b & en);
endmodule
