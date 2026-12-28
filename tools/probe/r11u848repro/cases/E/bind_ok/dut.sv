// task 848 grid E: the same export without an error of slang (the bind port path resolves)
module chk(input logic a);
endmodule
module top(input logic i, output logic o);
  wire \9num ;
  assign \9num = i;
  assign o = \9num ;
endmodule
bind top chk c (.a(top.i));
