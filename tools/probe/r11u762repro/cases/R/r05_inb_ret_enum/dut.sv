package p;
  class c;
    typedef enum { A, B } size_t;
  endclass
  class d extends c;
    function size_t size(); return A; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
