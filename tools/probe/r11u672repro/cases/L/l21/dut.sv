package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module dut (output logic [15:0] o);
  function automatic logic [15:0] f();
    p::t [1:0][7:0] x;
    x = '0;
    return x;
  endfunction
  assign o = f();
endmodule
