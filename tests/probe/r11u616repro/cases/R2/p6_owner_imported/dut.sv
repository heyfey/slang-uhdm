package q;
class pol;
  typedef int rs_t;
endclass
endpackage
package p;
import q::*;
class other;
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
