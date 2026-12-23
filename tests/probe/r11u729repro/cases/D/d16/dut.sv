module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: {32'b0, 32'b0}}
) (input logic [0:0] i, output logic [31:0] o);
  function automatic logic [31:0] f(int k);
    return P[k][1];
  endfunction
  assign o = f(i);
endmodule
