`timescale 100ps/10ps
module top;
  wire a, b;
  assign #5ns a = b;
  assign #(1.5ns, 2ns) b = a;
endmodule
