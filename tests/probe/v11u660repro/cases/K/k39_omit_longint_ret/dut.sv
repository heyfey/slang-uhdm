module top(output logic [63:0] y);
  function automatic longint f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y = f(1);
endmodule
