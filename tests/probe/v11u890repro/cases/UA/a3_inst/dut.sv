primitive pu (output y, input p, input q);
  table
    0 0 : 0;
    0 1 : 0;
    1 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut_top;
  wire w1, w2, nz;
  (* keep *) pu #(1) u1 (nz, w1, w2);
endmodule
