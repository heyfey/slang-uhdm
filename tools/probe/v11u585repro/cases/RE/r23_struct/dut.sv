module top(output wire [7:0] o); typedef struct packed { logic [3:0] a, b; } s_t; wire s_t w = 2.5; assign o = w; endmodule
