package pk;
  localparam int W = 12;
  typedef bit [W-1:0] v_t;
  class user_c;
    function void f();
      v_t a;
      a = 1;
    endfunction
  endclass
endpackage
module top;
endmodule
