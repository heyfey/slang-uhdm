module ip #(parameter int A = 5, parameter int B = 6) (output logic [63:0] o);
  typedef struct packed { int a; int b; } s_t;
  localparam s_t S = '{a: A, b: B};
  assign o = S;
endmodule
module top (output logic [63:0] o);
  ip u_ip (.o);
endmodule
