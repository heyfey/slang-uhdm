package q;
class other;
endclass
class pol;
  typedef struct packed { logic a; } rs_t;
endclass
endpackage
package p;
import q::*;
class rec;
  pol::rs_t m[$];
endclass
endpackage
