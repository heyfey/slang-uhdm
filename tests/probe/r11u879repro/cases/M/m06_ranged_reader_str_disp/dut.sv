module top #(parameter S1 = "FIXED") (output [63:0] o);
  localparam [64:1] T1 = S1;
  initial $display("%s", T1);
  assign o = 0;
endmodule
