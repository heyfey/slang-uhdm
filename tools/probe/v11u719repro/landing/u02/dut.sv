class Base #(parameter p = 4);
  typedef struct { real r; bit [p-1:0] data; } T;
  typedef union { int i; bit [31:0] b; } U;
  typedef struct { bit x; } Unused;
  typedef struct { bit [1:0] y; } RetOnly;
  T held;
  function new(input T init);
    held = init;
  endfunction
  static function T tsum(input T driver[]);
    tsum.r = 0.0;
    tsum.data = 0;
  endfunction
  function void set(input T a, input U b);
    held = a;
    held.data = b.b[p-1:0];
  endfunction
  task run(input U u, output T t);
    t = held;
    t.r = u.i;
  endtask
  function RetOnly ro();
    ro.y = 2'b01;
  endfunction
  function U last(input U z);
    return z;
  endfunction
endclass
class Derived extends Base #(8);
  typedef struct { bit [7:0] d; } D;
  function new(input T init);
    super.new(init);
  endfunction
  function void more(input D d, input T t);
    held = t;
    held.data = d.d;
  endfunction
endclass
class Other;
  function void take(input Base#(4)::T t);
  endfunction
endclass
module top (output logic [7:0] o);
  Base #(4) b;
  Derived d;
  assign o = 8'd0;
endmodule
