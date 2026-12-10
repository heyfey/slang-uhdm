module mid #(parameter int unsigned AW = 3) (input logic [7:0] i, output logic [7:0] o);
  typedef logic [AW-1:0] f_t;
  typedef logic [$bits(f_t):0] g_t;
  g_t v;
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  mid #(.AW(9)) u (.i(i), .o(o));
endmodule
