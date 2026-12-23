module dut(output int y);
  typedef enum {X0, X1, X2} e_t;
  function automatic int n(e_t g);
    int t;
    case (g)
      X0: t = 1;
      X1: t = 2;
      default: t = 9;
    endcase
    return t;
  endfunction
  assign y = n(X1);
endmodule
