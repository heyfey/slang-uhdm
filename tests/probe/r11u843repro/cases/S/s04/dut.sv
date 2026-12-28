module top #(parameter P = "NONE") (output [64:1] o);
  localparam [64:1] L = P;
  assign o = L;
endmodule
