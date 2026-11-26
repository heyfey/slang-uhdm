// udpAnsiNoIoDecl547: v11u547 attack UA/b05_ansi_grouped_inputs
primitive or3(output y, input a, b, c);
  table
    1 ? ? : 1;
    ? 1 ? : 1;
    ? ? 1 : 1;
    0 0 0 : 0;
  endtable
endprimitive
module dut(input logic a, b, c, output wire y);
  or3 g(y, a, b, c);
endmodule
