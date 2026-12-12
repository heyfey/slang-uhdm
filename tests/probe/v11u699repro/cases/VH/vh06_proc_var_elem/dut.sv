module top (input logic [3:0] d, input logic s, output logic q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
  t_t v;
  always_comb begin
    v = '{default: '0};
    v.m[0].y = s;
  end
  assign q = v.m[0].y;
endmodule
