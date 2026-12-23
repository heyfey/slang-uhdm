package pk;
  typedef bit [7:0] b8_t;
  class user_c;
    rand b8_t a;
    rand b8_t b;
    constraint c1 { a < b; b < 8'd100; }
  endclass
endpackage
module top;
endmodule
