typedef logic [7:0] w_t;
module child #(parameter type T = w_t) (input T i, output T o); assign o = i; endmodule
