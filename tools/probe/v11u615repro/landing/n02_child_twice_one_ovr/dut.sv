typedef struct packed { logic [3:0] a; } d_t;
typedef struct packed { logic [7:0] b; } e_t;
module child #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module top (input d_t i, output d_t o, input e_t j, output e_t p); child c (.i(i), .o(o)); child #(.T(e_t)) d (.i(j), .o(p)); endmodule
