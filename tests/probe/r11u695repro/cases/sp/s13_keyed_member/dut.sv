module top(output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  typedef struct packed { ctrl_t x; logic y; } outer_t;
  localparam ctrl_t D = '0;
  outer_t q;
  always_comb begin
    q = '{x: D, y: 1'b0};
  end
  assign o = q.x;
endmodule
