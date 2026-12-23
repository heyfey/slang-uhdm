module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  typedef a_t [1:0] arr_t;
  assign o = arr_t'(16'h1234);
endmodule
