module top(input a, output b);
  parameter real RP = 1.5;
  reg r;
  initial r = #(RP) a;
endmodule
