module top;
  virtual class Ifc #(type T = int);
  endclass
  class Impl extends Ifc#(logic);
  endclass
endmodule
