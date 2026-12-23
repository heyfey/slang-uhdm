class keyer; static function int pick(); return 1; endfunction endclass
class store; int slot[4]; endclass
module top;
  store st;
  int r;
  initial r = st.slot[keyer::pick()];
endmodule
