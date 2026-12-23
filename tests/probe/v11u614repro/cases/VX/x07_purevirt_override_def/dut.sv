typedef int i_t;
virtual class B;
  pure virtual function void g(i_t k = 1);
endclass
class D extends B;
  virtual function void g(i_t k = 1); endfunction
endclass
