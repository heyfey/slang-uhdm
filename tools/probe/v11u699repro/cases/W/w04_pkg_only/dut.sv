package p;
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } t_t;
  localparam t_t K = '{m: '{'{x: 4'h3, y: 1'b1}, '{x: 4'h4, y: 1'b0}}, b: 1'b0};
endpackage
module top (input logic [3:0] d, output logic [3:0] q0);
  assign q0 = d ^ p::K.m[1].x;
endmodule
