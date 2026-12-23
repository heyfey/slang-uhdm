typedef logic [5:0] q_t;
module child (input logic [5:0] i, output logic [5:0] o);
  parameter type T = q_t;
  T w;
  assign w = i;
  assign o = w;
endmodule
module top (input logic [5:0] i, output logic [5:0] o);
  child c (.i(i), .o(o));
endmodule
