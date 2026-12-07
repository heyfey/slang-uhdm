interface itf; logic [7:0] a; logic [7:0] b; modport mi(input a, output b); modport mo(output a, input b); endinterface
module inner(itf.mo p[2]); endmodule
module recv(itf.mo p[2]); inner ui (.p(p)); endmodule
module top; itf arr[2](); recv u (.p(arr)); endmodule
