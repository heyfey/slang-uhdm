package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    for (int slot = 0; slot < 2; slot++) if (gate) begin T forge; forge.absent(a, slot); end
  endfunction
endclass
endpackage
module top; endmodule
