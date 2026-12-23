package p;
  class root;
    typedef int unsigned size_t;
    typedef logic [3:0] nib_t;
  endclass
  class mid extends root;
  endclass
  class comp extends mid;
    function size_t size();
      return 0;
    endfunction
  endclass
endpackage
module top;
  p::comp h;
  initial h = new;
endmodule
