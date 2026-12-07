package pk; typedef struct packed { logic [3:0] a; } d_t; endpackage
import pk::d_t;
module child #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module top (input d_t i, output d_t o); child c (.i(i), .o(o)); endmodule
