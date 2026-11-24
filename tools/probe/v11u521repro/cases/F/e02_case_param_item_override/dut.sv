module sub #(parameter int K = 1) (output int y);
  function automatic int n(int g);
    case (g)
      K: return 3;
      default: return 0;
    endcase
  endfunction
  parameter P = n(1);
  assign y = P;
endmodule
module dut(output int y);
  sub #(.K(2)) u(.y(y));
endmodule
