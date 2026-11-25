function automatic logic f(input logic a, input logic b);
  logic r;
  r = 1'b0;
  begin
    if (a) r = b;
  end
  return r;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
