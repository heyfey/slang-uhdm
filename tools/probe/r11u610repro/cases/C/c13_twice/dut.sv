interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp p[2]); inner ui1 (.p(p)); inner ui2 (.p(p)); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
