module top (input logic [3:0] d, input logic s, output logic q);
  typedef struct {
    struct { logic [3:0] x; logic y; } m;
    logic b;
  } t_t;
  t_t arr[2];
  always_comb begin
    arr[1] = '{default: '0};
    arr[1].m.y = s;
  end
  assign q = arr[1].m.y;
endmodule
