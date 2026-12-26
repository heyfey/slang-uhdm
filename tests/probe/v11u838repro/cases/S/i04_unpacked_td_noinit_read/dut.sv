module top(output logic o);
  typedef struct {
    logic x;
    logic z;
  } s_t;
  s_t k [1:0];
  assign o = k[0].x;
endmodule
