package p;
  function automatic process me();
    return process::self();
  endfunction
  class K;
    static function process who();
      return process::self();
    endfunction
  endclass
endpackage
module top;
  process a, b;
  initial begin
    a = p::me();
    b = p::K::who();
  end
endmodule
