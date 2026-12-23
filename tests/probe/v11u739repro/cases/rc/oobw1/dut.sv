package pk;
  typedef logic [11:0] r_t;
  class user_c;
    extern function r_t get();
  endclass
  function r_t user_c::get();
    get = 0;
  endfunction
endpackage
module top;
endmodule
