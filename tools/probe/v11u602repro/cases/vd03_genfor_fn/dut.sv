module top(output int o [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    function automatic int fx();
      int la [g:-1];
      la[0] = 1;
      return la[0];
    endfunction
    assign o[g] = fx();
  end
endmodule
