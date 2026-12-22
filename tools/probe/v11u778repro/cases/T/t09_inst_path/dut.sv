class keyer; static function int pick(); return 1; endfunction endclass
module leaf; int slot[4]; endmodule
module top(output int r);
  leaf u();
  assign r = u.slot[keyer::pick()];
endmodule
