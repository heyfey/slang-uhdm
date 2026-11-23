module dut #(parameter P = f(3)) (output int y);
  function automatic logic [5:0] f(input int v);
    return v + 1;
  endfunction
  assign y = 0;
endmodule
