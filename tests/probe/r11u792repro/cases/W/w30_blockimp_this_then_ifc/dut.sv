package p;
  class c;
    int v;
    extern function void f();
    extern function void show();
  endclass
  function void c::f();
    v = 1;
  endfunction
  function void c::show();
    $display("%p", this);
  endfunction
  class cfg #(type T = int);
    static function void set(T x);
    endfunction
  endclass
endpackage
interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module top;
  bif BUS();
  initial begin
    import p::cfg;
    cfg#(int)::set(1);
  end
  slave DUT(.bus(BUS));
endmodule
