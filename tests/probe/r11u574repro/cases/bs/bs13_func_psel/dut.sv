module dut #(parameter int unsigned W[2] = {8, 4}) (input logic [1:0][15:0] bus, input logic [15:0] v, output logic [1:0] o, output logic [7:0] q);
  function automatic logic [7:0] f(input logic [15:0] x); return x[W[1]-1:0]; endfunction
  assign q = f(v);
endmodule
