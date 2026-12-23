module top(output logic [3:0] y);
  function logic [3:0] f(input logic a);
    logic [3:0] d;
    int k;
    d = 4'b0;
    d[k] = a;
    return d;
  endfunction
  assign y = f(1'b1);
endmodule
