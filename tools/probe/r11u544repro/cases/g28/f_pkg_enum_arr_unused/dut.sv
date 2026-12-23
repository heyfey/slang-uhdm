package p;
  typedef enum logic [1:0] {NONE, PAR, MRG} e_t;
  typedef e_t [2:0] a_t;
  localparam int X = 1;
endpackage
module dut (output int o);
  assign o = p::X;
endmodule
