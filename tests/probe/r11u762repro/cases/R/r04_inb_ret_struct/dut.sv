package p;
  class c;
    typedef struct packed { bit a; } size_t;
  endclass
  class d extends c;
    function size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
