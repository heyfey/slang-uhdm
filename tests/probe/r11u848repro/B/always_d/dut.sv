// task 848 grid B: place always, name \9num
module top(input logic i, output logic o);
  logic \9num ;
  always @(i) begin
    \9num = i;
  end
  assign o = \9num ;
endmodule
