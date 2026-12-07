interface itf #(parameter int W = 8); logic [W-1:0] a; modport mp(input a); endinterface
module inner(itf.mp p[2]); endmodule
module recv(itf.mp p[2]); inner ui (.p(p)); endmodule
module top; itf #(.W(4)) arr[2](); recv u (.p(arr)); endmodule
