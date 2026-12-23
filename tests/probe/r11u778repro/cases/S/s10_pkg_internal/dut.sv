package q;
class item; static function int sget(); return 0; endfunction endclass
class holder; int idx[4]; endclass
class grid; holder h; int r; function void probe(); r = h.idx[item::sget()]; endfunction endclass
endpackage
module top; endmodule
