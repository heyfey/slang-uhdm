module top #(parameter P = "AB") (output [39:0] o);
  wire [39:0] w = P;
  assign o = w;
endmodule
