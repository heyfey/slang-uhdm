class item; static function int sget(); return 0; endfunction endclass
typedef item item_t;
class holder; int idx[4]; endclass
class grid; holder h; int r; function void probe(); r = h.idx[item::sget()]; endfunction endclass
module top; endmodule
