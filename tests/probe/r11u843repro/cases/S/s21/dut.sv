module top(output [39:0] o);
  wire [39:0] a;
  assign a[39:8] = "AB";
  assign a[7:0] = 8'h0;
  assign o = a;
endmodule
