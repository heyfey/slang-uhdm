interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp arr[2]); endmodule
module recv(itf.mp arr[2]); inner ui (.arr(arr)); endmodule
module top; itf arr[2](); recv u (.arr(arr)); endmodule
