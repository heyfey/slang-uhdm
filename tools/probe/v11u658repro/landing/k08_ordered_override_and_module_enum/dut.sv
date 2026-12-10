module ch #(parameter int W = 1, parameter int V = 2)(output logic [W+V:0] o);
  assign o = '0;
endmodule
module top(output logic [6:0] a);
  typedef enum { M0, M1, M2 } m_t;
  ch #(M2+1, M1+1) u (.o(a));
endmodule
