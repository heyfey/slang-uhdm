module top(input a, input b, output y, output z);
  assign y = a & (* mark = "op" *) b;
  reg q;
  assign z = q;
endmodule
