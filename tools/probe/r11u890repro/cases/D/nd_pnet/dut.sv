module top(input a, output b);
  wire wn;
  wire #(wn) w = a;
  assign b = w;
endmodule
