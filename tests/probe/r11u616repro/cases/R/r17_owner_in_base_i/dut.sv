package p;
class base;
  class pol;
    typedef int rs_t;
  endclass
endclass
class rec extends base;
  pol::rs_t m;
endclass
endpackage
