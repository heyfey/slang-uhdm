module top(input a, input b, output y, output z);
  reg q;
  assign z = q;
  assign y = a & (* mark = "op" *) b;
endmodule
