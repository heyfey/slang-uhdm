package p;
  class base;
    typedef int unsigned size_t;
  endclass
  class leaf extends base;
  endclass
  class user;
    extern function int put(leaf::size_t n);
  endclass
  function int user::put(leaf::size_t n);
    return n;
  endfunction
endpackage
module top;
  p::user u;
  initial u = new;
endmodule
