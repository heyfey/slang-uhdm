package q;
class other;
endclass
endpackage
package p;
import q::*;
class pol;
  typedef int rs_t;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
