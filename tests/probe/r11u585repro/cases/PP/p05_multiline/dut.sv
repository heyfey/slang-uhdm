`define F add
module dut (input logic [3:0] a, input logic [3:0] b, output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] add(input logic [3:0] x, input logic [3:0] y); return x + y; endfunction
  assign o = `F(a,
                b); assign p = a;
endmodule
