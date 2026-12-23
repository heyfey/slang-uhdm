module dut(output int y);
  localparam int K = 1;
  function automatic int n(int g);
    case (g)
      K + 1: return 3;
      default: return 0;
    endcase
  endfunction
  parameter P = n(2);
  assign y = P;
endmodule
