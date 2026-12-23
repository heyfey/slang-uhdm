package pk;
  typedef enum bit [1:0] {EA, EB} v_t;
  class user_c;
    function void f();
      v_t a;
      a = EA;
    endfunction
  endclass
endpackage
module top;
endmodule
