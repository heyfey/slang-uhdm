package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    begin
      T forge;
      int slot;
      case (gate) 1'b1: forge.absent(a, slot); default: ; endcase
    end
  endfunction
endclass
endpackage
module top; endmodule
