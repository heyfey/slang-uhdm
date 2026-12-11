package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module dut ();
  always_comb begin
    p::t [1:0][7:0] x;
    x = '0;
  end
endmodule
