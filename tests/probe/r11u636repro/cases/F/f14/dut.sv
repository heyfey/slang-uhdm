package p;
  function automatic logic [7:0] g(logic [7:0] v);
    return ~v;
  endfunction
endpackage
module child(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module dut import p::*; (input logic [7:0] d, output logic [7:0] y);
  logic [7:0] t;
  assign t = g(d ^ 8'h1);
  child u(.a(t), .y(y));
endmodule
