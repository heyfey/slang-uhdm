package p;
  localparam int unsigned N = 4;
  typedef logic [N-1:0][7:0] t_t;
endpackage
module dut (input p::t_t i, output logic [7:0] o);
  assign o = i[0];
endmodule
