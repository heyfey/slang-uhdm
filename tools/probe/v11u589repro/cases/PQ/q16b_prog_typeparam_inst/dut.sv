program p #(type T = logic [3:0]) (input T a);
endprogram
module top; logic [3:0] a; p u (.a(a)); endmodule
