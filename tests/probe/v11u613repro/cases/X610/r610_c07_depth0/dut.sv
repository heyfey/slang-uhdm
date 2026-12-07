interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module top; itf arr[2](); inner ui (.p(arr)); endmodule
