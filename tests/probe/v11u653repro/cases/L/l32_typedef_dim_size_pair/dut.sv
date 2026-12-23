module top(output logic [7:0] o);
  typedef enum logic [3:0] {SZ0 = 4'h2, SZ1 = 4'h4} s_t;
  s_t sv;
  logic [SZ1-1:0] arr;
  assign sv = SZ0;
  assign arr = '1;
  assign o = {4'b0, arr};
endmodule
