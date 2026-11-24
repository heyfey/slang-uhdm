module top #(parameter logic [7:0] A = '0, parameter logic [7:0] B = '0) (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: B};
  assign o = S;
endmodule
