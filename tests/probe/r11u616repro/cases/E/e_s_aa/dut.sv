package p;
class other;
endclass
class pol;
  typedef struct packed { logic a; } rs_t;
endclass
class rec;
  pol::rs_t m[other][int];
endclass
endpackage
