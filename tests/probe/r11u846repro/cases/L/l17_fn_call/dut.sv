module top (input logic [7:0] b, output logic [7:0] y);
  let w(x) = x[3:0] + b[1:0];
  function automatic logic [7:0] f(logic [7:0] a);
    return w(a);
  endfunction
  assign y = f(b);
endmodule
