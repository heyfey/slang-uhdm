package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    for (int i = 0; gate; i++) begin
      T forge;
      int slot;
      forge.absent(a, slot);
    end
  endfunction
endclass
endpackage
module top; endmodule
