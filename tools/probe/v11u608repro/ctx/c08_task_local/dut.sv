module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  logic [15:0] r;
  task automatic t(output logic [15:0] q);
    a_t [1:0] l;
    l = 16'h1234;
    q = l;
  endtask
  always_comb t(r);
  assign o = r;
endmodule
