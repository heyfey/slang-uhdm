typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic [7:0] o);
  typedef T [3:0] arr_t;
  arr_t x;
  assign x = '0;
  assign o = x[0].a;
endmodule
