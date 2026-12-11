package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module dut ();
  for (genvar i = 0; i < 3; i++) begin : g
    p::t [1:0][7:0] x;
  end
endmodule
