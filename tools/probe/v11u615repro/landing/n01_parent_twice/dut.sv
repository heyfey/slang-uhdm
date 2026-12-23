typedef struct packed { logic [3:0] a; } d_t;
module child #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module mid (input d_t i, output d_t o); child c (.i(i), .o(o)); endmodule
module top (input d_t i, output d_t o, output d_t p); mid a (.i(i), .o(o)); mid b (.i(i), .o(p)); endmodule
