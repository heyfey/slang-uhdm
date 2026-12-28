// task 848 grid B: place always, name \abc
module top(input logic i, output logic o);
  logic \abc ;
  always @(i) begin
    \abc = i;
  end
  assign o = \abc ;
endmodule
