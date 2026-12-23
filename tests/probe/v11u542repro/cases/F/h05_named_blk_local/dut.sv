function automatic logic f(input logic a, input logic b);
  begin : nb
    logic t;
    t = a;
    if (t) return b;
  end
  return 1'b0;
endfunction
module dut (input logic a, input logic b, output logic o);
  assign o = f(a, b);
endmodule
