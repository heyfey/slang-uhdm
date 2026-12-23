interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp p[2]); if (1) begin : g itf p[2](); inner ui (.p(p)); end endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
