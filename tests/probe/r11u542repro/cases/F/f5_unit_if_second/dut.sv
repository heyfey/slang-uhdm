function automatic logic [1:0] f(input logic a, input logic b);
  logic [1:0] r;
  r = {a, b};
  if (a) r[0] = 1'b0;
  return r;
endfunction
module dut (input logic a, input logic b, output logic [1:0] o);
  assign o = f(a, b);
endmodule
