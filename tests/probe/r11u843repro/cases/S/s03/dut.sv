module top #(parameter P = "SYNC") (output [40:1] o);
  reg [40:1] r = P;
  assign o = r;
endmodule
