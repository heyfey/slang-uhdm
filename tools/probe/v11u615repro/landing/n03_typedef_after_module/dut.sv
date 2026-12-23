module child #(parameter type T = logic) (input T i, output T o); assign o = i; endmodule
module top (input d_t i, output d_t o); child #(.T(d_t)) c (.i(i), .o(o)); endmodule
typedef struct packed { logic [3:0] a; } d_t;
