(* keep *) module leaf (input a, output b); assign b = a; endmodule
module top (input x, output y); leaf u (.a(x), .b(y)); endmodule
