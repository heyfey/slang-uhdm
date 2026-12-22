primitive inv_p(output o, input i);
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
module top;
  if (1) begin : g
    inv_p p1(gn, gm);
  end
endmodule
