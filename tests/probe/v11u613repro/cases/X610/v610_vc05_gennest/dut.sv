interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp p[2]); for (genvar i = 0; i < 2; i++) begin : g if (i == 1) begin : h inner ui (.p(p)); end end endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
