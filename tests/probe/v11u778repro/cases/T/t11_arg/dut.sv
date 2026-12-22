class keyer; static function int pick(int k); return k; endfunction endclass
class store; int slot[4]; endclass
class user; store st; int r; function void run(); r = st.slot[keyer::pick(2)]; endfunction endclass
module top; endmodule
