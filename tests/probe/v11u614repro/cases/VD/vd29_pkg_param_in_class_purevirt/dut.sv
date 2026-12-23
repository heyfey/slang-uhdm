package p;
  parameter int P = 5;
  typedef int i_t;
  virtual class R;
    pure virtual function void g(i_t k = P);
  endclass
endpackage
