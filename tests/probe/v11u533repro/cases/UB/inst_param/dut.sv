module child #(parameter W = 8) (output wire [W-1:0] o, output wire [W-1:0] p);
  assign o = 'b1z;
  wire [W-1:0] n = 'b1x;
  assign p = 'b10z;
endmodule
module top();
  wire [7:0] a, b; wire [64:0] c, d;
  child #(8) u1(.o(a), .p(b));
  child #(65) u2(.o(c), .p(d));
endmodule
