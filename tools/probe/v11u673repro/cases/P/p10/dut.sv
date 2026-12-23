package p;
  typedef logic [7:0] b_t;
  function automatic int f();
    if (type(b_t) == type(logic [7:0])) return 1;
    case (type(b_t))
      type(int): return 2;
      default: return 3;
    endcase
  endfunction
endpackage
module top(output int r);
  initial r = p::f();
endmodule
