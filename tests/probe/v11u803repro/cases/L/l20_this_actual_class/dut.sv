`define TQ(Q) Q``.value
class c;
  int value[$];
  function int f(); return `TQ(this).size() + `TQ(this)[0]; endfunction
endclass
module top; endmodule
