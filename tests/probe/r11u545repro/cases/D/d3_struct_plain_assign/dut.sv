module top (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } s_t;
  localparam s_t D = '0;
  s_t v;
  always_comb begin
    v = D;
    v.a = 1'b1;
  end
  assign o = v;
endmodule
