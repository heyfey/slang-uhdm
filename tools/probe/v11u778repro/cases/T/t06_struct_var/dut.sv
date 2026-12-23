class keyer; static function int pick(); return 1; endfunction endclass
typedef struct { int slot[4]; } rec_t;
module top;
  rec_t rv;
  int r;
  always_comb r = rv.slot[keyer::pick()];
endmodule
