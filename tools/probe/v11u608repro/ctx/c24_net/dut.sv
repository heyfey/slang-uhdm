module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  wire a_t [1:0] w;
  assign w = 16'h1234;
  assign o = w;
endmodule
