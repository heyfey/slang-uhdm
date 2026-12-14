module m #(parameter type T = logic [2:0]) (output logic [7:0] o);
  typedef struct packed { logic [3:0] st; T [3:0] sbe; } f_t;
  f_t f;
  assign f = '0;
  assign o = f[7:0];
endmodule
module top(output logic [7:0] o);
  m #(.T(logic [1:0])) u (.o(o));
endmodule
