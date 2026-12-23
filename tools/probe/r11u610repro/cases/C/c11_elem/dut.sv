interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p); endmodule
module recv(itf.mp p[2]); inner ui (.p(p[1])); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
