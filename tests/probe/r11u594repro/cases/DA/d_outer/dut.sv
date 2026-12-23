package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    begin
      T forge;
      int slot;
      begin
        forge.absent(a, slot);
      end
    end
  endfunction
endclass
endpackage
module top; endmodule
