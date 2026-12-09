package q;
class base;
  class pol;
    typedef int rs_t;
  endclass
endclass
endpackage
package p;
class rec extends q::base;
  pol::rs_t m;
endclass
endpackage
