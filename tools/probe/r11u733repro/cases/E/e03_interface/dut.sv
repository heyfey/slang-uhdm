interface ifc;
  typedef int t_t [4];
  localparam t_t P = '{1, 2, 3, 4};
  int v;
  assign v = P[1];
endinterface
module dut (output int q);
  ifc i ();
  assign q = i.v;
endmodule
