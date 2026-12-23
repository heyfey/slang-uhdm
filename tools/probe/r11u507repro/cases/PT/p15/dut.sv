package p;
  localparam int a = 128;
  localparam logic [7:0] b = a + 1;
  typedef enum bit [b-1:0] {
    e0, e1, e2
  } e_t;
endpackage
module top; endmodule
