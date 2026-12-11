typedef struct packed { logic [3:0] size; logic b; } s_t;
module top(output logic o);
  s_t s;
  assign s = '0;
  assign o = s.size[0];
endmodule
