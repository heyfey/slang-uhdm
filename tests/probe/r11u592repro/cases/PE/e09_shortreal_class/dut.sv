class C;
  shortreal m[2] = '{'h3, 'h4};
endclass
module top (output logic [31:0] q);
  initial begin C c; c = new; end
  assign q = 0;
endmodule
