// A port of an unknown module read from a localparam wider than the string
// parameter it copies (Unisim's `localparam [152:1] SIM_DEVICE_REG =
// SIM_DEVICE;`): golden's constant has the string's own width (24), the
// implementer's stub wrote the localparam's (40); the verified stub abstains.
module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
