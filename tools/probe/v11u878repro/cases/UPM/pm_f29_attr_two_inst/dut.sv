primitive pu (output y, input p, input q);
  table
    0 0 : 0;
    0 1 : 0;
    1 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut_top;
  wire w0, w1, w2, w3, w4, y, p, q;
  wire [1:0] v;
  pu u1 ((* a *) (* b = 2 *) w0, w1, w2);
endmodule
