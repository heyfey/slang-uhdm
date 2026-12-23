module top();
  interface class ic1 #(type T = logic);
    pure virtual function void fn1(T a);
  endclass
  interface class ic2 #(type T = logic);
    pure virtual function void fn2(T a);
  endclass
endmodule
