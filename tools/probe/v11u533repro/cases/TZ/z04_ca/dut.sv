module top(output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter logic [7:0] A = '0;
  parameter logic [7:0] B = '1;
  s_t v;
  assign v = '{a: A, b: B};
  assign o = s_t'{a: A, b: 8'h3};
  s_t w = '{default: A};
endmodule
