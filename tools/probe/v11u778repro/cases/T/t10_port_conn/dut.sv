class keyer; static function int pick(); return 1; endfunction endclass
typedef struct { int slot[4]; } rec_t;
module leaf(input int a, output int r); assign r = a; endmodule
module top(output int r);
  rec_t rv;
  leaf u(.a(rv.slot[keyer::pick()]), .r(r));
endmodule
