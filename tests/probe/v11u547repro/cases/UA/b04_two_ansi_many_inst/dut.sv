// udpAnsiNoIoDecl547: v11u547 attack UA/b04_two_ansi_many_inst
primitive and_u(output y, input a, input b);
  table
    0 ? : 0;
    ? 0 : 0;
    1 1 : 1;
  endtable
endprimitive
primitive mux_u(output y, input s, input a, input b);
  table
    0 0 ? : 0;
    0 1 ? : 1;
    1 ? 0 : 0;
    1 ? 1 : 1;
  endtable
endprimitive
module dut(input logic a, b, s, output wire y0, y1, y2);
  and_u g0(y0, a, b);
  and_u g1(y1, b, a);
  mux_u g2(y2, s, a, b);
endmodule
