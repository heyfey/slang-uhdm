package pk;
  typedef logic [19:0] w20_t;
  class user_c;
    function void f(w20_t a = 3, w20_t b = 20'h5);
      a = b;
    endfunction
  endclass
endpackage
module top;
endmodule
