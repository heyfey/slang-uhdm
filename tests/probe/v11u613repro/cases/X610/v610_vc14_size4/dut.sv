interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[4]); endmodule
module recv(itf.mp p[4]); inner ui (.p(p)); endmodule
module top; itf arr[4](); recv u (.p(arr)); endmodule
