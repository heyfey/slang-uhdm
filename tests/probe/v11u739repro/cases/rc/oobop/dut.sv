package pk;
  typedef logic [12-1:0] r_t;
  class user_c;
    extern function r_t get();
  endclass
  function r_t user_c::get();
    get = 12'd1;
    get = get + 12'd2;
  endfunction
endpackage
module top;
endmodule
