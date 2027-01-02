primitive u2(output reg q, input d, input c);
  table
    ? r : ? : 0;
    ? f : ? : -;
  endtable
endprimitive
module top(input a, c, output b);
  u2 #(3) g (b, a, c);
endmodule
