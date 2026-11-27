// r11u550 E/e03: control, a typedef enum member read by a cont_assign.
module top(output logic [31:0] o1);
  typedef enum {a=10, b} t_e;
  t_e g;
  assign o1 = b;
endmodule
