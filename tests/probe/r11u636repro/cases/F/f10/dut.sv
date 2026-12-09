package p;
  function automatic logic [7:0] g(logic [7:0] v);
    return ~v;
  endfunction
endpackage
module child(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module mid import p::*; (input logic [7:0] d, output logic [7:0] y);
  child u(.a(g(d)), .y(y));
endmodule
module dut(input logic [7:0] d, output logic [7:0] y);
  mid m(.d(d), .y(y));
endmodule
