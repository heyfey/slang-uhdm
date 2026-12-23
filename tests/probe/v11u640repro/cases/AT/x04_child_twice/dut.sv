(* keep *) module leaf (input a, output b); assign b = a; endmodule
module top (input a, output b, c); leaf u1 (.a(a), .b(b)); leaf u2 (.a(a), .b(c)); endmodule
