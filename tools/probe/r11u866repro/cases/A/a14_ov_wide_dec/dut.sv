// abstains (override): a wide decimal literal (golden INT of its width)
module top(input logic a);
  foo #(.W(80'd5)) u1(.x(a));
endmodule
