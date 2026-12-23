package pkg;
  parameter int N = 3;
  localparam logic [N:0] L = '1;
endpackage
module dut(output wire [3:0] o);
  function automatic logic [3:0] inv(input logic [3:0] v); return ~v; endfunction
  assign o = inv(pkg::L);
endmodule
