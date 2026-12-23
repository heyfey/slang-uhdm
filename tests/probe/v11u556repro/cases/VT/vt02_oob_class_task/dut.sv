class C;
  extern task t();
  extern function int f();
endclass
task C::t(); $display("t"); endtask
function int C::f(); return 1; endfunction
task ut(); endtask
module top;
  initial begin C c = new; c.t(); ut(); end
endmodule
