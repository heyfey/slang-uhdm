package pk;
  const int value = 3;
endpackage
module top(output logic [3:0] out);
  import pk::*;
  assign out = value;
endmodule
