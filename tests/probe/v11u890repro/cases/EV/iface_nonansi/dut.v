interface I(a);
  input a;
  logic x;
endinterface
module top(input a);
  I i(a);
endmodule
