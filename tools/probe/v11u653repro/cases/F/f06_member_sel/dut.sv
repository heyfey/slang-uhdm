module top(output logic [7:0] o);
  typedef enum logic [1:0] {RED, GRN = 2'd2, BLU} col_t;
  struct packed { col_t c; logic [5:0] r; } st;
  assign st.c = GRN;
  assign st.r = 6'd1;
  assign o = st;
endmodule
