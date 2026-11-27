// r11u550 E/e02: ranged members of an anonymous enum (AnonEnumRanged).
module top(output logic [31:0] s0, output logic [31:0] t12);
  enum {start=10, step[3]} e;
  enum {first=10, stop[11:13]} f;
  assign s0 = step0;
  assign t12 = stop12;
endmodule
