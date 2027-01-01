module t(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x [2]);
    return x[0];
  endfunction
  logic [7:0] z [2];
  assign y = f(z);
endmodule
