module dut(output int y);
  typedef enum logic [2:0] {X0, X1, X2, X3} e_t;
  function automatic int n(e_t g);
    case (g)
      X0, X2: return 1;
      X1, X3: return 2;
    endcase
    return 0;
  endfunction
  parameter P = n(X3);
  assign y = P;
endmodule
