module ua (input logic i, output logic o);
  import pk::*;
  s_t arr [2];
  assign arr[0] = {i, i};
  assign arr[1] = {i, ~i};
  assign o = arr[0].a ^ arr[1].b;
endmodule
