// abstains (override): a wide hex literal (golden HEX of its digits)
module top(input logic a);
  foo #(.W(65'h1_0000_0000_0000_0001)) u1(.x(a));
endmodule
