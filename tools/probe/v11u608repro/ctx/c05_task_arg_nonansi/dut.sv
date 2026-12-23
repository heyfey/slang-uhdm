module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  logic [15:0] r;
  task automatic t;
    input a_t [1:0] v;
    output logic [15:0] q;
    q = v;
  endtask
  always_comb t(16'h1234, r);
  assign o = r;
endmodule
