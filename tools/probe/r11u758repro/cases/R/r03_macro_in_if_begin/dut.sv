`define rd(SUCCESS, RSRC, TYPE, VAL) \
begin \
  res#(TYPE) __tmp__; \
  SUCCESS = $cast(__tmp__, RSRC); \
  if (SUCCESS) begin \
    VAL = __tmp__.read(); \
  end \
end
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
    base q[$];
    if (q.size() > 0) begin
      base rsrc;
      bit found;
      do begin
        rsrc = q.pop_front();
        `rd(found, rsrc, integral_t, detail)
      end
      while (!found && (q.size() > 0));
    end
  endfunction
endpackage
module top;
endmodule
