module top();
  function integer f2(input integer x);
    return -(x | 1);
  endfunction
  parameter int P = f2(3);
endmodule
