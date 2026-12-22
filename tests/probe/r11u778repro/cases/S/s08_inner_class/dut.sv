class item; class inner; static function int isg(); return 0; endfunction endclass endclass
class holder; int idx[4]; endclass
class grid; holder h; int r; function void probe(); r = h.idx[item::inner::isg()]; endfunction endclass
module top; endmodule
