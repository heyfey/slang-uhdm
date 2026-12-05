package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  typedef struct packed { word_t x; } st_t;
  wire st_t s;
  assign s.x = a;
  assign b = s.x;
endmodule
