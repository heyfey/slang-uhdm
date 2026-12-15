package p;
  class phase;
    typedef bit edges_t[phase][phase];
    typedef int by_name_t[string];
    typedef int by_phase_t[phase];
    typedef phase list_t[$];
    extern function void walk();
    extern function int count(phase ph);
    function void inbody();
      edges_t e;
      by_phase_t b;
      list_t l;
    endfunction
  endclass
  function void phase::walk();
    edges_t e;
    by_phase_t b;
    by_name_t n;
    list_t l;
    phase::edges_t f;
    int k;
    k = 0;
  endfunction
  function int phase::count(phase ph);
    by_phase_t seen;
    return 0;
  endfunction
  class hopper;
    extern function void run();
    function void here();
      phase::edges_t e;
      phase::list_t l;
    endfunction
  endclass
  function void hopper::run();
    phase::edges_t e;
    phase::by_phase_t b;
    phase::list_t l;
  endfunction
endpackage
module top;
  import p::*;
endmodule
