interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module mid(itf.mp q[2]); inner ui (.p(q)); endmodule
module recv(itf.mp p[2]); mid um (.q(p)); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
