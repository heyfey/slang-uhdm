module child(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule
module dut (input logic [7:0] d, output logic [7:0] y);
  function automatic logic [7:0] g(logic [7:0] v);
    return ~v;
  endfunction
  child u(.a(g(d)), .y(y));
endmodule
