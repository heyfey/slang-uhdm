interface itf; logic [7:0] a; modport mp(input a); endinterface
module inner(itf.mp z[2]); endmodule
module recv(itf.mp bus_q[2]); inner ui (.z(bus_q)); endmodule
module top; itf arr[2](); recv u (.bus_q(arr)); endmodule
