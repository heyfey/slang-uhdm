module sub #(type T = logic) (output logic o);
  T k [1:0];
  assign o = 1'b0;
endmodule

module top(output logic o);
  typedef struct {
    logic x;
    logic z;
  } s_t;
  sub #(.T(s_t)) u(.o(o));
endmodule
