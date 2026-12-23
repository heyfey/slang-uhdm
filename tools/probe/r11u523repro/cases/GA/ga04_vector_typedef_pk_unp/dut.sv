module top(input logic [3:0] v, output logic [15:0] o);
  typedef logic [3:0] w_t;
  w_t [1:0] a [2];
  assign a[0] = {v, ~v};
  assign a[1] = {~v, v};
  assign o = {a[1], a[0]};
endmodule
