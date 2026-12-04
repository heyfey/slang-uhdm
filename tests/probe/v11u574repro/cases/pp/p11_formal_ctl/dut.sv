`define F(p, q) foo(p, q)
module dut(input logic a, input logic b, output logic y);
  function automatic logic foo(input logic x, input logic z);
    return x & z;
  endfunction
  assign y = `F (a,
     b);
  logic late;
  assign late = a;
endmodule
