package q;
  parameter int W = 12;
endpackage
package pk;
  typedef bit [q::W-1:0] v_t;
  class user_c;
    function void f();
      v_t a;
      a = 1;
    endfunction
  endclass
endpackage
module top;
endmodule
