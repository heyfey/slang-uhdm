primitive p (z, a);
  output z;
  input a;
  table
    0 : 0;
    1 : 1;
  endtable
endprimitive
module t;
  wire q, i;
  p #(0.1) m0 (q, i);
endmodule
