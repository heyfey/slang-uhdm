package p;
  typedef enum logic [1:0] {A, B, C, D} e_t;
  function automatic int unsigned n(e_t g);
    int unsigned r;
    case (g)
      A: r = 3;
      B: r = 2;
      default: r = 0;
    endcase
    return r;
  endfunction
endpackage
module dut(output int y);
  import p::*;
  assign y = n(B);
endmodule
