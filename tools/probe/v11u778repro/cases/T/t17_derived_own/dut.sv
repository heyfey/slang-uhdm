class keyer; static function int pick(); return 1; endfunction endclass
class subkeyer extends keyer; static function int pick2(); return 2; endfunction endclass
class store; int slot[4]; endclass
class user; store st; int r; function void run(); r = st.slot[subkeyer::pick2()]; endfunction endclass
module top; endmodule
