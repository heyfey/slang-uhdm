package p;
class holder;
  class pol;
    typedef int rs_t;
  endclass
endclass
class rec;
  typedef holder::pol hp_t;
  hp_t::rs_t m;
endclass
endpackage
