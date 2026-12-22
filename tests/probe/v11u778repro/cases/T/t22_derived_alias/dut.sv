class keyer; static function int pick(); return 1; endfunction endclass
class subkeyer extends keyer; endclass
typedef subkeyer sk_t;
class store; int slot[4]; endclass
class user; store st; int r; function void run(); r = st.slot[sk_t::pick()]; endfunction endclass
module top; endmodule
