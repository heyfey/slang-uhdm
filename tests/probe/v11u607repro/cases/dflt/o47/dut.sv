module top #(parameter bit EN = 0) (input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  case (EN)
    1'b1: begin : gb
      assign y = g(i);
    end
    default: begin : gn
      assign y = i;
    end
  endcase
endmodule
