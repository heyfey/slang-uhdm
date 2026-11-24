module ip #(parameter int A = 5) (output logic [63:0] o);
  typedef struct packed { int a; int b; } s_t;
  localparam s_t S = '{a: A, b: 3};
  assign o = S;
endmodule
module top (output logic [63:0] o);
  ip #(.A(9)) u (.o);
endmodule
