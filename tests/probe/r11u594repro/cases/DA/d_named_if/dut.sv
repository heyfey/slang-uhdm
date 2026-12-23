package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    if (gate) begin : nb
      T forge;
      int slot;
      forge.absent(a, slot);
    end
  endfunction
endclass
endpackage
module top; endmodule
