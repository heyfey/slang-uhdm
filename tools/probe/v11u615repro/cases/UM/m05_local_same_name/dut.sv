typedef logic [5:0] q_t;
module child #(parameter type T = q_t) (input T i, output T o);
  typedef logic [2:0] q_t;
  assign o = i;
endmodule
module top (input logic [5:0] i, output logic [5:0] o);
  child c (.i(i), .o(o));
endmodule
