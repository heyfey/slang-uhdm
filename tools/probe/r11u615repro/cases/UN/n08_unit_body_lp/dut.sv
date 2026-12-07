typedef logic [7:0] w_t;
module child (input logic [7:0] i, output logic [7:0] o); localparam type T = w_t; T x; assign x = i; assign o = x; endmodule
module top (input w_t i, output w_t o); child c (.i(i), .o(o)); endmodule
