package p;
  typedef enum logic [1:0] {A, B, C, D} e_t;
  function automatic int unsigned n(e_t g);
    if (g == B) return 2;
    return 0;
  endfunction
endpackage
module dut(output int y);
  import p::*;
  parameter P = n(B);
  assign y = P;
endmodule
