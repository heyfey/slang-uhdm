module top();
  function integer f(input integer x);
    case (x) 3: return x | 1; default: return x - 1; endcase
  endfunction
  localparam P = f(3);
endmodule
