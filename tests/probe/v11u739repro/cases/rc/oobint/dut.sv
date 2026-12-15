package pk;
  typedef int i_t;
  class user_c;
    extern function i_t get();
  endclass
  function i_t user_c::get();
    get = 1;
    get = get + 2;
  endfunction
endpackage
module top;
endmodule
