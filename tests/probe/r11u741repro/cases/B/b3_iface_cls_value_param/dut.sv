module top();
  interface class ic1 #(parameter int W = 4);
    pure virtual function void fn1(logic [W-1:0] a);
  endclass
endmodule
