module top(output logic [79:0] o);
  assign o = 80'hF0000_0000_0000_0000_FF ^ 80'h1;
endmodule
