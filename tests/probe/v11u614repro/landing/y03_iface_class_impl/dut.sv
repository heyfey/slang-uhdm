interface class I;
  pure virtual function void g(int a = 3);
endclass
class R implements I;
  virtual function void g(int a = 3); endfunction
endclass
