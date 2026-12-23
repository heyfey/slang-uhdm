module top();
  interface class ic1 #(type T = logic);
    pure virtual function void fn1(T a);
  endclass
  interface class ic3 #(type TYPE = logic) extends ic1#(TYPE);
  endclass
endmodule
