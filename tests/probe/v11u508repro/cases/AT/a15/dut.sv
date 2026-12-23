module top #(parameter int a = 4, parameter type T = logic [a:0]) ();
  localparam int b = a + 3;
  typedef enum T { e0, e1 } e_t;
  typedef enum logic [b-1:0] { f0, f1 } f_t;
  e_t x; f_t y;
endmodule
