function automatic integer vbits(integer value);
  return (value == 1) ? 1 : $clog2(value);
endfunction
module m #(parameter int Depth = 512) (input logic [31:0] a, output logic [31:0] y);
  localparam int Aw = vbits(Depth);
  assign y = a + Aw;
endmodule
module top (input logic [31:0] a, output logic [31:0] y);
  m #(.Depth(16384)) u (.a(a), .y(y));
endmodule
