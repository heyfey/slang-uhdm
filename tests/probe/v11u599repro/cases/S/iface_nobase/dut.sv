interface class IC;
  pure virtual function void p();
endclass
class D implements IC;
  int x, y;
  function new();
    x = 1;
    y = 2;
  endfunction
  virtual function void p(); endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
