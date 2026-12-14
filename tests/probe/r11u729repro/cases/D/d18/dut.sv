module sub #(
  parameter int unsigned P [1:0][0:1] = '{default: 32'd5}
) (input logic [0:0] i, output logic [31:0] o);
  function automatic logic [31:0] f(int k);
    return P[k][1];
  endfunction
  assign o = f(i);
endmodule
module dut (input logic [0:0] i, output logic [31:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    sub u (.i(i), .o(o[g]));
  end
endmodule
