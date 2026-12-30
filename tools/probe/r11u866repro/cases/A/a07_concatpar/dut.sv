// abstains: a parameter operand of a concatenation (golden's constant has
// no parent)
module top(input logic a);
  parameter P = 2;
  foo u1(.x({P, a}));
endmodule
