// § taggedConstValue511 § patternCaseItems511
module top;
  typedef union tagged { bit [3:0] a; bit [7:0] b; void n; } u;
  u x; int y;
  initial case (x) matches
    tagged a 4'd3 : y = 1;
    tagged b 8'd7 : y = 2;
    tagged n : y = 3;
  endcase
endmodule
