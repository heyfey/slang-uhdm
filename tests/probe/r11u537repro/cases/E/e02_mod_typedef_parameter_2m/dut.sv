module top(output logic o, output logic [3:0] q);
  typedef struct packed {
    logic a;
    logic [3:0] b;
  } s_t;
  parameter s_t P = '{a: 1'b1, b: 4'h5};
  assign o = P.a;
  assign q = P.b;
endmodule
