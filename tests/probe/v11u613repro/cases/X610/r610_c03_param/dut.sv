interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner #(parameter int N = 2) (itf.mp p[N]); endmodule
module recv #(parameter int N = 2) (itf.mp p[N]); inner #(N) ui (.p(p)); endmodule
module top; itf arr[2](); recv #(2) u (.p(arr)); endmodule
