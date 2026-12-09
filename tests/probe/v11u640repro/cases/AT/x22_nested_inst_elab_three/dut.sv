(* keep *) module leaf (input a, output b); assign b = a; endmodule
module mid (input a, output b); leaf u (.a(a), .b(b)); endmodule
module top (input a, output b, c); mid m1 (.a(a), .b(b)); mid m2 (.a(a), .b(c)); endmodule
