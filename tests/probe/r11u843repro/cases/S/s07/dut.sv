module top #(parameter P = "AB") (output [31:0] o);
  wire [31:0] a;
  assign a = P;
  assign o = a;
endmodule
