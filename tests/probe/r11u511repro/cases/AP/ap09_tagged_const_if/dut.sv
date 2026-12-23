// § taggedConstValue511
module top;
  typedef union tagged { bit [3:0] a; void n; } u;
  u x; int y;
  initial if (x matches tagged a 4'd3) y = 1;
endmodule
