package pk;
  typedef bit [31:0] v_t;
endpackage
module top;
  pk::v_t a;
  pk::v_t b;
  assign a = 1;
  assign b = a;
endmodule
