function automatic logic f(input logic a, input logic b);
  begin
    logic a;
    a = b;
    if (a) return 1'b1;
  end
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
