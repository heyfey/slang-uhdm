typedef struct packed { logic [31:0] w; } d_t;
module top #(parameter type T = d_t) (output logic o);
  T [1:0] x;
  assign x = '1;
endmodule
