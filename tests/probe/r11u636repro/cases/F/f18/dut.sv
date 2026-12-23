package p;
  function automatic logic [7:0] g(logic [7:0] v);
    return ~v;
  endfunction
endpackage
module child(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module dut import p::*; (input logic [7:0] d, e, output logic [7:0] y);
  child u(.a(g((d ^ 8'h1) & e)), .y(y));
endmodule
