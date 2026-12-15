function automatic integer vb(integer value);
  return (value == 1) ? $clog2(value) : $clog2(value+1);
endfunction
module m #(parameter int Depth = 512) (input logic [31:0] a, output logic [31:0] y);
  localparam int Aw = vb(Depth);
  assign y = a + Aw;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m #(.Depth(512)) u (.a(a), .y(y));
endmodule
