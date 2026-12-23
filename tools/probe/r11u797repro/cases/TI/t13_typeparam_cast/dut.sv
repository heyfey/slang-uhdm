// pass 797: a struct localparam typed by a type parameter, two instances whose member `y` is another declaration
typedef struct packed { logic [7:0] x; logic [7:0] y; } a_t;
typedef struct packed { logic [3:0] w; logic [7:0] y; } b_t;
module child #(parameter type T = a_t) (output logic [7:0] b_o);
  localparam T I = '{default: 1};
  assign b_o = I.y;
endmodule
module dut (output logic [7:0] a, b);
  child #(.T(a_t)) u0 (.b_o(a));
  child #(.T(b_t)) u1 (.b_o(b));
endmodule
