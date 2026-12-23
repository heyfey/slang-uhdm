module top();
  function integer f(input integer x);
    case (x) 3: f = x * 2; default: f = 7; endcase
  endfunction
  localparam P = f(3);
endmodule
