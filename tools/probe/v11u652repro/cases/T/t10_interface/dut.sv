interface ifc #(parameter int unsigned AW = 3);
  typedef logic [AW-1:0] f_t;
  typedef struct packed { logic [$bits(f_t)-1:0] m; } e_t;
  e_t v;
endinterface
module dut (input logic [7:0] i, output logic [7:0] o);
  ifc #(.AW(9)) u ();
  assign o = i;
endmodule
