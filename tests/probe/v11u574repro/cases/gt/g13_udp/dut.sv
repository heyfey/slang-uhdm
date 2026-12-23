primitive u_and(output o, input a, input b);
  table
    1 1 : 1;
    0 ? : 0;
    ? 0 : 0;
  endtable
endprimitive
module dut(input logic a, output wire o);
  u_and u(o, a, 1'b1);
endmodule
