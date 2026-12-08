module child #(parameter int W = 4) (output logic [W-1:0] o);
  typedef struct packed { logic [W-1:0] a; } s_t;
  parameter s_t p = 7/0;
  assign o = p;
endmodule
module top(output logic [3:0] o1, output logic [7:0] o2);
  child #(4) u1(.o(o1));
  child #(8) u2(.o(o2));
endmodule
