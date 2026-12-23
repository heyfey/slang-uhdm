// § udpAnsiNoIoDecl547: ANSI sequential UDP (output reg)
primitive latch_udp(output reg q, input d, input en);
  table
    0 1 : ? : 0;
    1 1 : ? : 1;
    ? 0 : ? : -;
  endtable
endprimitive
module dut(input logic d, en, output wire q);
  latch_udp l0(q, d, en);
endmodule
