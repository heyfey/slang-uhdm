primitive myand(output y, input a, input b);
  table
    0 ? : 0;
    ? 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module top;
  logic a, b, c, d, y, z;
  myand u1 (y, a, b), u2 (z, c, d);
endmodule
