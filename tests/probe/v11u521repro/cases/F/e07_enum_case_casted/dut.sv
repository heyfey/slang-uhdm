package p;
  typedef enum logic [1:0] {A, B, C, D} e_t;
  function automatic int unsigned n(logic [1:0] g);
    case (e_t'(g))
      A: return 3;
      B: return 2;
      default: return 0;
    endcase
  endfunction
endpackage
module dut(output int y);
  parameter P = p::n(2'd1);
  assign y = P;
endmodule
