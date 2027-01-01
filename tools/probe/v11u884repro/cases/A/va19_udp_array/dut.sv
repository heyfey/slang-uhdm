primitive p (output o, input i);
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
module top (input logic [1:0] a, output logic [1:0] o);
  p g [1:0] (o, 1'b1);
endmodule
