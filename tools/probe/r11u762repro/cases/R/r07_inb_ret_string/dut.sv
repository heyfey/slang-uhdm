package p;
  class c;
    typedef string size_t;
  endclass
  class d extends c;
    function size_t size(); return ""; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
