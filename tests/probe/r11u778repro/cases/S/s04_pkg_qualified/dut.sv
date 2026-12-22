package q; class item; static function int sget(); return 0; endfunction endclass endpackage
import q::*;
class holder; int idx[4]; endclass
class grid; holder h; int r; function void probe(); r = h.idx[q::item::sget()]; endfunction endclass
module top; endmodule
