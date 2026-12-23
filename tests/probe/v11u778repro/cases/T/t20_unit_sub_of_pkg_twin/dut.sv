package kp;
  class keyer; static function int pick(); return 1; endfunction endclass
endpackage
class subkeyer extends kp::keyer; endclass
class store; int slot[4]; endclass
class user; store st; int r; function void run(); r = st.slot[kp::keyer::pick()]; endfunction endclass
module top; endmodule
