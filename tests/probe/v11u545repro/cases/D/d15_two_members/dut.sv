module top (output logic [8:0] o);
  typedef struct packed { logic a; logic [7:0] b; } s_t;
  localparam logic A = 1'b1;
  localparam logic [7:0] B = 8'hF0;
  s_t v;
  always_comb v = '{a: A, b: B};
  assign o = v;
endmodule
