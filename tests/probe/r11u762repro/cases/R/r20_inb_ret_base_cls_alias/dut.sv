package p;
  class item; endclass
  class c;
    typedef item item_t;
  endclass
  class d extends c;
    item_t m;
    function item_t get(); return m; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
