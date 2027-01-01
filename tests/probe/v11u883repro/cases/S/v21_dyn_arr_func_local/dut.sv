module t(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    logic signed [7:0] d [];
    d = new[2];
    d[0] = x;
    return d[0];
  endfunction
  assign y = f(a);
endmodule
