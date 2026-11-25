parameter W = 5'd31 - 5'd24;
module c; typedef struct packed { logic [W:0] a; } s_t; s_t v; endmodule
module top; c u(); endmodule
