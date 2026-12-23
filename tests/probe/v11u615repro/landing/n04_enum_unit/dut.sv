typedef enum logic [1:0] { A, B } d_t;
module child #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module top (input d_t i, output d_t o); child c (.i(i), .o(o)); endmodule
