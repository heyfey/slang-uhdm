module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    case (a) 1: return b; default: return a; endcase
  endfunction
  assign y = f(1);
endmodule
