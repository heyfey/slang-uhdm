interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[1:0]); endmodule
module recv(itf.mp p[1:0]); inner ui (.p(p)); endmodule
module top; itf arr[1:0](); recv u (.p(arr)); endmodule
