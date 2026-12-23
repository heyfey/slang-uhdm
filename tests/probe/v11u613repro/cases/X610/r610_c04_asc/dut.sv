interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[0:1]); endmodule
module recv(itf.mp p[0:1]); inner ui (.p(p)); endmodule
module top; itf arr[0:1](); recv u (.p(arr)); endmodule
