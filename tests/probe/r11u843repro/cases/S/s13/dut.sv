module top #(parameter P = "AB") (output [39:0] o);
  wire [39:0] a;
  assign a = P;
  assign o = a;
endmodule
