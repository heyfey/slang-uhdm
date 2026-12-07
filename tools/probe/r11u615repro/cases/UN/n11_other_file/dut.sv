// compile with other.sv FIRST (two files, one unit each): the typedef is
// in other.sv's data-type map, not this file's
module child #(parameter type T = w_t) (input T i, output T o); assign o = i; endmodule
module top (input logic [7:0] i, output logic [7:0] o); child c (.i(i), .o(o)); endmodule
