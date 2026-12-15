package pk;
  typedef int unsigned cnt_t;
  typedef logic [7:0] b8_t;
  class user_c;
    function void f();
      b8_t s;
      for (b8_t i = 0; i < 4; i++) s = i;
    endfunction
  endclass
endpackage
module top;
endmodule
