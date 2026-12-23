package p;
  class c;
    typedef bit [1:0] size_t;
  endclass
  class d extends c;
    function size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
