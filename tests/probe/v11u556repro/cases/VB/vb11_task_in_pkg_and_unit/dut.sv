package p;
  task pt(); endtask
  function int pf(); return 1; endfunction
endpackage
task ut(); endtask
module top;
  initial begin p::pt(); ut(); end
endmodule
