package p;
class other;
endclass
class pol;
  typedef other rs_t;
endclass
class rec;
  pol::rs_t m[string];
endclass
endpackage
