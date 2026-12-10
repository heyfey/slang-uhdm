module mid #(parameter int unsigned AW = 3) (input logic [7:0] i, output logic [7:0] o);
  typedef logic [AW-1:0] f_t;
  assign o = i + $bits(f_t);
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  mid #(.AW(9)) u (.i(i), .o(o));
endmodule
