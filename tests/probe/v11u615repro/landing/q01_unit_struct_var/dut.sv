typedef struct packed { logic [3:0] a; } C;
module child #(parameter type T = C) (); T h; endmodule
module top; child c (); endmodule
