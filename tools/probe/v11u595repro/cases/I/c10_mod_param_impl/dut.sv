module top;
  interface class Ifc #(type T = int);
  endclass
  class Impl implements Ifc#(logic);
  endclass
endmodule
