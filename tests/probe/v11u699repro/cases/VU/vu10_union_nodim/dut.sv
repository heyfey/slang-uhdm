module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct {
    union { logic [3:0] w; logic [1:0] n; } un;
    logic b;
  } t_t;
  t_t v;
  assign v.un.w = d;
  assign q = v.un.w;
endmodule
