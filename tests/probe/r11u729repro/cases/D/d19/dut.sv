module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: 0},
  parameter int unsigned Q [1:0] = '{default: 0}
) (input logic [0:0] i, output logic [31:0] o);
  localparam int unsigned L [1:0][0:1] = '{default: 3};
  function automatic logic [31:0] f(int k);
    return P[k][1] + L[k][0] + Q[k];
  endfunction
  assign o = f(i);
endmodule
