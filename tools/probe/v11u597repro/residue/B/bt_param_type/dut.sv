module dut #(parameter type T = logic [3:0])(input int a, output int y);
  
  function automatic int f(int x);
    int r;
    r = x;
    if (r > 0) begin
      T t;
      r = r + 1;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
