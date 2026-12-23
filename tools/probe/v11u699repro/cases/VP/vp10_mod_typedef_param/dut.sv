module top (input logic [3:0] d, output logic [3:0] q);
  typedef struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } t_t;
  localparam t_t P = '{slot: '{'{a: 4'h1, c: 1'b0}, '{a: 4'h2, c: 1'b1}}, v: 1'b1};
  assign q = d ^ P.slot[1].a;
endmodule
