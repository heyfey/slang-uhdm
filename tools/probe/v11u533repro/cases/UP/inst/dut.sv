module child #(parameter P = 'h80) (output wire [39:0] o);
  localparam L = 'hFF;
  wire [39:0] q;
  assign o = P;
  assign q = L;
endmodule
module top(output wire [39:0] a, b);
  child u1(.o(a));
  child #(.P('h7)) u2(.o(b));
endmodule
