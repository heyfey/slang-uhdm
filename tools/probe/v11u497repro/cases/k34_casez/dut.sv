module dut(output int y);
  function automatic int f(logic [1:0] x);
    int t;
    t = 1;
    casez (x)
      2'b1?: t = 4;
      default: t = 5;
    endcase
    return t;
  endfunction
  assign y = f(2'b10);
endmodule
