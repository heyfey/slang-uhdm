module top(input logic [7:0] a, output logic z);
  function automatic bit f(logic [7:0] x);
    return x inside {[8'd100 +/- 8'd5]};
  endfunction
  assign z = f(a);
endmodule
