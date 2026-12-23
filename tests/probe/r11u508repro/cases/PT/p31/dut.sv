package p;
  localparam int a = 128;
  localparam logic [7:0] b = a + 1;
  localparam int unsigned c = a + 2;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
  typedef enum bit [c-1:0] { f0, f1 } f_t;
endpackage
module top; endmodule
