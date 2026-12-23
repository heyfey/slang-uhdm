function automatic logic f(input logic a, input logic b);
  logic r;
  r = 1'b0;
  if (a) begin
    if (b) r = 1'b1;
  end
  return r;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
