package b;
  class cb;
    int x = a::A;
  endclass
endpackage
package a;
  parameter int A = 1;
  class ca;
    int y;
  endclass
endpackage
module top(output int o);
  assign o = a::A;
endmodule
