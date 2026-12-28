package pk;
  typedef string t_t;
endpackage

module top (input logic d, output logic q);
  pk::t_t s;
  initial s = "a";
  assign q = d;
endmodule
