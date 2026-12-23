module mid #(parameter int unsigned AW = 0) (input logic [7:0] i, output logic [7:0] o);
  typedef logic [AW-1:0] f_t;
  typedef logic [AW:0] h_t;
  typedef struct packed { logic [$bits(f_t)+$bits(h_t)-1:0] m; } e_t;
  e_t v;
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o, output logic [7:0] o2);
  mid #(.AW(9)) u (.i(i), .o(o));
endmodule
