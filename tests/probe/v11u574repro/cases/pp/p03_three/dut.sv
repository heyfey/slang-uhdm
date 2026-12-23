`define F bar
module dut(input logic a, input logic b, input logic c, output logic y);
  function automatic logic bar(input logic x, input logic z, input logic w);
    return x & z & w;
  endfunction
  assign y = `F (a,
                 b,   c);
  logic late;
  assign late = a;
endmodule
