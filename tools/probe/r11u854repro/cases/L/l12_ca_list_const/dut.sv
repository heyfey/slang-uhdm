module top(input int x, output logic z);
  typedef struct packed {logic [3:0] a, b;} s_t;
  s_t y;
  assign y = x;
  assign z = y matches '{5, .*} ? 0 : 1;
endmodule
