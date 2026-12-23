interface ifc;
  class A #(type T = int);
    T v;
  endclass
endinterface
module top;
  ifc u();
endmodule
