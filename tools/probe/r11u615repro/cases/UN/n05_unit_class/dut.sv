class C; int x; endclass
module child #(parameter type T = C) (); T h; endmodule
module top; child c (); endmodule
