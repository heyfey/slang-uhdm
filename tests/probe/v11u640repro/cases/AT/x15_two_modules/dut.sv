(* k1 *) module m1 (input a, output b); assign b = a; endmodule
(* k2 *) module top (input a, output b); m1 u (.a(a), .b(b)); endmodule
