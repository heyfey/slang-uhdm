module top(input a);
  I u(.a(a));
endmodule
interface I(input a);
  logic x;
endinterface
