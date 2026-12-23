package pk;
  typedef struct packed { bit [3:0] x; bit [3:0] y; } v_t;
  class user_c;
    function void f();
      v_t a;
      a = '0;
    endfunction
  endclass
endpackage
module top;
endmodule
