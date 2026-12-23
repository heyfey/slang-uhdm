module top(output int o);
  function automatic int f();
    begin
      int q[3][2];
      q[0][1] = 5;
      return 3;
    end
  endfunction
  assign o = f();
endmodule
