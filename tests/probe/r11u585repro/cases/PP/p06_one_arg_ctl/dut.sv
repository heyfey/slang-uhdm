`define F inc
module dut (input logic [3:0] a, output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] inc(input logic [3:0] x); return x + 1; endfunction
  assign o = `F(a); assign p = a;
endmodule
