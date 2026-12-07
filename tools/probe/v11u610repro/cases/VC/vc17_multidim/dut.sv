interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2][2]); endmodule
module recv(itf.mp p[2][2]); inner ui (.p(p)); endmodule
module top; itf arr[2][2](); recv u (.p(arr)); endmodule
