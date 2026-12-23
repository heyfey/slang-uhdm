package p;
  typedef logic [7:0] cfg_t;
  function automatic cfg_t f(logic x);
    f = '{default: x};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(1'b1);
  assign o = 0;
endmodule
