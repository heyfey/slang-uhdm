module dut(output int y);
  typedef enum logic [1:0] {A, B, C, D} e_t;
  function automatic int unsigned n(e_t g);
    case (g)
      A: return 3;
      B: return 2;
      default: return 0;
    endcase
  endfunction
  localparam P = n(B);
  assign y = P;
endmodule
