module mod(input in);
endmodule
module top;
  logic s1, s2;
  mod amod(s1), bmod(s2);
endmodule
