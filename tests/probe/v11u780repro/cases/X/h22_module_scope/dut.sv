module top (output logic [31:0] o);
  logic [31:0] w;
  assign w = 32'd9 ^ 32'd5;
  assign o = w;
endmodule
