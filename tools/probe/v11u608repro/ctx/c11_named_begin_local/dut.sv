module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  logic [15:0] r;
  initial begin : blk
    a_t [1:0] l;
    l = 16'h1234;
    r = l;
  end
  assign o = r;
endmodule
