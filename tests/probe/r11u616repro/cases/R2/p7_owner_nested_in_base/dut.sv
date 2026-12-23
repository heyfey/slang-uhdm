package q;
class base;
  class pol;
    typedef int rs_t;
  endclass
endclass
endpackage
package p;
import q::*;
class rec extends base;
  pol::rs_t m;
endclass
endpackage
