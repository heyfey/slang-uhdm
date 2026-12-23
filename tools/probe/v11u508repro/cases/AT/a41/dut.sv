package p;
  localparam int a = 4;
  localparam int unsigned b = a << 1;
  typedef enum int unsigned { e0 = b, e1 } e_t;
  typedef enum logic [b:1] { f0, f1 } f_t;
endpackage
module top; endmodule
