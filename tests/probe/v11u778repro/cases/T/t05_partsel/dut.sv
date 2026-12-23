class keyer; static function int pick(); return 1; endfunction endclass
class store; logic [15:0] bits; endclass
class user; store st; logic [3:0] r; function void run(); r = st.bits[keyer::pick() +: 4]; endfunction endclass
module top; endmodule
