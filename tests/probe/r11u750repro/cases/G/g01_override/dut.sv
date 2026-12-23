function automatic integer vbits(integer value);
  return (value == 1) ? 1 : $clog2(value);
endfunction
module m #(parameter int Depth = 512, localparam int Aw = vbits(Depth)) (input logic [Aw-1:0] a, output logic [Aw-1:0] y);
  assign y = a;
endmodule
module top (input logic [13:0] a, output logic [13:0] y);
  m #(.Depth(16384)) u (.a(a), .y(y));
endmodule
