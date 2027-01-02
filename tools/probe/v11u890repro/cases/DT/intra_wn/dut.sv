module top(input a, output b);
  wire [3:0] wn;
  reg r;
  initial r = #(wn) a;
endmodule
