package pk; typedef struct packed { logic [3:0] a; } d_t; endpackage
module child import pk::*; #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module top (input pk::d_t i, output pk::d_t o); child c (.i(i), .o(o)); endmodule
