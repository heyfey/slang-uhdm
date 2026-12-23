// r11u530 grid IM: a flat pattern parameter as a port actual
package pkg;
  typedef struct packed { logic [1:0] ph; logic [3:0] en; } out_t;
  parameter out_t H = '{ ph: 2'd0, en: 4'h6 };
endpackage
module foo import pkg::*; (input out_t D);
endmodule
module top();
  import pkg::*;
  foo f(.D(H));
endmodule
