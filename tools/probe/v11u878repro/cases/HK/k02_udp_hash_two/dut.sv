primitive pu (output y, input p, input q);
  table
    0 0 : 0;
    0 1 : 0;
    1 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut_top(input a, input c, output q, output r);
  pu #4 u1 (q, a, c), u2 (r, c, a);
endmodule
