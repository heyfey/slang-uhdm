package up;
  typedef logic [3:0] nib_t;
  class q #(type T = int, int N = 2);
    T item [N];
  endclass
  class comp;
    extern function new();
    extern function void run(int n);
  endclass
  function comp::new();
    bit f;
    begin
      q#(byte) a;
      q#(nib_t, 4) b;
      f = 1;
    end
  endfunction
  function void comp::run(int n);
    q c;
    begin
      q#() d;
      begin
        q#(.T(shortint)) e;
        n = n + 1;
      end
    end
  endfunction
endpackage
interface bus;
  import up::*;
  comp c;
endinterface
program prg;
  import up::*;
  comp c;
  initial c = new;
endprogram
module top;
  import up::*;
  comp c;
  bus b();
  prg p();
  initial begin
    c = new;
    c.run(1);
  end
endmodule
