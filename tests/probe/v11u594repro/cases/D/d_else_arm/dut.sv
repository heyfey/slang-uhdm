package p;
class c #(type T = int);
  static bit gate;
  static function void f(string a);
    if (gate) begin int slot; end else begin T forge; int slot; forge.absent(a, slot); end
  endfunction
endclass
endpackage
module top; endmodule
