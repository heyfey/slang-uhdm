function automatic integer vb(integer value);
  return (value == 1) ? 1 : $clog2(value);
endfunction
module m #(parameter int Depth = 512) (input logic [31:0] a, output logic [31:0] y);
  logic [vb(Depth)-1:0] t;
  assign t = a[vb(Depth)-1:0];
  assign y = a + t;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m #(.Depth(512)) u (.a(a), .y(y));
endmodule
