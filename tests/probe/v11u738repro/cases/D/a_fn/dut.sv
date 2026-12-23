module dut #(parameter int P = 1) (input logic [7:0] x, output logic [2:0] z);
  function automatic bit f(int v);
    return v == 1;
  endfunction
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam int L = (f(P)) ? g : 0;
    always_comb z[g] = x[L];
  end
endmodule
