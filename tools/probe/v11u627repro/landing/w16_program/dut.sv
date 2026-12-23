typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
program pg #(parameter type T = d_t);
  T [3:0] x;
  initial x = '0;
endprogram
module top;
  pg u ();
endmodule
