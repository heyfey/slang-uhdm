// the name appears only as a struct member name
typedef struct { int label; } s_t;
string label = "M";
module top;
  s_t s;
  initial begin s.label = 3; $display("%0d", s.label); end
endmodule
