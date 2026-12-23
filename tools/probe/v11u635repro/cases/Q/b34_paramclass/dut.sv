class C #(int W = 4);
  typedef logic [W-1:0] t;
endclass
module top(output logic [15:0] o);
  typedef struct packed { C#(4)::t [3:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
