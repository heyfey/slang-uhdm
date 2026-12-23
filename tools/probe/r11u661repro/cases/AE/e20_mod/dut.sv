module top(input logic c, output logic o);
  enum logic {A, B} s;
  assign s = c ? A : B;
  assign o = s;
endmodule
