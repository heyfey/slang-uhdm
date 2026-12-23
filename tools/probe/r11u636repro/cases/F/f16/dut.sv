package p;
  function automatic logic [7:0] g(logic [7:0] v);
    return ~v;
  endfunction
endpackage
module child(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module dut import p::*; (input logic [7:0] d, output logic [7:0] y);
  if (1) begin : gb
    child u(.a(g(d ^ 8'h1)), .y(y));
  end
endmodule
