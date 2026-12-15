package pk;
  typedef logic [11:0] r_t;
  class user_c #(int N = 1);
    extern function r_t get();
  endclass
  function r_t user_c::get();
    get = N;
    get = get + 12'd2;
  endfunction
endpackage
module top;
  pk::user_c #(4) h;
  initial begin h = new; void'(h.get()); end
endmodule
