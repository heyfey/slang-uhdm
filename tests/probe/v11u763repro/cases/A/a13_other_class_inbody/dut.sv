package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
  endclass
  class user;
    function int put(leaf::size_t n);
      return n;
    endfunction
  endclass
endpackage
module top;
  p::user u;
  initial u = new;
endmodule
