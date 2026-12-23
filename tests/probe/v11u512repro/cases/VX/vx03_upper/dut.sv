module top();
  enum logic [5:0] {A=0, B={6{1'BX}}, C={6{1'bZ}}} v;
endmodule
