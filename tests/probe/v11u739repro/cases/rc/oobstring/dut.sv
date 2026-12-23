package pk;
  typedef string str_t;
  class user_c;
    extern function str_t get();
  endclass
  function str_t user_c::get();
    get = "a";
    get = {get, "b"};
  endfunction
endpackage
module top;
endmodule
