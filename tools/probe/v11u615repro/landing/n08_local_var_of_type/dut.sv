typedef struct packed { logic [3:0] a; } d_t;
module child #(parameter type T = d_t) (input T i, output T o); T r; assign r = i; assign o = r; endmodule
module top (input d_t i, output d_t o); d_t w; child c (.i(i), .o(w)); assign o = w; endmodule
