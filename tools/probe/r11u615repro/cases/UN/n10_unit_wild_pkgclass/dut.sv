package pk; class C; int x; endclass endpackage
import pk::*;
module child #(parameter type T = C) (); T h; endmodule
module top; child c (); endmodule
