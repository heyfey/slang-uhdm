typedef logic [5:0] q_t;
module child #(parameter type T = q_t) (input T i, output T o);
  assign o = i;
endmodule
module child2 #(parameter type T = q_t) (input T i, output T o);
  assign o = i;
endmodule
module top (input logic [5:0] i, output logic [5:0] o, output logic [5:0] o2);
  child c (.i(i), .o(o));
  child2 c2 (.i(i), .o(o2));
endmodule
