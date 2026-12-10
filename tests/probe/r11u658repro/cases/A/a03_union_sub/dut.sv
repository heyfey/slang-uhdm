package p;
  typedef union packed {logic [1:0] a; logic [1:0] b;} e_t;
  localparam int unsigned N = 3;
  typedef e_t [N-1:0] arr_t;
endpackage
module dut; endmodule
