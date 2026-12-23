package p;
  localparam int K0 = 0;
  localparam int K1 = 1;
  function automatic int unsigned n(int g);
    case (g)
      K0: return 3;
      K1: return 2;
      default: return 0;
    endcase
  endfunction
endpackage
module dut(output int y);
  import p::*;
  parameter P = n(1);
  assign y = P;
endmodule
