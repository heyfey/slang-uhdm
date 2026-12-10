package q;
  parameter int P = 6;
endpackage
module mid import q::*; #(parameter int unsigned AW = 3) (input logic [7:0] i, output logic [7:0] o);
  typedef logic [P-1:0] f_t;
  typedef struct packed { logic [$bits(f_t)-1:0] m; } e_t;
  e_t v;
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  mid #(.AW(9)) u (.i(i), .o(o));
endmodule
