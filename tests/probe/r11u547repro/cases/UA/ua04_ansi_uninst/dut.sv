// § udpAnsiNoIoDecl547: an ANSI UDP nobody instantiates
primitive or_udp(output y, input a, input b);
  table
    1 ? : 1;
    ? 1 : 1;
    0 0 : 0;
  endtable
endprimitive
module dut(input logic a, b, output logic y);
  assign y = a | b;
endmodule
