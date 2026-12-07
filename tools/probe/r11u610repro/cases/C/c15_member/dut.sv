interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(input logic [7:0] x); endmodule
module recv(itf.mp p[2]); inner ui (.x(p[1].a)); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
