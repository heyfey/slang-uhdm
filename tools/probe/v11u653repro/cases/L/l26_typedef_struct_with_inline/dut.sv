module top(output logic [7:0] o);
  typedef union packed { enum logic [7:0] {Y0 = 8'hA0, Y1} e; logic [7:0] r; } u_t;
  u_t uv;
  assign uv.r = 8'h0;
  assign o = uv.r;
endmodule
