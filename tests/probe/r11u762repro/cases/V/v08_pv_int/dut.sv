package p;
  virtual class c;
    typedef int size_t;
    pure virtual function size_t size();
    function new(); endfunction
  endclass
  class d extends c;
    size_t size_t_v;
    function new(); super.new(); endfunction
    virtual function size_t size(); int size_t_v; return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
