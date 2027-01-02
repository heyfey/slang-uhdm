module top(input a, output b);
  wire wn;
  assign #(wn) b = a;
endmodule
