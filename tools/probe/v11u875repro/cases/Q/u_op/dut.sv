primitive pu(output y, input x);
  table
    0 : 0;
    1 : 1;
  endtable
endprimitive

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  pu g(o[0], P + 1);
endmodule
