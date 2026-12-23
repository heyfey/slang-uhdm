module top(input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef s_t a_t;
  if (1) begin : g
    typedef a_t b_t;
    b_t n;
    assign n = i;
    assign o = n;
  end
endmodule
