module top (output int o);
  localparam enum {A, B} E = B;
  assign o = $bits(E);
endmodule
