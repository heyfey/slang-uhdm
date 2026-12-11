module ch #(parameter K = 1)(input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef s_t a_t;
  wire a_t n = i;
  assign o = n;
endmodule
module top(input logic [3:0] i, output logic [3:0] o0, output logic [3:0] o1);
  ch c0(.i(i), .o(o0));
  ch #(.K(2)) c1(.i(i), .o(o1));
endmodule
