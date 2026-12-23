typedef enum logic [1:0] {A, B} e_t;
module child #(parameter type T = e_t) (input T i, output T o); assign o = i; endmodule
module top (input e_t i, output e_t o); child c (.i(i), .o(o)); endmodule
