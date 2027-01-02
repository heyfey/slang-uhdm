interface I();
  logic x;
endinterface
module sub();
  I i();
endmodule
module top();
  sub s();
endmodule
