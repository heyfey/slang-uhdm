interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp p[2]); inner ui (.p(p)); endmodule
module top; itf arr[2](); itf brr[2](); recv u1 (.p(arr)); recv u2 (.p(brr)); endmodule
