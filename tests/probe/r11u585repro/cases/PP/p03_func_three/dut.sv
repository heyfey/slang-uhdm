`define F add3
module dut (input logic [3:0] a, input logic [3:0] b, output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] add3(input logic [3:0] x, input logic [3:0] y, input logic [3:0] z); return x + y + z; endfunction
  assign o = `F(a, b, a); assign p = b;
endmodule
