typedef logic [5:0] q_t;
module child #(parameter type T = q_t) (input T i, output T o);
  assign o = i;
endmodule
module top (input logic [5:0] i, output logic [5:0] o);
  child #(.T(logic [5:0])) c (.i(i), .o(o));
endmodule
