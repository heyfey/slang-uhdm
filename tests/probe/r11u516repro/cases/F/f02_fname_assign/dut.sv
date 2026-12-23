module dut(output int y);
  function integer f;
    input integer v;
    integer r;
    begin
      r = v * 2;
      f = r;
    end
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
