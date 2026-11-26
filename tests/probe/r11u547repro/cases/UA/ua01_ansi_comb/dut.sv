// § udpAnsiNoIoDecl547: an ANSI UDP header lists no io_decl
primitive and_udp(output y, input a, input b);
  table
    0 ? : 0;
    ? 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut(input logic a, b, output wire y);
  and_udp u0(y, a, b);
endmodule
