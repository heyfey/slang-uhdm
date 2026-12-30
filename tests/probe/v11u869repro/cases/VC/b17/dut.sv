module sub(input logic i);
endmodule
module top;
  const reg rx = 1'b1;
  sub u(.i(rx));
endmodule
