module t(input logic [4:0] v, output logic [4:0] o);
  typedef struct { logic [3:0] a; logic b; } u_t;
  typedef u_t v_t;
  wire v_t w;
  assign w.a = v[3:0];
  assign w.b = v[4];
  assign o = {w.b, w.a};
endmodule
