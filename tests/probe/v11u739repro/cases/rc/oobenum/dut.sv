package pk;
  typedef enum logic [1:0] {EA, EB} e_t;
  class user_c;
    extern function e_t get();
  endclass
  function e_t user_c::get();
    get = EA;
    get = (get == EA) ? EB : EA;
  endfunction
endpackage
module top;
endmodule
