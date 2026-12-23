module top(output logic [31:0] y [3]);
  function automatic int f(input int a, input int b);
    return a - b;
  endfunction
  case (1)
    1: begin : g
      assign y[0] = f(1, 3);
    end
  endcase
endmodule
