package p;
  typedef logic signed [63:0] integral_t;
  class base; endclass
  class res #(type T=int) extends base;
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    extern function new();
  endclass
  function comp::new();
    base rsrc;
    bit found;
    begin
      res#(integral_t) __tmp__;
      found = $cast(__tmp__, rsrc);
      if (found) begin
        detail = __tmp__.read();
      end
    end
  endfunction
endpackage
module top;
endmodule
