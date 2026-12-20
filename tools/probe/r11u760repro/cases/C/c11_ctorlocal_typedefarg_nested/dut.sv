package p;
  typedef logic signed [63:0] integral_t;
  class res #(type T=int);
    T v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit found;
    if (found) begin
      do begin
        begin
          res#(integral_t) x;
        end
      end while (!found);
    end
  endfunction
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
