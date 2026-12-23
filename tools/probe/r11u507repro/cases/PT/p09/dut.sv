package p;
  localparam int a = 128;
  localparam int b = $clog2(a);
  typedef enum bit [b-1:0] {
    e0, e1, e2
  } e_t;
endpackage
module top; endmodule
