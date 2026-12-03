module top(output logic [7:0] y);
  function logic [7:0] f(input logic [3:0] n);
    logic [7:0] t;
    t = {n, n};
    return t;
  endfunction
  assign y = f(4'hA);
endmodule
