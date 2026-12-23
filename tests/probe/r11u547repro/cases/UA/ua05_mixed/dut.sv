// § udpAnsiNoIoDecl547: one ANSI and one non-ANSI UDP side by side
primitive inv_a(output y, input a);
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
primitive inv_n(y, a);
  output y;
  input a;
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
module dut(input logic a, output wire y1, y2);
  inv_a i0(y1, a);
  inv_n i1(y2, a);
endmodule
