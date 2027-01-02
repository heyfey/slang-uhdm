module top;
  I u();
  assign u.x = 1'b1;
endmodule
interface I();
  logic x;
endinterface
