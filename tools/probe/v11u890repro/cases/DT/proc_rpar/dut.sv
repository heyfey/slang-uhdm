module top(input a, output b);
  parameter real RP = 1.5;
  reg r;
  initial begin #(RP) r = a; end
endmodule
