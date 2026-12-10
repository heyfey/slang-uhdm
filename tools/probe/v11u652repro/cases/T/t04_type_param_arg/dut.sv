module mid #(parameter int unsigned AW = 3, parameter type T = logic [AW-1:0]) (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [$bits(T)-1:0] m; } e_t;
  e_t v;
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  mid #(.AW(9)) u (.i(i), .o(o));
endmodule
