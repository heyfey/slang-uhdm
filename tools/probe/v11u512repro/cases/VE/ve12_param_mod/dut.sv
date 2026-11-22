module m #(parameter int W = 3)();
  typedef enum logic [W-1:0] {G[4]} g_t;
  g_t v = G3;
endmodule
module top();
  m #(.W(4)) a();
  m b();
endmodule
