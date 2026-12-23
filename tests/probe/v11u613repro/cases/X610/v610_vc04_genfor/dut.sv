interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp p[2]); for (genvar i = 0; i < 1; i++) begin : g inner ui (.p(p)); end endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
