package pk;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } s_t;
  class user_c;
    extern function s_t get();
  endclass
  function s_t user_c::get();
    get = '0;
    get.x = get.y;
  endfunction
endpackage
module top;
endmodule
