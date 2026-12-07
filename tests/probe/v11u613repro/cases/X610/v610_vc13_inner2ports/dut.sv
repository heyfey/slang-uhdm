interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp x[2], itf.mp y[2]); endmodule
module recv(itf.mp p[2]); inner ui (.x(p), .y(p)); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
