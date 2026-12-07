interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(interface.mp p[2]); endmodule
module recv(interface.mp p[2]); inner ui (.p(p)); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
