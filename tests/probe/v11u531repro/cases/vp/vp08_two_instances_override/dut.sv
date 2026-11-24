module ip #(parameter logic [7:0] A = 8'h11) (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: A};
  assign o = S;
endmodule
module top (output logic [15:0] o1, output logic [15:0] o2);
  ip #(.A(8'h81)) u1 (.o(o1));
  ip u2 (.o(o2));
endmodule
