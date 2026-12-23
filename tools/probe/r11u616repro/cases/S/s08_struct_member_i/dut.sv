package p;
class pol;
  typedef int rs_t;
endclass
class rec;
  typedef struct packed { pol::rs_t a; } st_t;
  st_t m;
endclass
endpackage
