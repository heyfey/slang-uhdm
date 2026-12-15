package pk;
  typedef bit [7:0] b8_t;
  class user_c;
    static b8_t s1;
    b8_t s2;
    static function b8_t g(b8_t q);
      b8_t r;
      r = q;
      return r;
    endfunction
  endclass
endpackage
module top;
endmodule
