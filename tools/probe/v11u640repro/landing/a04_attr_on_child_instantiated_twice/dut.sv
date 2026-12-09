(* keep *) module sub (input a, output b); assign b = a; endmodule
module top (input c, output d, output e); sub s0 (.a(c), .b(d)); sub s1 (.a(c), .b(e)); endmodule
