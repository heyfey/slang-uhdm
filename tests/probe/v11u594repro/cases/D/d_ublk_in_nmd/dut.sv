package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    begin : nb int slot; begin T forge; forge.absent(a, slot); end end
  endfunction
endclass
endpackage
module top; endmodule
