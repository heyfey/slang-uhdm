interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp q[2], itf.mp p[2]); inner ui (.p(p)); endmodule
module top; itf arr[2](); itf brr[2](); recv u (.q(brr), .p(arr)); endmodule
