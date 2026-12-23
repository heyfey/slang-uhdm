package p;
  interface class ic;
    typedef int unsigned size_t;
  endclass
  interface class ic2 extends ic;
  endclass
  class user;
    extern function void put(ic2::size_t n);
  endclass
  function void user::put(ic2::size_t n);
  endfunction
endpackage
module top;
  p::user u;
  initial u = new;
endmodule
