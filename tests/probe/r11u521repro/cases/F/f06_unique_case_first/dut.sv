package p;
  typedef enum logic [1:0] {A, B, C, D} e_t;
  function automatic int unsigned n(e_t g);
    unique case (g)
      A: return 3;
      B: return 2;
      default: return 0;
    endcase
  endfunction
endpackage
module dut(output int y);
  import p::*;
  parameter P = n(A);
  assign y = P;
endmodule
