// control for § udpAnsiNoIoDecl547: the non-ANSI header keeps its io_decls
primitive and_udp(y, a, b);
  output y;
  input a, b;
  table
    0 ? : 0;
    ? 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut(input logic a, b, output wire y);
  and_udp u0(y, a, b);
endmodule
