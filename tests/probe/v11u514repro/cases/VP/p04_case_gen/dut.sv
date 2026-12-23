package p;
  function automatic int f(int x);
    return x + 1;
  endfunction
endpackage
module top #(parameter K = 1) (output int o);
  import p::*;
  case (K)
    1: begin : g
      always_comb o = f(3);
    end
    default: begin : h
      always_comb o = 0;
    end
  endcase
endmodule
