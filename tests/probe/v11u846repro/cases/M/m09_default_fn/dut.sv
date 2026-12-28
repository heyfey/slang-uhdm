module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  let w(x, z = 8'd2) = 4'(x) + z;
  function automatic logic [7:0] f(logic [7:0] a);
    return w(a);
  endfunction
  assign y = f(b);
endmodule
