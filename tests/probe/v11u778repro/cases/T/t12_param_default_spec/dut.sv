class keyer #(int N = 1); static function int pick(); return N; endfunction endclass
class store; int slot[4]; endclass
class user; store st; int r; function void run(); r = st.slot[keyer#()::pick()]; endfunction endclass
module top; endmodule
