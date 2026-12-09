package q;
class pol;
  typedef int rs_t;
endclass
endpackage
package p;
import q::*;
class rec;
  pol::rs_t m;
endclass
endpackage
