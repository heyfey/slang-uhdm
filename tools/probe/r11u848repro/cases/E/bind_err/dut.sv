// task 848 grid E: an export that slang lets go on with an error (an unresolved path in a bind's port connection)
module chk(input logic a);
endmodule
module top(input logic i, output logic o);
  wire \9num ;
  assign \9num = i;
  assign o = \9num ;
endmodule
bind top chk c (.a(top.nosuch.x));
