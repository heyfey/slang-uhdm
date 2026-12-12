package p;
  typedef struct {
    logic a;
    struct { logic [2:0] c; struct { logic [3:0] x; logic y; } m[2]; } r;
  } t_t;
  localparam t_t K = '{a: 1'b0, r: '{c: 3'd1, m: '{'{x: 4'd1, y: 1'b0}, '{x: 4'd2, y: 1'b1}}}};
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  assign q = d ^ p::K.r.m[1].x;
endmodule
