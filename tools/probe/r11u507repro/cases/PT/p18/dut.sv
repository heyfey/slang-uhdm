module top;
  localparam int a = 128;
  localparam int b = ((a == 1) || (a == 0)) ? 1 : $clog2(a);
  typedef enum bit [b-1:0] {
    e0, e1, e2
  } e_t;
  e_t x;
endmodule
