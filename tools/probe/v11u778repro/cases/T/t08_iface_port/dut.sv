class keyer; static function int pick(); return 1; endfunction endclass
interface ifc; int slot[4]; endinterface
module leaf(ifc i, output int r);
  assign r = i.slot[keyer::pick()];
endmodule
module top(output int r);
  ifc i();
  leaf u(.i(i), .r(r));
endmodule
