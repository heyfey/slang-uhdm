module dut (input logic [0:0] i, output logic [31:0] o);
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam int unsigned L [1:0][0:1] = '{default: 3};
  end
  function automatic logic [31:0] f(int k);
    return gb[1].L[k][0];
  endfunction
  assign o = f(i);
endmodule
