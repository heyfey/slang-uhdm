module top (output logic [31:0] q);
  localparam real P = 3.0;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  s_t s;
  assign s.a = P;
  assign s.b = 0;
  assign q = s;
endmodule
