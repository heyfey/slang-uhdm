package p;
  localparam int a = 128;
  localparam int b = a + 1;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
  typedef enum bit [b-1:0] { f0, f1 } f_t;
endpackage
module top; endmodule
