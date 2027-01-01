module top #(parameter S1 = "FIXED") (output [63:0] o);
  localparam [64:1] T1 = S1;
  assign o = T1;
endmodule
