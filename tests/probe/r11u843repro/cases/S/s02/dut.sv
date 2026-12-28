module top(output [40:1] o);
  reg [40:1] r = "SYNC";
  assign o = r;
endmodule
