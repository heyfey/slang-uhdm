class item; static function int sget(int x); return x; endfunction endclass
class holder; int idx[4]; endclass
class grid; holder h; int r; int i; function void probe(); r = h.idx[item::sget(i)]; endfunction endclass
module top; endmodule
