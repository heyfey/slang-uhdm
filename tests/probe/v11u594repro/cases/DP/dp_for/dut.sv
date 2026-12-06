package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    begin
      T forge;
      int slot;
      for (int i = 0; i < 2; i++) forge.absent(a, slot);
    end
  endfunction
endclass
endpackage
module top; endmodule
