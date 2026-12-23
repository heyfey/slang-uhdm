module u (input logic i, output logic o);
  import pk::*;
  s_t arr;
  assign arr = {i, i};
  assign o = arr.a;
endmodule
