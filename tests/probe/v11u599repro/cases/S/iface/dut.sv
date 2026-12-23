interface class IC;
  pure virtual function void p();
endclass
class B;
  int r;
  function new(int a = 0); r = a; endfunction
endclass
class D extends B implements IC;
  int x, y;
  function new();
    super.new(2);
    x = 1;
  endfunction
  virtual function void p(); endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
