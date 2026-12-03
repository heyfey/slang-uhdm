module top(output logic [1:0] y);
  function logic [1:0] f(input logic a);
    logic [1:0] d;
    d[1] = a;
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
