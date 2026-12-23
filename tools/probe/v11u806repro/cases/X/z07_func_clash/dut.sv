package pa;
  function automatic int F(); return 1; endfunction
  parameter int M = 2;
endpackage
package pb;
  function automatic int F(); return 3; endfunction
endpackage
module dut import pa::*; import pb::F; (output int o);
  assign o = F() + M;
endmodule
