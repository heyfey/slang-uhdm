class b;
  extern virtual function int f(int a);
endclass
class d extends b;
  virtual function int f(int a);
    return a;
  endfunction
endclass
