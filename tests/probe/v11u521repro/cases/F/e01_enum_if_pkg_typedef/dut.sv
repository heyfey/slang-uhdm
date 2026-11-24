package p;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module dut(output int y);
  import p::*;
  function automatic int n(e_t g);
    int t;
    if (g == B) t = 2;
    else t = 5;
    return t;
  endfunction
  parameter P = n(C);
  assign y = P;
endmodule
