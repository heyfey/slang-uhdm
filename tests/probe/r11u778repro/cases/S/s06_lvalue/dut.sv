class item; static function int sget(); return 0; endfunction endclass
class holder; int idx[4]; endclass
class grid; holder h; int r; function void probe(); h.idx[item::sget()] = r; endfunction endclass
module top; endmodule
