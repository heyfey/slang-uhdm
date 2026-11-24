package p;
  typedef enum logic [1:0] {A, B, C, D} e_t;
  function automatic int unsigned n(e_t g);
    case (g)
      A, C: return 3;
      B, D: return 2;
      default: return 0;
    endcase
  endfunction
endpackage
module dut(output int y);
  import p::*;
  parameter P = n(D);
  assign y = P;
endmodule
