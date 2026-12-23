class keyer; static function int pick(); return 1; endfunction endclass
class store; int slot[2][4]; endclass
class user; store st; int r; function void run(); r = st.slot[0][keyer::pick()]; endfunction endclass
module top; endmodule
