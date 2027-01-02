module top(input a, input b, output y, output z);
  reg q;
  assign y = a & (* mark = "op" *) b;
  assign z = q;
endmodule
