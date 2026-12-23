package p; typedef logic [7:0] d_t; endpackage
typedef struct packed { logic [3:0] a; } d_t;
module child #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module top (input d_t i, output p::d_t o); child #(.T(p::d_t)) c (.i({4'b0, i}), .o(o)); endmodule
