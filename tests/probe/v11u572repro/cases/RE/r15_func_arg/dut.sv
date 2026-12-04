// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o);
  localparam real R = 1.5;
  function automatic logic [31:0] f(input logic [31:0] x); return x; endfunction
  assign o = f(R);
endmodule
