(* keep *) module sub (input a, output b); assign b = a; endmodule
(* mark = 2 *) module top (input c, output d); sub s (.a(c), .b(d)); endmodule
