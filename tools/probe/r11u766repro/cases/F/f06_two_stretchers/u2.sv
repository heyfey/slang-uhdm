module ub (input logic i, output logic o);
  import pk::*;
  s_t arr [2][3];
  assign arr[0][0] = {i, i};
  assign arr[1][0] = {i, ~i};
  assign o = arr[0][0].a ^ arr[1][0].b;
endmodule
