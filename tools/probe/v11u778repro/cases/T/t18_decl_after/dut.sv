typedef class keyer;
class store; int slot[4]; endclass
class user; store st; int r; function void run(); r = st.slot[keyer::pick()]; endfunction endclass
class keyer; static function int pick(); return 1; endfunction endclass
module top; endmodule
