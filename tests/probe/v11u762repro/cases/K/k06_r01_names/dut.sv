package p;
  class root;
    typedef int unsigned size_t;
  endclass
  class comp extends root;
    function size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::comp h; initial h = new;
endmodule
