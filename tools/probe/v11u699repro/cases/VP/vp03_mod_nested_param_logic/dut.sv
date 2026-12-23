module top (input logic [3:0] d, output logic [3:0] q, output logic [3:0] r);
  typedef struct {
    logic p;
    struct {
      logic [2:0] c;
      logic [3:0] m[2];
    } r;
  } t_t;
  localparam t_t P = '{p: 1'b0, r: '{c: 3'd1, m: '{4'd1, 4'd2}}};
  t_t v;
  assign v.r.m[0] = d;
  assign q = v.r.m[0];
  assign r = P.r.m[1];
endmodule
